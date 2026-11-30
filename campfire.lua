local campfiresound = game.Workspace.RealisticCampfire.Fire.Sound

script.Parent.MouseButton1Click:Connect(function()
	if campfiresound.Volume == 5 then
		script.Parent.Text = "Off"
		campfiresound.Volume = 0
	else 
		campfiresound.Volume = 5
		script.Parent.Text = "On"
	end
end)
