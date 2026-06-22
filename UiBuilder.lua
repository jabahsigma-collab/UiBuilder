local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local localPlayer = Players.LocalPlayer
local playerGui = localPlayer:WaitForChild("PlayerGui")

-- Очистка старых копий интерфейса
if CoreGui:FindFirstChild("CompactStudioUIBuilder") then CoreGui.CompactStudioUIBuilder:Destroy() end
if playerGui:FindFirstChild("CompactStudioUIBuilder") then playerGui.CompactStudioUIBuilder:Destroy() end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "CompactStudioUIBuilder"
screenGui.ResetOnSpawn = false
screenGui.DisplayOrder = 1000

local success, result = pcall(function()
	screenGui.Parent = CoreGui
end)
if not success then
	screenGui.Parent = playerGui
end

-- Главное окно
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 820, 0, 480)
mainFrame.Position = UDim2.new(0.5, -410, 0.5, -240)
mainFrame.BackgroundColor3 = Color3.fromRGB(28, 28, 30)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 8)
mainCorner.Parent = mainFrame

-- Верхняя панель (Header)
local headerBar = Instance.new("Frame")
headerBar.Name = "HeaderBar"
headerBar.Size = UDim2.new(1, 0, 0, 38)
headerBar.BackgroundColor3 = Color3.fromRGB(36, 36, 40)
headerBar.BorderSizePixel = 0
headerBar.Parent = mainFrame

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 8)
headerCorner.Parent = headerBar

local headerFix = Instance.new("Frame")
headerFix.Name = "HeaderFix"
headerFix.Size = UDim2.new(1, 0, 0, 8)
headerFix.Position = UDim2.new(0, 0, 1, -8)
headerFix.BackgroundColor3 = Color3.fromRGB(36, 36, 40)
headerFix.BorderSizePixel = 0
headerFix.Parent = headerBar

local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Size = UDim2.new(1, -50, 1, 0)
titleLabel.Position = UDim2.new(0, 12, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "Luau UI Builder Pro v2.3 (Buttons Fixed)"
titleLabel.TextColor3 = Color3.fromRGB(245, 245, 250)
titleLabel.TextSize = 13
titleLabel.Font = Enum.Font.SourceSansBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = headerBar

local closeButton = Instance.new("TextButton")
closeButton.Name = "CloseButton"
closeButton.Size = UDim2.new(0, 38, 0, 38)
closeButton.Position = UDim2.new(1, -38, 0, 0)
closeButton.BackgroundTransparency = 1
closeButton.Text = "✕"
closeButton.TextColor3 = Color3.fromRGB(255, 95, 95)
closeButton.TextSize = 14
closeButton.Font = Enum.Font.SourceSansBold
closeButton.Parent = headerBar

closeButton.MouseButton1Click:Connect(function()
	screenGui:Destroy()
end)

-- Логика перетаскивания главного окна
local dragging, dragInput, dragStart, startPos
headerBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = mainFrame.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then dragging = false end
		end)
	end
end)
headerBar.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)
UserInputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		local delta = input.Position - dragStart
		mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
end)

-- Левая панель выбора элементов
local leftPanel = Instance.new("ScrollingFrame")
leftPanel.Name = "LeftPanel"
leftPanel.Size = UDim2.new(0, 150, 1, -38)
leftPanel.Position = UDim2.new(0, 0, 0, 38)
leftPanel.BackgroundColor3 = Color3.fromRGB(22, 22, 24)
leftPanel.BorderSizePixel = 0
leftPanel.ScrollBarThickness = 4
leftPanel.ScrollBarImageColor3 = Color3.fromRGB(70, 70, 75)
leftPanel.AutomaticCanvasSize = Enum.AutomaticSize.Y
leftPanel.CanvasSize = UDim2.new(0, 0, 0, 0)
leftPanel.Parent = mainFrame

