-- 🌸 Itachi Menu (phiên bản hiển thị vui, không can thiệp game)
local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local NameBox = Instance.new("TextBox")
local CopyButton = Instance.new("TextButton")

ScreenGui.Name = "ItachiMenu"
ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Frame.BackgroundTransparency = 0.4
Frame.Position = UDim2.new(0.35, 0, 0.3, 0)
Frame.Size = UDim2.new(0, 300, 0, 200)

Title.Parent = Frame
Title.Text = "🌙 Itachi Menu 🌙"
Title.TextColor3 = Color3.fromRGB(255, 0, 0)
Title.Font = Enum.Font.SourceSansBold
Title.TextScaled = true
Title.Size = UDim2.new(1, 0, 0, 50)

NameBox.Parent = Frame
NameBox.PlaceholderText = "Nhập tên người..."
NameBox.Position = UDim2.new(0.1, 0, 0.4, 0)
NameBox.Size = UDim2.new(0.8, 0, 0, 40)

CopyButton.Parent = Frame
CopyButton.Text = "Copy Avatar (Hiển thị cho vui)"
CopyButton.Position = UDim2.new(0.1, 0, 0.7, 0)
CopyButton.Size = UDim2.new(0.8, 0, 0, 40)
CopyButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
CopyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CopyButton.Font = Enum.Font.SourceSansBold
CopyButton.TextScaled = true

CopyButton.MouseButton1Click:Connect(function()
	local playerName = NameBox.Text
	if playerName == "" then
		CopyButton.Text = "⚠️ Nhập tên trước đã!"
	else
		CopyButton.Text = "✅ Sao chép avatar " .. playerName .. " (giả lập)"
	end
end)
