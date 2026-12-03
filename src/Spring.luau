--!strict
-- Spring: critically-damped-ish spring for smooth UI / camera motion.
-- usage: local s = Spring.new(0, 18, 0.8); s.Target = 1; RunService.Heartbeat:Connect(function(dt) x = s:Update(dt) end)

local Spring = {}
Spring.__index = Spring

export type Spring = typeof(setmetatable({} :: {
	Position: number, Velocity: number, Target: number, Speed: number, Damping: number,
}, Spring))

function Spring.new(start: number, speed: number?, damping: number?): Spring
	return setmetatable({
		Position = start,
		Velocity = 0,
		Target = start,
		Speed = speed or 15,
		Damping = damping or 1,
	}, Spring)
end

function Spring.Update(self: Spring, dt: number): number
	-- semi-implicit euler, sub-stepped so big frame spikes stay stable
	local steps = math.max(1, math.ceil(dt / (1 / 120)))
	local h = dt / steps
	local k = self.Speed * self.Speed
	local c = 2 * self.Damping * self.Speed
	for _ = 1, steps do
		local accel = k * (self.Target - self.Position) - c * self.Velocity
		self.Velocity += accel * h
		self.Position += self.Velocity * h
	end
	return self.Position
end

function Spring.Impulse(self: Spring, v: number)
	self.Velocity += v
end

function Spring.Settled(self: Spring, eps: number?): boolean
	local e = eps or 1e-3
	return math.abs(self.Target - self.Position) < e and math.abs(self.Velocity) < e
end

return Spring