local leftPadding = Instance.new("UIPadding")
leftPadding.PaddingTop = UDim.new(0, 10)
leftPadding.PaddingBottom = UDim.new(0, 10)
leftPadding.PaddingLeft = UDim.new(0, 10)
leftPadding.PaddingRight = UDim.new(0, 10)
leftPadding.Parent = leftPanel

local leftLayout = Instance.new("UIListLayout")
leftLayout.SortOrder = Enum.SortOrder.LayoutOrder
leftLayout.Padding = UDim.new(0, 8)
leftLayout.Parent = leftPanel

-- Контрастный рабочий холст
local canvasFrame = Instance.new("Frame")
canvasFrame.Name = "CanvasFrame"
canvasFrame.Size = UDim2.new(0, 420, 1, -78)
canvasFrame.Position = UDim2.new(0, 150, 0, 38)
canvasFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 20)
canvasFrame.BorderSizePixel = 0
canvasFrame.ClipsDescendants = true
canvasFrame.Parent = mainFrame

local canvasStroke = Instance.new("UIStroke")
canvasStroke.Color = Color3.fromRGB(45, 45, 48)
canvasStroke.Thickness = 1
canvasStroke.Parent = canvasFrame

-- Нижняя панель действий (Футер)
local footerBar = Instance.new("Frame")
footerBar.Name = "FooterBar"
footerBar.Size = UDim2.new(0, 420, 0, 40)
footerBar.Position = UDim2.new(0, 150, 1, -40)
footerBar.BackgroundColor3 = Color3.fromRGB(24, 24, 26)
footerBar.BorderSizePixel = 0
footerBar.Parent = mainFrame

-- Правая панель свойств
local rightPanel = Instance.new("ScrollingFrame")
rightPanel.Name = "RightPanel"
rightPanel.Size = UDim2.new(0, 250, 1, -38)
rightPanel.Position = UDim2.new(1, -250, 0, 38)
rightPanel.BackgroundColor3 = Color3.fromRGB(22, 22, 24)
rightPanel.BorderSizePixel = 0
rightPanel.ScrollBarThickness = 4
rightPanel.ScrollBarImageColor3 = Color3.fromRGB(70, 70, 75)
rightPanel.AutomaticCanvasSize = Enum.AutomaticSize.Y
rightPanel.CanvasSize = UDim2.new(0, 0, 0, 0)
rightPanel.Parent = mainFrame

local rightPadding = Instance.new("UIPadding")
rightPadding.PaddingTop = UDim.new(0, 10)
rightPadding.PaddingBottom = UDim.new(0, 10)
rightPadding.PaddingLeft = UDim.new(0, 10)
rightPadding.PaddingRight = UDim.new(0, 10)
rightPadding.Parent = rightPanel

local rightLayout = Instance.new("UIListLayout")
rightLayout.SortOrder = Enum.SortOrder.LayoutOrder
rightLayout.Padding = UDim.new(0, 6)
rightLayout.Parent = rightPanel

-- Логика выделения элементов
local selectedElement = nil
local selectionStroke = Instance.new("UIStroke")
selectionStroke.Color = Color3.fromRGB(0, 132, 255)
selectionStroke.Thickness = 2
selectionStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

local resizeMarker = Instance.new("Frame")
resizeMarker.Name = "ResizeMarker"
resizeMarker.Size = UDim2.new(0, 8, 0, 8)
resizeMarker.BackgroundColor3 = Color3.fromRGB(0, 132, 255)
resizeMarker.BorderSizePixel = 0
resizeMarker.ZIndex = 10

local elementData = {}
local elementCounters = {Frame = 0, Button = 0, TextBox = 0, ScrollingFrame = 0, CloseButton = 0, MinimizeButton = 0, TextLabel = 0, Toggle = 0, Checkbox = 0, Slider = 0}

local propNameBox, propTextBox, propWidthBox, propHeightBox, propColorBox, propCornerBox, propDraggableBtn, propDeleteBtn, propAnimTypeBtn, propAnimStyleBtn

