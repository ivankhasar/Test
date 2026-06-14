local part = script.Parent
local FLING_POWER = 150

part.Touched:Connect(function(hit)
	local character = hit.Parent
	if not character then return end

	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local rootPart = character:FindFirstChild("HumanoidRootPart")

	if humanoid and rootPart then
		local direction = (rootPart.Position - part.Position).Unit
		rootPart.AssemblyLinearVelocity =
			direction * FLING_POWER + Vector3.new(0, FLING_POWER * 0.5, 0)
	end
end)
