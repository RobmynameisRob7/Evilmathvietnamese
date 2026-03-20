--// QUICK MATH TROLL FINAL

local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- GUI
local screenGui = Instance.new("ScreenGui", playerGui)
screenGui.ResetOnSpawn = false

-- MAIN FRAME
local frame = Instance.new("Frame", screenGui)
frame.Size = UDim2.new(1,0,1,0)
frame.BackgroundColor3 = Color3.new(0,0,0)
frame.BackgroundTransparency = 0.3
frame.Visible = false

-- INTRO FRAME
local intro = Instance.new("Frame", screenGui)
intro.Size = UDim2.new(1,0,1,0)
intro.BackgroundColor3 = Color3.new(0,0,0)
intro.BackgroundTransparency = 0.2

local introText = Instance.new("TextLabel", intro)
introText.Size = UDim2.new(0.7,0,0.2,0)
introText.Position = UDim2.new(0.15,0,0.3,0)
introText.TextScaled = true
introText.BackgroundTransparency = 1
introText.TextColor3 = Color3.new(1,1,1)
introText.Text = "yay math is fun ain't it?"

local yesBtn = Instance.new("TextButton", intro)
yesBtn.Size = UDim2.new(0.2,0,0.1,0)
yesBtn.Position = UDim2.new(0.3,0,0.55,0)
yesBtn.Text = "YES 😃"
yesBtn.TextScaled = true

local noBtn = Instance.new("TextButton", intro)
noBtn.Size = UDim2.new(0.2,0,0.1,0)
noBtn.Position = UDim2.new(0.55,0,0.55,0)
noBtn.Text = "NO 😡"
noBtn.TextScaled = true

-- QUESTION UI
local questionLabel = Instance.new("TextLabel", frame)
questionLabel.Size = UDim2.new(0.7,0,0.2,0)
questionLabel.Position = UDim2.new(0.15,0,0.2,0)
questionLabel.TextScaled = true
questionLabel.BackgroundTransparency = 1
questionLabel.TextColor3 = Color3.new(1,1,1)

local buttons = {}
for i = 1,3 do
    local btn = Instance.new("TextButton", frame)
    btn.Size = UDim2.new(0.3,0,0.1,0)
    btn.Position = UDim2.new(0.35,0,0.45 + (i-1)*0.12,0)
    btn.TextScaled = true
    btn.BackgroundColor3 = Color3.fromRGB(50,50,50)
    btn.TextColor3 = Color3.new(1,1,1)
    buttons[i] = btn
end

local timerLabel = Instance.new("TextLabel", frame)
timerLabel.Size = UDim2.new(0.2,0,0.1,0)
timerLabel.Position = UDim2.new(0.4,0,0.1,0)
timerLabel.TextScaled = true
timerLabel.BackgroundTransparency = 1
timerLabel.TextColor3 = Color3.new(1,0,0)

-- Freeze
local function freeze(state)
    local char = player.Character
    if char and char:FindFirstChild("Humanoid") then
        local hum = char.Humanoid
        if state then
            hum.WalkSpeed = 0
            hum.JumpPower = 0
        else
            hum.WalkSpeed = 16
            hum.JumpPower = 50
        end
    end
end

-- Shuffle
local function shuffle(tbl)
    for i = #tbl, 2, -1 do
        local j = math.random(i)
        tbl[i], tbl[j] = tbl[j], tbl[i]
    end
end

-- Generate câu hỏi
local function generateQuestion()
    local type = math.random(1,5)

    if type == 1 then
        local a = math.random(1,10)
        local b = math.random(1,10)
        local ops = {"+","-","*"}
        local op = ops[math.random(#ops)]

        local correct
        if op == "+" then correct = a + b
        elseif op == "-" then correct = a - b
        elseif op == "*" then correct = a * b end

        local answers = {correct, correct+math.random(1,5), correct-math.random(1,5)}
        shuffle(answers)
        return a.." "..op.." "..b.." = ?", correct, answers
    end

    if type == 2 then
        local a = math.random(1,10)
        local b = math.random(1,10)
        local real = a + b
        local fake = real + math.random(-3,3)
        local isCorrect = (real == fake)
        return a.." + "..b.." = "..fake.." ?", isCorrect, {"Đúng","Sai","???"}
    end

    if type == 3 then
        local a = math.random(1,20)
        local b = math.random(1,20)
        local correct = (a < b) and "<" or ">"
        return a.." ? "..b, correct, {"<",">","="}
    end

    if type == 4 then
        local a = math.random(2,5)
        local correct = a^2
        local answers = {correct, correct+math.random(1,5), correct-math.random(1,5)}
        shuffle(answers)
        return a.."² = ?", correct, answers
    end

    if type == 5 then
        local a = math.random(2,20)
        if math.random(1,2) == 1 then
            return "Số trước của "..a.." là?", a-1, {a-1,a,a+1}
        else
            return "Số sau của "..a.." là?", a+1, {a-1,a,a+1}
        end
    end
end

-- Quiz
local function runQuiz(timeLimit)
    frame.Visible = true
    freeze(true)

    local q, correct, answers = generateQuestion()
    questionLabel.Text = q

    local answered = false

    for i = 1,3 do
        buttons[i].Text = tostring(answers[i])

        buttons[i].MouseButton1Click:Connect(function()
            if answered then return end
            answered = true

            if tostring(answers[i]) == tostring(correct) then
                frame.Visible = false
                freeze(false)
            else
                player:Kick("Ngu toán 💀")
            end
        end)
    end

    for t = timeLimit,0,-1 do
        timerLabel.Text = "Time: "..t
        task.wait(1)
        if answered then return end
    end

    if not answered then
        player:Kick("Hết giờ 💀")
    end
end

-- INTRO LOGIC
yesBtn.MouseButton1Click:Connect(function()
    intro.Visible = false
    runQuiz(20) -- hỏi ngay lập tức
end)

noBtn.MouseButton1Click:Connect(function()
    player:Kick("you dumb? Over thousand year of evole of math you did no love it 😡")
end)

-- RANDOM LOOP
task.spawn(function()
    while true do
        local waitTime = math.random(5,120)
        task.wait(waitTime)
        runQuiz(20)
    end
end)