local function createPropertyRow(labelTitle)
	local r = Instance.new("Frame") r.Size = UDim2.new(1, 0, 0, 42) r.BackgroundTransparency = 1
	local l = Instance.new("TextLabel") l.Size = UDim2.new(1, 0, 0, 14) l.BackgroundTransparency = 1 l.Text = labelTitle l.TextColor3 = Color3.fromRGB(165, 165, 170) l.TextSize = 11 l.Font = Enum.Font.SourceSans l.TextXAlignment = Enum.TextXAlignment.Left l.Parent = r
	return r
end

local function createPropertyTextBox(parentFrame)
	local b = Instance.new("TextBox") b.Size = UDim2.new(1, 0, 0, 24) b.Position = UDim2.new(0, 0, 0, 16) b.BackgroundColor3 = Color3.fromRGB(32, 32, 35) b.BorderSizePixel = 0 b.Text = "" b.TextColor3 = Color3.fromRGB(240, 240, 245) b.TextSize = 12 b.Font = Enum.Font.SourceSans b.TextXAlignment = Enum.TextXAlignment.Left b.ClearTextOnFocus = false b.Parent = parentFrame
	local p = Instance.new("UIPadding") p.PaddingLeft = UDim.new(0, 6) p.Parent = b
	local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, 4) c.Parent = b
	return b
end

local function createPropertyButton(parentFrame, isDanger)
	local btn = Instance.new("TextButton") btn.Size = UDim2.new(1, 0, 0, 24) btn.Position = UDim2.new(0, 0, 0, 16) btn.BackgroundColor3 = isDanger and Color3.fromRGB(180, 55, 55) or Color3.fromRGB(48, 48, 52) btn.BorderSizePixel = 0 btn.Text = "false" btn.TextColor3 = Color3.fromRGB(255, 255, 255) btn.TextSize = 12 btn.Font = Enum.Font.SourceSansSemibold
	local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, 4) c.Parent = btn btn.Parent = parentFrame
	return btn
end

-- Инициализация инпутов свойств
propNameBox = createPropertyTextBox(createPropertyRow("Element Name")) propNameBox.Parent.Parent = rightPanel
propTextBox = createPropertyTextBox(createPropertyRow("Visible Text")) propTextBox.Parent.Parent = rightPanel
propWidthBox = createPropertyTextBox(createPropertyRow("Width (Pixels)")) propWidthBox.Parent.Parent = rightPanel
propHeightBox = createPropertyTextBox(createPropertyRow("Height (Pixels)")) propHeightBox.Parent.Parent = rightPanel
propColorBox = createPropertyTextBox(createPropertyRow("Color3 (R, G, B)")) propColorBox.Parent.Parent = rightPanel
propCornerBox = createPropertyTextBox(createPropertyRow("Corner Radius (px)")) propCornerBox.Parent.Parent = rightPanel
propDraggableBtn = createPropertyButton(createPropertyRow("Draggable In Game"), false) propDraggableBtn.Parent.Parent = rightPanel

-- КНОПКА УДАЛЕНИЯ ЭЛЕМЕНТА
local deleteRow = createPropertyRow("Manage Element")
propDeleteBtn = createPropertyButton(deleteRow, true)
propDeleteBtn.Text = "[ DELETE ELEMENT ]"
deleteRow.Parent = rightPanel

-- Разделитель Анимаций
local animHeaderRow = Instance.new("Frame") animHeaderRow.Size = UDim2.new(1, 0, 0, 26) animHeaderRow.BackgroundTransparency = 1 animHeaderRow.Parent = rightPanel
local animHeaderTxt = Instance.new("TextLabel") animHeaderTxt.Size = UDim2.new(1, 0, 1, 0) animHeaderTxt.BackgroundTransparency = 1 animHeaderTxt.Text = "--- ANIMATION SETTINGS ---" animHeaderTxt.TextColor3 = Color3.fromRGB(0, 132, 255) animHeaderTxt.TextSize = 11 animHeaderTxt.Font = Enum.Font.SourceSansBold animHeaderTxt.Parent = animHeaderRow

