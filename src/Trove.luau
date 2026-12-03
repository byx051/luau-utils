--!strict
-- Trove: collect anything that needs cleaning up, then clean it all at once.

local Trove = {}
Trove.__index = Trove

export type Trove = typeof(setmetatable({} :: { _items: { any } }, Trove))

function Trove.new(): Trove
	return setmetatable({ _items = {} }, Trove)
end

local function cleanup(item: any)
	local t = typeof(item)
	if t == "Instance" then
		item:Destroy()
	elseif t == "RBXScriptConnection" then
		item:Disconnect()
	elseif t == "function" then
		item()
	elseif t == "thread" then
		pcall(task.cancel, item)
	elseif t == "table" then
		if item.Destroy then item:Destroy()
		elseif item.Disconnect then item:Disconnect()
		elseif item.Clean then item:Clean() end
	end
end

function Trove.Add<T>(self: Trove, item: T): T
	table.insert(self._items, item)
	return item
end

function Trove.Connect(self: Trove, signal: RBXScriptSignal, fn: (...any) -> ()): RBXScriptConnection
	return self:Add(signal:Connect(fn))
end

function Trove.Extend(self: Trove): Trove
	return self:Add(Trove.new())
end

function Trove.Clean(self: Trove)
	local items = self._items
	self._items = {}
	for i = #items, 1, -1 do
		cleanup(items[i])
	end
end

Trove.Destroy = Trove.Clean

return Trove
