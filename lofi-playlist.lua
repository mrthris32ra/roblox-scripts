-- This script must be activated inside ServerScriptService

-- Lofi Music Playlist
-- Plays a looping playlist on the server and shows the current song name to all players.

local Players = game:GetService("Players")

-- Update the song name label for every player currently in the game,
-- and also in the StarterGui template so players who join later start with the right song.
local function setSongName(songName)
	local template = game.StarterGui:FindFirstChild("LofiMP3Player")
	local templateLabel = template and template:FindFirstChild("Frame") and template.Frame:FindFirstChild("MusicName")
	if templateLabel then
		templateLabel.Text = songName
	end
	for _, player in Players:GetPlayers() do
		local gui = player:FindFirstChild("PlayerGui")
		local label = gui and gui:FindFirstChild("LofiMP3Player")
		label = label and label:FindFirstChild("Frame") and label.Frame:FindFirstChild("MusicName")
		if label and label:IsA("TextLabel") then
			label.Text = songName
		end
	end
end

-- Playlist: each entry is a song ID, its display name, and its length in seconds.
local playlist = {
	{id = "rbxassetid://1836971210", name = "Smooth Sailing", duration = 72},
	{id = "rbxassetid://9038821481", name = "Head on Out C", duration = 171},
	{id = "rbxassetid://9046863253", name = "Poolside", duration = 165},
	{id = "rbxassetid://9046863579", name = "City Lights", duration = 120},
	{id = "rbxassetid://9045344148", name = "Chill Trip", duration = 127},
	{id = "rbxassetid://9047049362", name = "Fresh Lofi Hip Hop", duration = 123},
	{id = "rbxassetid://9047105702", name = "Light Dreamer", duration = 151},
	{id = "rbxassetid://9040313420", name = "Lofi bay", duration = 171},
}

print("Loading Playlist")

-- Create the sound source in SoundService.
local music = Instance.new("Sound")
music.Name = "Player"
music.Volume = 1
music.PlaybackSpeed = 1
music.Looped = false
local soundFolder = game.SoundService:FindFirstChild("Folder")
if soundFolder then
	music.Parent = soundFolder
else
	music.Parent = game.SoundService
end

print("Playing Lofi Playlist")

while true do
	for _, song in playlist do
		music.SoundId = song.id
		music:Play()
		setSongName(song.name)
		task.wait(song.duration)
	end
end
