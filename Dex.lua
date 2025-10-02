-- Servicios
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "Script Viewer"
screenGui.Parent = playerGui

-- Frame principal
local main = Instance.new("Frame", screenGui)
main.Name = "Main"
main.Size = UDim2.new(0, 500, 0, 400)
main.Position = UDim2.new(0, 306, 0, 0)
main.BackgroundTransparency = 1
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true

-- TopBar + Title + Close/Minimize
local topBar = Instance.new("TextButton", main)
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, 0, 0, 20)
topBar.Position = UDim2.new(0, 0, 0, 0)
topBar.BackgroundColor3 = Color3.fromRGB(52,52,52)
topBar.BorderSizePixel = 0
topBar.Text = ""

local title = Instance.new("TextLabel", main)
title.Name = "Title"
title.Size = UDim2.new(1, -10, 0, 20)
title.Position = UDim2.new(0, 5, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Script Viewer"
title.TextColor3 = Color3.fromRGB(255,255,255)
title.TextSize = 14
title.Font = Enum.Font.SourceSans
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextYAlignment = Enum.TextYAlignment.Center

local close = Instance.new("TextButton", main)
close.Name = "Close"
close.Size = UDim2.new(0,16,0,16)
close.Position = UDim2.new(1,-18,0,2)
close.BackgroundTransparency = 1
close.Text = ""
local closeImg = Instance.new("ImageLabel", close)
closeImg.Size = UDim2.new(0,10,0,10)
closeImg.Position = UDim2.new(0,3,0,3)
closeImg.BackgroundTransparency = 1
closeImg.Image = "rbxassetid://5054663650"
close.MouseButton1Click:Connect(function() screenGui:Destroy() end)

local minimize = Instance.new("TextButton", main)
minimize.Name = "Minimize"
minimize.Size = UDim2.new(0,16,0,16)
minimize.Position = UDim2.new(1,-36,0,2)
minimize.BackgroundTransparency = 1
minimize.Text = ""
local minimizeImg = Instance.new("ImageLabel", minimize)
minimizeImg.Size = UDim2.new(0,10,0,10)
minimizeImg.Position = UDim2.new(0,3,0,3)
minimizeImg.BackgroundTransparency = 1
minimizeImg.Image = "rbxassetid://5034768003"

-- Content
local content = Instance.new("Frame", main)
content.Name = "Content"
content.Size = UDim2.new(1,0,1,-20)
content.Position = UDim2.new(0,0,0,20)
content.BackgroundColor3 = Color3.fromRGB(45,45,45)
content.BorderSizePixel = 0

-- Botones
local copyButton = Instance.new("TextButton", content)
copyButton.Name = "CopyToClipboard"
copyButton.Size = UDim2.new(0.4,0,0,20)
copyButton.Position = UDim2.new(0,0,0,0)
copyButton.BackgroundTransparency = 1
copyButton.Text = "Copy to Clipboard"
copyButton.TextColor3 = Color3.fromRGB(255,255,255)
copyButton.TextSize = 8
copyButton.Font = Enum.Font.Legacy

local saveButton = Instance.new("TextButton", content)
saveButton.Name = "SaveToFile"
saveButton.Size = UDim2.new(0.3,0,0,20)
saveButton.Position = UDim2.new(0,180,0,0)
saveButton.BackgroundTransparency = 1
saveButton.Text = "Save to File"
saveButton.TextColor3 = Color3.fromRGB(255,255,255)
saveButton.TextSize = 8
saveButton.Font = Enum.Font.Legacy

local dumpButton = Instance.new("TextButton", content)
dumpButton.Name = "DumpFunctions"
dumpButton.Size = UDim2.new(0.3,0,0,20)
dumpButton.Position = UDim2.new(0.7,0,0,0)
dumpButton.BackgroundTransparency = 1
dumpButton.Text = "Dump Functions"
dumpButton.TextColor3 = Color3.fromRGB(255,255,255)
dumpButton.TextSize = 8
dumpButton.Font = Enum.Font.Legacy

local line = Instance.new("Frame", content)
line.Name = "Line"
line.Size = UDim2.new(1,0,0,1)
line.Position = UDim2.new(0,0,0,20)
line.BackgroundColor3 = Color3.fromRGB(33,33,33)

-- EditorContainer
local editorContainer = Instance.new("Frame", content)
editorContainer.Name = "EditorContainer"
editorContainer.Position = UDim2.new(0,0,0,20)
editorContainer.Size = UDim2.new(1,0,1,-20)
editorContainer.BackgroundColor3 = Color3.fromRGB(36,36,36)
editorContainer.BorderSizePixel = 0

-- ScrollingFrame
local scrollFrame = Instance.new("ScrollingFrame", editorContainer)
scrollFrame.Size = UDim2.new(1,0,1,0)
scrollFrame.Position = UDim2.new(0,0,0,0)
scrollFrame.BackgroundTransparency = 1
scrollFrame.BorderSizePixel = 0
scrollFrame.ScrollBarThickness = 6
scrollFrame.ClipsDescendants = true
scrollFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y

-- Columna de líneas
local linesFrame = Instance.new("Frame", scrollFrame)
linesFrame.Name = "Lines"
linesFrame.Position = UDim2.new(0,0,0,0)
linesFrame.Size = UDim2.new(0,40,1,0)
linesFrame.BackgroundTransparency = 1

local lineNumbers = Instance.new("TextLabel", linesFrame)
lineNumbers.Name = "LineNumbers"
lineNumbers.Size = UDim2.new(1,0,1,0)
lineNumbers.Position = UDim2.new(0,0,0,0)
lineNumbers.BackgroundTransparency = 1
lineNumbers.TextColor3 = Color3.fromRGB(204,204,204)
lineNumbers.TextSize = 14
lineNumbers.Font = Enum.Font.Code
lineNumbers.TextXAlignment = Enum.TextXAlignment.Center
lineNumbers.TextYAlignment = Enum.TextYAlignment.Top

-- TextBox editable (invisible)
local editBox = Instance.new("TextBox", scrollFrame)
editBox.Name = "EditBox"
editBox.Size = UDim2.new(1, -40, 1, 0)
editBox.Position = UDim2.new(0,40,0,0)
editBox.BackgroundTransparency = 1
editBox.BorderSizePixel = 0
editBox.Text = ""
editBox.TextColor3 = Color3.fromRGB(204,204,204)
editBox.TextSize = 14
editBox.Font = Enum.Font.Code
editBox.MultiLine = true
editBox.TextWrapped = false
editBox.ClipsDescendants = true
editBox.ClearTextOnFocus = false
editBox.TextEditable = true
editBox.TextXAlignment = Enum.TextXAlignment.Left
editBox.TextYAlignment = Enum.TextYAlignment.Top
editBox.TextTransparency = 1

-- Highlight Container
local highlightContainer = Instance.new("Folder", scrollFrame)
highlightContainer.Name = "HighlightRows"

-- Colores
local Syntax = {
    Text = Color3.fromRGB(204,204,204),
    Operator = Color3.fromRGB(204,204,204),
    Number = Color3.fromRGB(255,198,0),
    String = Color3.fromRGB(173,241,149),
    Comment = Color3.fromRGB(102,102,102),
    Keyword = Color3.fromRGB(248,109,124),
    BuiltIn = Color3.fromRGB(132,214,247),
    LocalMethod = Color3.fromRGB(253,251,172),
    LocalProperty = Color3.fromRGB(97,161,241),
    Nil = Color3.fromRGB(255,198,0),
    Bool = Color3.fromRGB(255,198,0),
    Function = Color3.fromRGB(248,109,124),
    Local = Color3.fromRGB(248,109,124),
    Self = Color3.fromRGB(248,109,124),
    FunctionName = Color3.fromRGB(253,251,172),
    Bracket = Color3.fromRGB(204,204,204)
}

local function colorToHex(c)
    return string.format("#%02x%02x%02x", math.floor(c.R*255), math.floor(c.G*255), math.floor(c.B*255))
end

-- Tokenizador
local keywords = {
    ["and"]=true,["break"]=true,["do"]=true,["else"]=true,["elseif"]=true,["end"]=true,
    ["false"]=true,["for"]=true,["function"]=true,["if"]=true,["in"]=true,["local"]=true,
    ["nil"]=true,["not"]=true,["or"]=true,["repeat"]=true,["return"]=true,["then"]=true,
    ["true"]=true,["until"]=true,["while"]=true
}

local specialFuncs = {["WaitForChild"]=true,["FindFirstChild"]=true,["GetService"]=true}
local specialBuiltIns = {
    ["game"]=true,
    ["Players"]=true,
    ["TweenService"]=true,
    ["ScreenGui"]=true,
    ["Instance"]=true,
    ["UDim2"]=true,
    ["Color3"]=true,
    ["Enum"]=true
}

local function tokenize(line)
    local tokens = {}
    local i = 1
    while i <= #line do
        local c = line:sub(i,i)
        if c == "-" and line:sub(i,i+1) == "--" then
            table.insert(tokens,{line:sub(i),"Comment"})
            break
        elseif c == '"' or c == "'" then
            local quote = c
            local j = i+1
            while j <= #line do
                if line:sub(j,j) == quote and line:sub(j-1,j-1) ~= "\\" then break end
                j=j+1
            end
            table.insert(tokens,{line:sub(i,j),"String"})
            i=j
        elseif c:match("%d") then
            local j=i
            while j <= #line and line:sub(j,j):match("[%d%.]") do j=j+1 end
            table.insert(tokens,{line:sub(i,j-1),"Number"})
            i=j-1
        elseif c:match("[%a_]") then
            local j=i
            while j <= #line and line:sub(j,j):match("[%w_]") do j=j+1 end
            table.insert(tokens,{line:sub(i,j-1),"Word"})
            i=j-1
        else
            table.insert(tokens,{c,"Operator"})
        end
        i=i+1
    end
    return tokens
end

local function detectType(tokens,index)
    local token = tokens[index]
    local val,typ = token[1], token[2]
    if typ ~= "Word" then return typ end
    if keywords[val] then return "Keyword" end
    if specialBuiltIns[val] then return "BuiltIn" end
    if specialFuncs[val] then return "LocalMethod" end
    if index > 1 and tokens[index-1][1] == "." then return "LocalProperty" end
    if index > 1 and tokens[index-1][1] == ":" then return "LocalMethod" end
    if val == "self" then return "Self" end
    if val == "true" or val == "false" then return "Bool" end
    if val == "nil" then return "Nil" end
    if index > 1 and tokens[index-1][1] == "function" then return "FunctionName" end
    return "Text"
end

local function highlightLine(line)
    local tokens = tokenize(line)
    local out = ""
    for i, token in ipairs(tokens) do
        local ttype = detectType(tokens,i)
        local color = Syntax[ttype] or Syntax.Text
        out = out .. string.format('<font color="%s">%s</font>', colorToHex(color), token[1])
    end
    return out
end

-- Renderizado de líneas
local function updateLinesHighlight()
    -- limpiar viejo highlight
    for _,c in ipairs(highlightContainer:GetChildren()) do c:Destroy() end
    for _,c in ipairs(linesFrame:GetChildren()) do
        if c:IsA("TextLabel") then c:Destroy() end
    end

    local text = editBox.Text or ""
    local linesTbl = {}
    for line in text:gmatch("([^\n]*)\n?") do
        table.insert(linesTbl, line)
    end

    local lineHeight = editBox.TextSize + 4
    local yOffset = 0

    for i, line in ipairs(linesTbl) do
        -- Highlight
        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, -40, 0, lineHeight)
        lbl.Position = UDim2.new(0, 40, 0, yOffset)
        lbl.BackgroundTransparency = 1
        lbl.Font = editBox.Font
        lbl.TextSize = editBox.TextSize
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.TextYAlignment = Enum.TextYAlignment.Top
        lbl.RichText = true
        lbl.TextWrapped = false
        lbl.Text = highlightLine(line)
        lbl.Parent = highlightContainer

        -- Número de línea
        local numLbl = Instance.new("TextLabel")
        numLbl.Size = UDim2.new(1, 0, 0, lineHeight)
        numLbl.Position = UDim2.new(0, 0, 0, yOffset)
        numLbl.BackgroundTransparency = 1
        numLbl.TextColor3 = Color3.fromRGB(204,204,204)
        numLbl.Font = editBox.Font
        numLbl.TextSize = editBox.TextSize
        numLbl.TextXAlignment = Enum.TextXAlignment.Center
        numLbl.TextYAlignment = Enum.TextYAlignment.Top
        numLbl.Text = tostring(i)
        numLbl.Parent = linesFrame

        yOffset = yOffset + lineHeight
    end

    linesFrame.Size = UDim2.new(0, 40, 0, yOffset)
    scrollFrame.CanvasSize = UDim2.new(0, 0, 0, yOffset)
    editBox.Size = UDim2.new(1, -40, 0, yOffset)
