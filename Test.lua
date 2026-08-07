local part = script.Parent

part.Touched:Connect(function(hit)
	local character = hit.Parent
	local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

	if humanoidRootPart then
		local force = Instance.new("BodyVelocity")
		force.MaxForce = Vector3.new(1e6, 1e6, 1e6)
		force.Velocity = Vector3.new(0, 100, 150)
		force.Parent = humanoidRootPart

		game:GetService("Debris"):AddItem(force, 0.2)
	end
end)