propAnimTypeBtn = createPropertyButton(createPropertyRow("Animation Trigger"), false) propAnimTypeBtn.Parent.Parent = rightPanel
propAnimStyleBtn = createPropertyButton(createPropertyRow("Animation Style"), false) propAnimStyleBtn.Parent.Parent = rightPanel

local function updatePropertiesPanel()
	if not selectedElement then
		propNameBox.Text = "" propTextBox.Text = "" propWidthBox.Text = "" propHeightBox.Text = "" propColorBox.Text = "" propCornerBox.Text = "" propDraggableBtn.Text = "false" propAnimTypeBtn.Text = "None" propAnimStyleBtn.Text = "None" return
	end
	local data = elementData[selectedElement]
	if data then
		propNameBox.Text = selectedElement.Name
		propTextBox.Text = data.Text or ""
		propWidthBox.Text = tostring(selectedElement.Size.X.Offset)
		propHeightBox.Text = tostring(selectedElement.Size.Y.Offset)
		local col = selectedElement.BackgroundColor3
		propColorBox.Text = string.format("%d, %d, %d", math.floor(col.R * 255), math.floor(col.G * 255), math.floor(col.B * 255))
		propCornerBox.Text = tostring(data.CornerRadius or 0)
		propDraggableBtn.Text = tostring(data.DraggableInGame or false)
		propAnimTypeBtn.Text = data.AnimTrigger or "None"
		propAnimStyleBtn.Text = data.AnimStyle or "None"
	end
end

local function selectElementObject(element)
	selectedElement = element
	selectionStroke.Parent = element
	resizeMarker.Parent = element
	resizeMarker.Position = UDim2.new(1, -8, 1, -8)
	updatePropertiesPanel()
end

local function deselectAllElements()
	selectedElement = nil
	selectionStroke.Parent = nil
	resizeMarker.Parent = nil
	updatePropertiesPanel()
end

-- Логика удаления выбранного элемента
propDeleteBtn.MouseButton1Click:Connect(function()
	if selectedElement then
		local toDestroy = selectedElement
		deselectAllElements()
		elementData[toDestroy] = nil
		toDestroy:Destroy()
	end
end)

canvasFrame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then deselectAllElements() end
end)

local function setupElementDraggingAndResizing(element)
	local elemDragging, elemResizing, dragStartPos, elemStartPos, elemStartSize
	element.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			selectElementObject(element)
			local mousePos = UserInputService:GetMouseLocation()
			local markerPos = resizeMarker.AbsolutePosition
			local markerSize = resizeMarker.AbsoluteSize
			if mousePos.X >= markerPos.X and mousePos.X <= markerPos.X + markerSize.X and mousePos.Y >= markerPos.Y + 36 and mousePos.Y <= markerPos.Y + 36 + markerSize.Y then
				elemResizing = true dragStartPos = input.Position elemStartSize = element.Size
			else
				elemDragging = true dragStartPos = input.Position elemStartPos = element.Position
			end
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			if elemDragging and selectedElement == element then
				local delta = input.Position - dragStartPos
				element.Position = UDim2.new(elemStartPos.X.Scale, elemStartPos.X.Offset + delta.X, elemStartPos.Y.Scale, elemStartPos.Y.Offset + delta.Y)
			elseif elemResizing and selectedElement == element then
				local delta = input.Position - dragStartPos
				local nw = math.max(15, elemStartSize.X.Offset + delta.X)
				local nh = math.max(15, elemStartSize.Y.Offset + delta.Y)
				element.Size = UDim2.new(0, nw, 0, nh)
				propWidthBox.Text = tostring(nw) propHeightBox.Text = tostring(nh)
			end
		end
	end)
	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			elemDragging = false elemResizing = false
		end
	end)