end

-- Conexiones
editBox:GetPropertyChangedSignal("Text"):Connect(updateLinesHighlight)

-- Botones
copyButton.MouseButton1Click:Connect(function()
    if setclipboard then pcall(setclipboard, editBox.Text) end
end)
saveButton.MouseButton1Click:Connect(function()
    if writefile then pcall(writefile,"script.txt",editBox.Text) end
end)
dumpButton.MouseButton1Click:Connect(function()
    local funcs = {}
    for line in editBox.Text:gmatch("[^\r\n]+") do
        local fn = line:match("function%s+([%w_%.:]+)")
        if fn then table.insert(funcs,fn) end
    end
    if #funcs>0 then
        print("Funciones encontradas:")
        for _,f in ipairs(funcs) do print(f) end
    else
        print("No se encontraron funciones.")
    end
end)

-- Inicializar
updateLinesHighlight()

-- === Selección en editor ===
local selectionFolder = Instance.new("Folder", scrollFrame)
selectionFolder.Name = "SelectionFolder"
local selectionColor = Color3.fromRGB(11,90,175)
local lineHeight = editBox.TextSize + 4
local minTextX = 44

local selecting = false
local startPosAbs

local function clearSelection()
    for _,c in ipairs(selectionFolder:GetChildren()) do c:Destroy() end
