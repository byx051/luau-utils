# luau-utils

small, typed (`--!strict`) luau helpers for roblox. no dependencies — drop the `src` folder into `ReplicatedStorage` or sync it with [rojo](https://rojo.space).

| module | what it does |
|---|---|
| `Signal` | typed custom events — `Connect`, `Once`, `Wait`, `Fire` |
| `Trove` | track connections / instances / threads and clean them in one call |
| `Spring` | stable sub-stepped spring for smooth ui + camera motion |
| `Tween` | one-line `TweenService` wrapper you can `:Wait()` on |

## example
```lua
local Utils = require(game.ReplicatedStorage.luau_utils)

local trove = Utils.Trove.new()
local spring = Utils.Spring.new(0, 20, 0.7)
local opened = Utils.Signal.new() :: Utils.Signal<boolean>

trove:Connect(game:GetService("RunService").Heartbeat, function(dt)
	frame.Size = UDim2.fromScale(spring:Update(dt), 0.4)
end)

opened:Connect(function(isOpen)
	spring.Target = if isOpen then 0.6 else 0
end)

opened:Fire(true)
-- later
trove:Clean()
```

## rojo
```bash
rojo build -o luau-utils.rbxm
```