end

local function addNewWorkspaceElement(elementType)
	elementCounters[elementType] = elementCounters[elementType] + 1
	local varName = elementType .. "_" .. tostring(elementCounters[elementType])
	local element = nil
	local data = {Type = elementType, Text = elementType, CornerRadius = 0, DraggableInGame = false, AnimTrigger = "None", AnimStyle = "None"}
	
	if elementType == "Frame" then
		element = Instance.new("Frame") element.BackgroundColor3 = Color3.fromRGB(60, 60, 65) element.Size = UDim2.new(0, 110, 0, 110)
	elseif elementType == "Button" or elementType == "CloseButton" or elementType == "MinimizeButton" then
		element = Instance.new("TextButton") element.Text = elementType element.TextColor3 = Color3.fromRGB(255, 255, 255) element.TextSize = 13 element.Font = Enum.Font.SourceSansBold
		element.BackgroundColor3 = (elementType == "CloseButton") and Color3.fromRGB(220, 75, 75) or Color3.fromRGB(0, 132, 255)
		element.Size = (elementType == "Button") and UDim2.new(0, 110, 0, 32) or UDim2.new(0, 28, 0, 28)
	elseif elementType == "TextBox" then
		element = Instance.new("TextBox") element.BackgroundColor3 = Color3.fromRGB(40, 40, 44) element.Size = UDim2.new(0, 110, 0, 32) element.Text = "Input" element.TextColor3 = Color3.fromRGB(240, 240, 240) element.TextSize = 13 element.Font = Enum.Font.SourceSans
	elseif elementType == "ScrollingFrame" then
		element = Instance.new("ScrollingFrame") element.BackgroundColor3 = Color3.fromRGB(48, 48, 52) element.Size = UDim2.new(0, 120, 0, 120) element.ScrollBarThickness = 4 element.CanvasSize = UDim2.new(0, 0, 0, 200)
	elseif elementType == "TextLabel" then
		element = Instance.new("TextLabel") element.BackgroundColor3 = Color3.fromRGB(70, 70, 75) element.Size = UDim2.new(0, 110, 0, 28) element.Text = "Text Label" element.TextColor3 = Color3.fromRGB(255, 255, 255) element.TextSize = 13 element.Font = Enum.Font.SourceSans
	elseif elementType == "Toggle" then
		element = Instance.new("TextButton") element.BackgroundColor3 = Color3.fromRGB(52, 52, 58) element.Size = UDim2.new(0, 100, 0, 32) element.Text = "Toggle: OFF" element.TextColor3 = Color3.fromRGB(245, 245, 250) element.TextSize = 12 element.Font = Enum.Font.SourceSans
		local ind = Instance.new("Frame") ind.Name = "Indicator" ind.Size = UDim2.new(0, 6, 1, 0) ind.BackgroundColor3 = Color3.fromRGB(235, 75, 75) ind.BorderSizePixel = 0 ind.Parent = element
	elseif elementType == "Checkbox" then
		element = Instance.new("TextButton") element.BackgroundColor3 = Color3.fromRGB(42, 42, 48) element.Size = UDim2.new(0, 24, 0, 24) element.Text = ""
		local m = Instance.new("TextLabel") m.Name = "CheckMark" m.Size = UDim2.new(1, 0, 1, 0) m.BackgroundTransparency = 1 m.Text = "✓" m.TextColor3 = Color3.fromRGB(0, 132, 255) m.TextSize = 15 m.Font = Enum.Font.SourceSansBold m.Visible = false m.Parent = element
	elseif elementType == "Slider" then
		element = Instance.new("Frame") element.BackgroundColor3 = Color3.fromRGB(58, 58, 64) element.Size = UDim2.new(0, 130, 0, 8)
		local th = Instance.new("Frame") th.Name = "Thumb" th.Size = UDim2.new(0, 12, 0, 14) th.Position = UDim2.new(0.5, -6, 0.5, -7) th.BackgroundColor3 = Color3.fromRGB(0, 132, 255) th.Parent = element
	end
	
	if element then
		element.Name = varName
		element.Position = UDim2.new(0, 30, 0, 30)
		element.BorderSizePixel = 0
		element.Active = true
		element.Parent = canvasFrame
		elementData[element] = data
		setupElementDraggingAndResizing(element)
		selectElementObject(element)
	end
