--!strict
-- Tween: one-liner wrapper around TweenService that returns a promise-like awaitable.
-- usage: Tween(frame, 0.3, { Position = UDim2.fromScale(0.5, 0.5) }):Wait()

local TweenService = game:GetService("TweenService")

return function(instance: Instance, time: number, goal: { [string]: any }, style: Enum.EasingStyle?, dir: Enum.EasingDirection?)
	local info = TweenInfo.new(time, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out)
	local tween = TweenService:Create(instance, info, goal)
	tween:Play()
	return {
		Tween = tween,
		Cancel = function() tween:Cancel() end,
		Wait = function()
			if tween.PlaybackState ~= Enum.PlaybackState.Completed then
				tween.Completed:Wait()
			end
		end,
	}
end
