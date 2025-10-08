local ghostLib = {}

function ghostLib.CreateTab(name, parent)
	if not parent then error("Parent frame required") end
	local Button = Instance.new("TextButton", parent)
	Button.Size = UDim2.new(1, -10, 0, 35)
	Button.Text = name
	Button.BackgroundColor3 = Color3.fromRGB(0,0,0)
	Button.BorderColor3 = Color3.fromRGB(255,255,255)
	Button.BorderSizePixel = 2
	Button.TextColor3 = Color3.fromRGB(255,255,255)
	Button.Font = Enum.Font.SourceSansBold
	Button.TextSize = 17

	local Scroll = Instance.new("ScrollingFrame", parent)
	Scroll.Size = UDim2.new(1,0,1,0)
	Scroll.CanvasSize = UDim2.new(0,0,0,0)
	Scroll.ScrollBarThickness = 8
	Scroll.ScrollBarImageColor3 = Color3.fromRGB(255,255,255)
	Scroll.BackgroundTransparency = 1
	Scroll.Visible = false

	local List = Instance.new("UIListLayout", Scroll)
	List.Padding = UDim.new(0,10)
	List.SortOrder = Enum.SortOrder.LayoutOrder

	Button.MouseButton1Click:Connect(function()
		for _, tab in pairs(parent:GetChildren()) do
			if tab:IsA("ScrollingFrame") then
				tab.Visible = false
			end
		end
		Scroll.Visible = true
	end)

	List:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		Scroll.CanvasSize = UDim2.new(0,0,0,List.AbsoluteContentSize.Y+20)
	end)

	return Scroll
end

function ghostLib.AddScriptButton(tabFrame, text, url)
	local Btn = Instance.new("TextButton", tabFrame)
	Btn.Size = UDim2.new(1,-20,0,50)
	Btn.BackgroundColor3 = Color3.fromRGB(0,0,0)
	Btn.BorderColor3 = Color3.fromRGB(255,255,255)
	Btn.BorderSizePixel = 2
	Btn.Text = text
	Btn.TextColor3 = Color3.fromRGB(255,255,255)
	Btn.Font = Enum.Font.SourceSansBold
	Btn.TextSize = 18

	Btn.MouseButton1Click:Connect(function()
		pcall(function()
			loadstring(game:HttpGet(url))()
		end)
	end)
end

function ghostLib.AddScriptButtonWithDescription(tabFrame, text, url, description)
	local Btn = Instance.new("TextButton", tabFrame)
	Btn.Size = UDim2.new(1,-20,0,50)
	Btn.BackgroundColor3 = Color3.fromRGB(0,0,0)
	Btn.BorderColor3 = Color3.fromRGB(255,255,255)
	Btn.BorderSizePixel = 2
	Btn.Text = text
	Btn.TextColor3 = Color3.fromRGB(255,255,255)
	Btn.Font = Enum.Font.SourceSansBold
	Btn.TextSize = 18

	Btn.MouseButton1Click:Connect(function()
		pcall(function()
			loadstring(game:HttpGet(url))()
		end)
	end)

	if description then
		local DescLabel = Instance.new("TextLabel", tabFrame)
		DescLabel.Size = UDim2.new(1,-20,0,25)
		DescLabel.BackgroundTransparency = 1
		DescLabel.Text = description
		DescLabel.TextColor3 = Color3.fromRGB(255,255,255)
		DescLabel.Font = Enum.Font.SourceSans
		DescLabel.TextSize = 14
		DescLabel.TextWrapped = true
	end
end

return ghostLib