end

-- Наполнение левой панели кнопками создания элементов
local availableElements = {"Frame", "Button", "TextBox", "ScrollingFrame", "CloseButton", "MinimizeButton", "TextLabel", "Toggle", "Checkbox", "Slider"}
for _, name in ipairs(availableElements) do
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, 0, 0, 28)
	b.BackgroundColor3 = Color3.fromRGB(46, 46, 50)
	b.BorderSizePixel = 0
	b.Text = "+ " .. name
	b.TextColor3 = Color3.fromRGB(235, 235, 240)
	b.TextSize = 12
	b.Font = Enum.Font.SourceSansSemibold
	b.Parent = leftPanel
	
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, 4)
	c.Parent = b
	
	b.MouseButton1Click:Connect(function() addNewWorkspaceElement(name) end)
end

-- Синхронизация полей ввода
propNameBox.FocusLost:Connect(function() if selectedElement and propNameBox.Text ~= "" then selectedElement.Name = propNameBox.Text end end)
propTextBox.FocusLost:Connect(function() if selectedElement and elementData[selectedElement] then elementData[selectedElement].Text = propTextBox.Text pcall(function() selectedElement.Text = propTextBox.Text end) end end)
propWidthBox.FocusLost:Connect(function() if selectedElement and tonumber(propWidthBox.Text) then selectedElement.Size = UDim2.new(0, tonumber(propWidthBox.Text), 0, selectedElement.Size.Y.Offset) end end)
propHeightBox.FocusLost:Connect(function() if selectedElement and tonumber(propHeightBox.Text) then selectedElement.Size = UDim2.new(0, selectedElement.Size.X.Offset, 0, tonumber(propHeightBox.Text)) end end)
propColorBox.FocusLost:Connect(function()
	if selectedElement then
		local r, g, b = propColorBox.Text:match("(%d+)%s*,%s*(%d+)%s*,%s*(%d+)")
		if r and g and b then selectedElement.BackgroundColor3 = Color3.fromRGB(tonumber(r), tonumber(g), tonumber(b)) end
	end
end)

propCornerBox.FocusLost:Connect(function()
	if selectedElement and elementData[selectedElement] then
		local val = tonumber(propCornerBox.Text) or 0
		elementData[selectedElement].CornerRadius = val
		local c = selectedElement:FindFirstChildOfClass("UICorner")
		if val > 0 then
			if not c then c = Instance.new("UICorner") c.Parent = selectedElement end
			c.CornerRadius = UDim.new(0, val)
		else
			if c then c:Destroy() end
		end
	end
end)

propDraggableBtn.MouseButton1Click:Connect(function()
	if selectedElement and elementData[selectedElement] then
		elementData[selectedElement].DraggableInGame = not elementData[selectedElement].DraggableInGame
		propDraggableBtn.Text = tostring(elementData[selectedElement].DraggableInGame)
	end
end)

