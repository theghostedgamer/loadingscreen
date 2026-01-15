local Player = game.Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local Allowed = game.ReplicatedStorage.IsWhitelisted:InvokeServer()

if not Allowed then
	script.Closed.Enabled = true
	script.Closed.Parent = script.Parent
elseif Player:FindFirstChild("DataLoaded") == nil then
	
	spawn(function()
		repeat wait() until Player.Character
		Player.Character.PrimaryPart.Anchored = true
	end)	
	
	local Teleported = false
	local TimeStamp 
	game:GetService("TeleportService").LocalPlayerArrivedFromTeleport:connect(function(Gui,Data)
		if Data and Data.Express == true then
			Teleported = true
			TimeStamp = Data.TimeStamp
		end
	end)
	
	if Teleported then -- Give them a faster load in if they teleported in
		
		game.Players.LocalPlayer:WaitForChild("PlayerGui")
		local GUI = script.GUI
		GUI.Enabled = true
		GUI.Parent = game.Players.LocalPlayer.PlayerGui
		wait()
		
		local Success
		local Error
	

	
	else

		local PlayerGui = script.Parent

		local IntroGui = script.IntroGui
		IntroGui.Parent = PlayerGui
		IntroGui.Enabled = true
		script.Parent.ScreenGui.Enabled = false
		
		-- Create blur effect
		local blurEffect = Instance.new("BlurEffect")
		blurEffect.Name = "LoadingBlur"
		blurEffect.Size = 24
		blurEffect.Parent = game.Lighting
		
		-- Create title
		local title = Instance.new("TextLabel")
		title.Name = "GameTitle"
		title.Size = UDim2.new(0, 400, 0, 60)
		title.Position = UDim2.new(0.5, -200, 0.1, 0)
		title.BackgroundTransparency = 1
		title.Text = "Mine Tycoon"
		title.TextColor3 = Color3.new(1, 1, 1)
		title.TextStrokeTransparency = 0
		title.TextStrokeColor3 = Color3.new(0, 0, 0)
		title.Font = Enum.Font.SourceSansBold
		title.TextSize = 48
		title.Parent = IntroGui
		title.TextTransparency = 1
		
		-- Create progress bar container
		local progressContainer = Instance.new("Frame")
		progressContainer.Name = "ProgressContainer"
		progressContainer.Size = UDim2.new(0, 300, 0, 80)
		progressContainer.Position = UDim2.new(0.5, -150, 0.7, 0)
		progressContainer.BackgroundTransparency = 1
		progressContainer.Parent = IntroGui
		
		-- Create progress bar background
		local progressBarBg = Instance.new("Frame")
		progressBarBg.Name = "ProgressBarBg"
		progressBarBg.Size = UDim2.new(1, 0, 0, 20)
		progressBarBg.Position = UDim2.new(0, 0, 0, 0)
		progressBarBg.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
		progressBarBg.BorderSizePixel = 0
		progressBarBg.Parent = progressContainer
		
		-- Add corner rounding to background
		local bgCorner = Instance.new("UICorner")
		bgCorner.CornerRadius = UDim.new(0, 10)
		bgCorner.Parent = progressBarBg
		
		-- Create progress bar fill
		local progressBar = Instance.new("Frame")
		progressBar.Name = "ProgressBar"
		progressBar.Size = UDim2.new(0, 0, 1, 0)
		progressBar.Position = UDim2.new(0, 0, 0, 0)
		progressBar.BackgroundColor3 = Color3.new(0.2, 1, 0.4)
		progressBar.BorderSizePixel = 0
		progressBar.Parent = progressBarBg
		
		-- Add corner rounding to progress fill
		local fillCorner = Instance.new("UICorner")
		fillCorner.CornerRadius = UDim.new(0, 10)
		fillCorner.Parent = progressBar
		
		-- Create status text
		local statusText = Instance.new("TextLabel")
		statusText.Name = "StatusText"
		statusText.Size = UDim2.new(1, 0, 0, 30)
		statusText.Position = UDim2.new(0, 0, 0, 30)
		statusText.BackgroundTransparency = 1
		statusText.Text = "Preparing to load..."
		statusText.TextColor3 = Color3.new(1, 1, 1)
		statusText.TextStrokeTransparency = 0
		statusText.TextStrokeColor3 = Color3.new(0, 0, 0)
		statusText.Font = Enum.Font.SourceSans
		statusText.TextSize = 18
		statusText.Parent = progressContainer
		
		-- Initially hide progress container
		progressContainer.Visible = false
		
		-- Camera rotation setup
		local camera = workspace.CurrentCamera
		local originalCameraType = camera.CameraType
		local originalCFrame = camera.CFrame
		local rotationAngle = 0
		local rotationSpeed = 0.5
		local rotationRadius = 15
		local rotationHeight = 5
		local isRotating = true
		
		-- Wait for character
		repeat wait() until Player.Character and Player.Character.PrimaryPart
		local character = Player.Character
		local characterPosition = character.PrimaryPart.Position
		
		-- Set camera for rotation
		camera.CameraType = Enum.CameraType.Scriptable
		
		-- Camera rotation function
		local function updateCamera()
			if isRotating and character and character.PrimaryPart then
				rotationAngle = rotationAngle + rotationSpeed * RunService.Heartbeat:Wait()
				local targetPosition = character.PrimaryPart.Position
				local cameraX = targetPosition.X + math.cos(rotationAngle) * rotationRadius
				local cameraZ = targetPosition.Z + math.sin(rotationAngle) * rotationRadius
				local cameraY = targetPosition.Y + rotationHeight
				
				camera.CFrame = CFrame.new(Vector3.new(cameraX, cameraY, cameraZ), targetPosition)
			end
		end
		
		-- Start camera rotation
		local rotationConnection = RunService.Heartbeat:Connect(updateCamera)
		
		local Enabled = true
		local loadingin = false
		
		IntroGui:WaitForChild("Play")


		IntroGui.Play.MouseEnter:connect(function()
			if IntroGui.Play.ImageColor3 == Color3.new(1,1,1) then
				IntroGui.Play.ImageColor3 = Color3.new(117/255, 1, 20/25)
			end
		end)
		IntroGui.Play.MouseLeave:connect(function()
			if IntroGui.Play.ImageColor3 == Color3.new(117/255, 1, 20/25) then
				IntroGui.Play.ImageColor3 = Color3.new(1,1,1)
			end	
		end)
		
		
		local function LoadIn()
			if not loadingin then
				loadingin = true
				
				-- Hide play button and show progress
				IntroGui.Play.Visible = false
				progressContainer.Visible = true
				
				-- Animate progress through loading stages
				local stages = {
					{text = "Loading player data...", progress = 0.2, delay = 0.5},
					{text = "Loading mine data...", progress = 0.4, delay = 0.8},
					{text = "Loading inventory...", progress = 0.6, delay = 0.6},
					{text = "Finalizing setup...", progress = 0.8, delay = 0.4},
					{text = "Ready to play!", progress = 1.0, delay = 0.3}
				}
				
				for _, stage in ipairs(stages) do
					statusText.Text = stage.text
					
					-- Animate progress bar
					local progressTween = TweenService:Create(progressBar, TweenInfo.new(stage.delay, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(stage.progress, 0, 1, 0)})
					progressTween:Play()
					progressTween.Completed:Wait()
				end
				
				-- Actually load the data
				local Success,Error = game.ReplicatedStorage.LoadData:InvokeServer()		
				
				if Success then
					statusText.Text = "Success! Entering game..."
					statusText.TextColor3 = Color3.new(0.5,1,0.5)
					progressBar.BackgroundColor3 = Color3.new(0.2, 1, 0.4)
				else
					print(Error)
					statusText.Text = "Loading failed! ROBLOX servers may be down. Try again later."
					statusText.TextColor3 = Color3.new(1,0.5,0.5)
					progressBar.BackgroundColor3 = Color3.new(1,0.3,0.3)
				end
				
				repeat wait(0.1) until game.Players.LocalPlayer:FindFirstChild("DataLoaded") ~= nil
		
				local function tween(Object, Properties, Value, Time)
					Time = Time or 0.5
				
					local propertyGoals = {}
					
					local Table = (type(Value) == "table" and true) or false
					
					for i,Property in pairs(Properties) do
						propertyGoals[Property] = Table and Value[i] or Value
					end
					local tweenInfo = TweenInfo.new(
						Time,
						Enum.EasingStyle.Linear,
						Enum.EasingDirection.Out
					)
					local tween = game:GetService("TweenService"):Create(Object,tweenInfo,propertyGoals)
					tween:Play()
				end
				
				
				-- Fade out blur
				local blurTween = TweenService:Create(blurEffect, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = 0})
				blurTween:Play()
				
				-- Fade out title and progress container
				local titleTween = TweenService:Create(title, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 1})
				titleTween:Play()
				
				local progressTween = TweenService:Create(progressContainer, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 1})
				progressTween:Play()
				
				tween(game.Lighting.IntroBlack,{"Brightness"},-1,1)

				-- Stop camera rotation and restore camera
				isRotating = false
				if rotationConnection then
					rotationConnection:Disconnect()
				end
				camera.CameraType = originalCameraType
				
				-- Clean up effects after fade
				blurTween.Completed:Wait()
				blurEffect:Destroy()
				title:Destroy()
				progressContainer:Destroy()
				
				Enabled = false
				game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All,true)
			end
		end

		IntroGui.Play.MouseButton1Click:connect(LoadIn)	
		

		
		game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All,false)
		if game.PlaceId == 0 then
			IntroGui.Update.Text = "Testing Environment"
		end
		local starttime = tick()

		repeat wait() until workspace.CurrentCamera ~= nil

		IntroGui.Play.ImageTransparency = 1

		local X = workspace.CurrentCamera.ViewportSize.X + 10
		local Y = workspace.CurrentCamera.ViewportSize.Y + 40
		local XYImgSize = 1.77777777778 -- What X/Y SHOULD be
		local XYRatio = X/Y -- What X/Y IS
		if XYRatio < XYImgSize then
			-- X/Y = 1.7..
			-- X = 1.7.. * Y
			X = math.ceil(XYImgSize * Y)
		end

		local Player = game.Players.LocalPlayer

		print(starttime - tick())

		for i=1,30 do
			wait()

			IntroGui.LoadingText.TextTransparency = IntroGui.LoadingText.TextTransparency + 1/30
			IntroGui.LoadingText.TextStrokeTransparency = IntroGui.LoadingText.TextStrokeTransparency + 1/30
		end

		wait(0.5)
		
		IntroGui.Play.Visible = true


		for i=1,20 do
			wait()
			IntroGui.Update.TextTransparency = IntroGui.Update.TextTransparency - 1/20
			IntroGui.Update.TextStrokeTransparency = IntroGui.Update.TextStrokeTransparency - 1/20
		end
		for i=1,15 do
			wait()
			IntroGui.Play.ImageTransparency = IntroGui.Play.ImageTransparency - 1/15
		end
		if game:GetService("UserInputService").GamepadEnabled then
			IntroGui.Play.Xbox.Visible = true
		end

		game:GetService("UserInputService").InputBegan:connect(function(Input)
			if Input.UserInputType == Enum.UserInputType.Gamepad1 or Input.UserInputType == Enum.UserInputType.Gamepad2 or Input.KeyCode == Enum.KeyCode.ButtonA then
				LoadIn()
			end
		end)
	end
else
	script:Destroy()
end
