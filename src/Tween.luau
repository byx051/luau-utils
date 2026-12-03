--!strict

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