local trigStyles = {"None", "On Open", "On Close"}
propAnimTypeBtn.MouseButton1Click:Connect(function()
	if selectedElement and elementData[selectedElement] then
		local cur = table.find(trigStyles, elementData[selectedElement].AnimTrigger) or 1
		local nextIdx = (cur % #trigStyles) + 1
		elementData[selectedElement].AnimTrigger = trigStyles[nextIdx]
		propAnimTypeBtn.Text = trigStyles[nextIdx]
	end
end)

local animStyles = {"None", "Fade", "Scale", "Slide"}
propAnimStyleBtn.MouseButton1Click:Connect(function()
	if selectedElement and elementData[selectedElement] then
		local cur = table.find(animStyles, elementData[selectedElement].AnimStyle) or 1
		local nextIdx = (cur % #animStyles) + 1
		elementData[selectedElement].AnimStyle = animStyles[nextIdx]
		propAnimStyleBtn.Text = animStyles[nextIdx]
	end
end)

-- Буфер обмена
local function copyToClipboard(text, actionButton)
	local setclip = setclipboard or toclipboard or (Clipboard and Clipboard.set)
	if setclip then
		local success = pcall(function() setclip(text) end)
		if success then
			local oldText = actionButton.Text
			actionButton.Text = "✓ Copied!"
			task.delay(1.2, function() actionButton.Text = oldText end)
			return
		end
	end
	print("\n--- BUILDER OUTPUT CONTENT ---\n" .. text .. "\n------------------------------")
	local oldText = actionButton.Text
	actionButton.Text = "⚠ Sent to Console (F9)"
	task.delay(2, function() actionButton.Text = oldText end)
end

local function getClipboardText()
	local getclip = getclipboard or fromclipboard or (Clipboard and Clipboard.get)
	if getclip then
		local success, txt = pcall(function() return getclip() end)
		if success and txt then return txt end
	end
	return nil
end

-- Нижние функциональные кнопки интерфейса
local copyJsonBtn = Instance.new("TextButton")
copyJsonBtn.Size = UDim2.new(0, 120, 0, 28) copyJsonBtn.Position = UDim2.new(0.2, -60, 0.5, -14) copyJsonBtn.BackgroundColor3 = Color3.fromRGB(46, 130, 95) copyJsonBtn.Text = "Copy JSON" copyJsonBtn.TextColor3 = Color3.fromRGB(255, 255, 255) copyJsonBtn.Font = Enum.Font.SourceSansBold copyJsonBtn.Parent = footerBar
Instance.new("UICorner").CornerRadius = UDim.new(0, 4) copyJsonBtn.UICorner.Parent = copyJsonBtn

local loadJsonBtn = Instance.new("TextButton")
loadJsonBtn.Size = UDim2.new(0, 120, 0, 28) loadJsonBtn.Position = UDim2.new(0.5, -60, 0.5, -14) loadJsonBtn.BackgroundColor3 = Color3.fromRGB(0, 132, 255) loadJsonBtn.Text = "Load JSON" loadJsonBtn.TextColor3 = Color3.fromRGB(255, 255, 255) loadJsonBtn.Font = Enum.Font.SourceSansBold loadJsonBtn.Parent = footerBar
Instance.new("UICorner").CornerRadius = UDim.new(0, 4) loadJsonBtn.UICorner.Parent = loadJsonBtn

local clearCanvasButton = Instance.new("TextButton")
clearCanvasButton.Size = UDim2.new(0, 120, 0, 28) clearCanvasButton.Position = UDim2.new(0.8, -60, 0.5, -14) clearCanvasButton.BackgroundColor3 = Color3.fromRGB(165, 50, 50) clearCanvasButton.Text = "Clear All" clearCanvasButton.TextColor3 = Color3.fromRGB(255, 255, 255) clearCanvasButton.Font = Enum.Font.SourceSansBold clearCanvasButton.Parent = footerBar
Instance.new("UICorner").CornerRadius = UDim.new(0, 4) clearCanvasButton.UICorner.Parent = clearCanvasButton

clearCanvasButton.MouseButton1Click:Connect(function()
	deselectAllElements()
	for _, child in ipairs(canvasFrame:GetChildren()) do if elementData[child] then child:Destroy() end end
	elementData = {}
end)

-- ЛОГИКА ЭКСПОРТА (COPY JSON)
copyJsonBtn.MouseButton1Click:Connect(function()
	local children = canvasFrame:GetChildren()
	local jsonLines = {"{", '  "elements": ['}
	local entries = {}
	for _, child in ipairs(children) do
		local data = elementData[child]
		if data then
			local col = child.BackgroundColor3
			local item = string.format(
				'    {\n      "name": "%s",\n      "type": "%s",\n      "x": %d,\n      "y": %d,\n      "w": %d,\n      "h": %d,\n      "rgb": [%d, %d, %d],\n      "radius": %d,\n      "draggable": %s,\n      "animTrigger": "%s",\n      "animStyle": "%s"\n    }',
				child.Name, data.Type, child.Position.X.Offset, child.Position.Y.Offset, child.Size.X.Offset, child.Size.Y.Offset,
				math.floor(col.R*255), math.floor(col.G*255), math.floor(col.B*255), data.CornerRadius or 0, tostring(data.DraggableInGame), data.AnimTrigger, data.AnimStyle
			)
			table.insert(entries, item)
		end
	end
	table.insert(jsonLines, table.concat(entries, ",\n"))
	table.insert(jsonLines, "  ]")
	table.insert(jsonLines, "}")
	copyToClipboard(table.concat(jsonLines, "\n"), copyJsonBtn)
end)

-- ЛОГИКА ИМПОРТА (LOAD JSON)
loadJsonBtn.MouseButton1Click:Connect(function()
	local clipboardData = getClipboardText()
	if not clipboardData or clipboardData == "" then
		loadJsonBtn.Text = "❌ Clipboard Empty!"
		task.delay(1.5, function() loadJsonBtn.Text = "Load JSON" end)
		return
	end
	
	local parsed, structure = pcall(function() return HttpService:JSONDecode(clipboardData) end)
	if not parsed or not structure or not structure.elements then
		loadJsonBtn.Text = "❌ Invalid JSON Data!"
		task.delay(1.5, function() loadJsonBtn.Text = "Load JSON" end)
		return
	end
	
	-- Очистка перед импортом
	deselectAllElements()
	for _, child in ipairs(canvasFrame:GetChildren()) do if elementData[child] then child:Destroy() end end
	elementData = {}
	
	-- Восстановление объектов
	for _, item in ipairs(structure.elements) do
		local elementType = item.type
		local element = nil
		local data = {
			Type = elementType, 
			Text = item.name or elementType, 
			CornerRadius = item.radius or 0, 
			DraggableInGame = item.draggable or false, 
			AnimTrigger = item.animTrigger or "None", 
			AnimStyle = item.animStyle or "None"
		}
		
		if elementType == "Frame" then
			element = Instance.new("Frame")
		elseif elementType == "Button" or elementType == "CloseButton" or elementType == "MinimizeButton" or elementType == "Toggle" or elementType == "Checkbox" then
			element = Instance.new("TextButton")
		elseif elementType == "TextBox" then
			element = Instance.new("TextBox")
		elseif elementType == "ScrollingFrame" then
			element = Instance.new("ScrollingFrame")
		elseif elementType == "TextLabel" then
			element = Instance.new("TextLabel")
		elseif elementType == "Slider" then
			element = Instance.new("Frame")
		end
		
		if element then
			element.Name = item.name or (elementType .. "_Loaded")
			element.Position = UDim2.new(0, item.x or 30, 0, item.y or 30)
			element.Size = UDim2.new(0, item.w or 100, 0, item.h or 32)
			if item.rgb then
				element.BackgroundColor3 = Color3.fromRGB(item.rgb[1], item.rgb[2], item.rgb[3])
			else
				element.BackgroundColor3 = Color3.fromRGB(60,60,65)
			end
			element.BorderSizePixel = 0
			element.Active = true
			element.Parent = canvasFrame
			elementData[element] = data
			
			applyLoadedVisuals(element, elementType, data)
			setupElementDraggingAndResizing(element)
		end
	end
	
	loadJsonBtn.Text = "✓ UI Restored!"
	task.delay(1.5, function() loadJsonBtn.Text = "Load JSON" end)
end)