end

local function createPiece(lineIndex, xStart, xEnd)
    if xEnd <= xStart then return end
    local frame = Instance.new("Frame")
    frame.Name = "SelPart"
    frame.AnchorPoint = Vector2.new(0,0)
    frame.BackgroundColor3 = selectionColor
    frame.BackgroundTransparency = 0.45
    frame.BorderSizePixel = 0
    frame.Size = UDim2.new(0, math.max(2, math.floor(xEnd - xStart)), 0, lineHeight)
    frame.Position = UDim2.new(0, math.floor(xStart), 0, (lineIndex-1) * lineHeight)
    frame.ZIndex = 15
    frame.Parent = selectionFolder
end

local function clampLine(n, maxLines)
    if n < 1 then return 1 end
    if n > maxLines then return maxLines end
    return n
end

local function toLocalInContent(absVec2)
    local csPos = scrollFrame.AbsolutePosition
    return Vector2.new(absVec2.X - csPos.X, absVec2.Y - csPos.Y + scrollFrame.CanvasPosition.Y)
end

local function updateSelectionVisual(startAbs, currentAbs)
    clearSelection()
    if not startAbs or not currentAbs then return end

    local s = toLocalInContent(startAbs)
    local c = toLocalInContent(currentAbs)

    local linesTbl = {}
    for line in editBox.Text:gmatch("([^\n]*)\n?") do
        table.insert(linesTbl, line)
    end
    local maxLines = #linesTbl

    local sLine = clampLine(math.floor(s.Y / lineHeight) + 1, maxLines)
    local cLine = clampLine(math.floor(c.Y / lineHeight) + 1, maxLines)
    local minLine = math.min(sLine, cLine)
    local maxLine = math.max(sLine, cLine)

    local contentWidth = math.max(0, scrollFrame.AbsoluteSize.X)
    local leftBound = minTextX
    local rightBound = contentWidth - 6

    for line = minLine, maxLine do
        if minLine == maxLine then
            local x1 = math.max(leftBound, math.min(s.X, c.X))
            local x2 = math.min(rightBound, math.max(s.X, c.X))
            createPiece(line, x1, x2)
        else
            if line == minLine then
                local x1 = math.max(leftBound, s.X)
                local x2 = rightBound
                createPiece(line, x1, x2)
            elseif line == maxLine then
                local x1 = leftBound
                local x2 = math.min(rightBound, c.X)
                createPiece(line, x1, x2)
            else
                createPiece(line, leftBound, rightBound)
            end
        end
    end
end

-- Eventos
editBox.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        selecting = true
        startPosAbs = input.Position
    end
end)

editBox.InputChanged:Connect(function(input)
    if selecting and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        updateSelectionVisual(startPosAbs, input.Position)
    end
end)

editBox.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        selecting = false
    end
end)

local container = Instance.new("Frame")
container.Name = "DraggableContainer"
container.Size = UDim2.new(0, 600, 0, 600)
container.Position = UDim2.new(0, 306, 0, 0)
container.BackgroundTransparency = 1
container.BorderSizePixel = 0
container.Active = true
container.Draggable = true
container.Parent = screenGui

-- Meter main dentro
main.Parent = container
main.Position = UDim2.new(0, 0, 0, 0)

-- Botón Execute
local executeButton = Instance.new("TextButton", content)
executeButton.Name = "Execute"
executeButton.Size = UDim2.new(0, 250, 0, 20)
executeButton.Position = UDim2.new(0, 1, 0, 360)
executeButton.BackgroundColor3 = Color3.fromRGB(42, 42, 42) -- gris oscuro
executeButton.Text = "Execute"
executeButton.TextColor3 = Color3.fromRGB(255,255,255)
executeButton.TextSize = 8
executeButton.Font = Enum.Font.Legacy

executeButton.MouseButton1Click:Connect(function()
    local code = editBox.Text
    local func, err = loadstring(code)
    if func then
        pcall(func)
    else
        warn("Error en el código: "..err)
    end
end)

-- Botón Clear
local clearButton = Instance.new("TextButton", content)
clearButton.Name = "Clear"
clearButton.Size = UDim2.new(0, 250, 0, 20)
clearButton.Position = UDim2.new(0, 250, 0, 360)
clearButton.BackgroundColor3 = Color3.fromRGB(42, 42, 42) -- gris oscuro
clearButton.Text = "Clear"
clearButton.TextColor3 = Color3.fromRGB(255,255,255)
clearButton.TextSize = 8
clearButton.Font = Enum.Font.Legacy

clearButton.MouseButton1Click:Connect(function()
    editBox.Text = ""
    updateLinesHighlight()
end)
