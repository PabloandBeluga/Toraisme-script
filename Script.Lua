-- GUI
local S=Instance.new("ScreenGui",game.CoreGui)
S.IgnoreGuiInset=true
S.ResetOnSpawn=false

-- Full background
local BG=Instance.new("Frame",S)
BG.Size=UDim2.new(1,0,1,0)
BG.Position=UDim2.new(0,0,0,0)
BG.BackgroundColor3=Color3.new(0,0,0)
BG.BorderSizePixel=0
local BGGrad=Instance.new("UIGradient",BG)
BGGrad.Color=ColorSequence.new{
    ColorSequenceKeypoint.new(0,Color3.fromRGB(20,0,60)),
    ColorSequenceKeypoint.new(0.5,Color3.fromRGB(50,0,100)),
    ColorSequenceKeypoint.new(1,Color3.new())
}
BGGrad.Rotation=90

-- Top and bottom halves
local T=Instance.new("Frame",S)
T.Size=UDim2.new(1,0,0.5,0)
T.Position=UDim2.new(0,0,0,0)
T.BackgroundTransparency=1
local B=Instance.new("Frame",S)
B.Size=UDim2.new(1,0,0.5,0)
B.Position=UDim2.new(0,0,0.5,0)
B.BackgroundTransparency=1

-- Stars
local stars={}
for i=1,250 do
    local s=Instance.new("Frame")
    s.Size=UDim2.new(0,2,0,2)
    local y=math.random()<0.5 and math.random()*0.5 or 0.5+math.random()*0.5
    s.Position=UDim2.new(math.random(),0,y,0)
    s.BackgroundColor3=Color3.new(1,1,1)
    s.BorderSizePixel=0
    s.Parent=math.random()<0.5 and T or B
    table.insert(stars,{obj=s})
end
task.spawn(function()
    while true do
        for _,s in pairs(stars)do
            local dx,dy=math.random()*0.002-0.001,math.random()*0.002-0.001
            s.obj.Position=UDim2.new(s.obj.Position.X.Scale+dx,0,s.obj.Position.Y.Scale+dy,0)
            if s.obj.Position.X.Scale<0 or s.obj.Position.X.Scale>1 or s.obj.Position.Y.Scale<0 or s.obj.Position.Y.Scale>1 then
                local p=math.random()<0.5 and T or B
                s.obj.Position=UDim2.new(math.random(),0,math.random()*0.5,0)
                s.obj.Parent=p
            end
        end
        task.wait(0.02)
    end
end)

-- Title
local Title=Instance.new("TextLabel",T)
Title.Size=UDim2.new(1,0,0.15,0)
Title.Position=UDim2.new(0,0,0.2,0)
Title.BackgroundTransparency=1
Title.Text="TORAISME SCRIPT"
Title.TextScaled=true
Title.Font=Enum.Font.GothamSemibold
Title.TextColor3=Color3.fromRGB(100,0,180)
local SStroke=Instance.new("UIStroke",Title)
SStroke.Color=Color3.fromRGB(150,0,220)
SStroke.Thickness=2

-- Percent text
local Percent=Instance.new("TextLabel",T)
Percent.Size=UDim2.new(1,0,0.08,0)
Percent.Position=UDim2.new(0,0,0.55,0)
Percent.BackgroundTransparency=1
Percent.Text="0%"
Percent.TextScaled=true
Percent.Font=Enum.Font.GothamSemibold
Percent.TextColor3=Color3.fromRGB(100,0,180)

-- Loading bar
local BarBG=Instance.new("Frame",B)
BarBG.Size=UDim2.new(0.5,0,0.04,0)
BarBG.Position=UDim2.new(0.25,0,0.65,0)
BarBG.BackgroundColor3=Color3.fromRGB(40,0,80)
BarBG.BorderSizePixel=0
Instance.new("UICorner",BarBG).CornerRadius=UDim.new(0,12)
local Bar=Instance.new("Frame",BarBG)
Bar.Size=UDim2.new(0,0,1,0)
Bar.BackgroundColor3=Color3.fromRGB(120,0,200)
Bar.BorderSizePixel=0
Instance.new("UICorner",Bar).CornerRadius=UDim.new(0,12)
local g=Instance.new("UIGradient",Bar)
g.Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(120,0,200)),ColorSequenceKeypoint.new(1,Color3.fromRGB(200,0,255))}

-- Middle blue text
local TweenService=game:GetService("TweenService")
local Middle=Instance.new("TextLabel",S)
Middle.Size=UDim2.new(1,0,0.08,0)
Middle.Position=UDim2.new(0,0,0.45,0)
Middle.BackgroundTransparency=1
Middle.TextScaled=true
Middle.Font=Enum.Font.GothamSemibold
Middle.TextColor3=Color3.fromRGB(0,170,255)
Middle.Text=""

-- Loading animation
for i=1,100 do
    Percent.Text=i.."%"
    Bar.Size=UDim2.new(i/100,0,1,0)
    if i==50 then
        local ti=TweenInfo.new(1)
        -- split screen
        TweenService:Create(T,ti,{Position=UDim2.new(0,0,-0.5,0)}):Play()
        TweenService:Create(B,ti,{Position=UDim2.new(0,0,1,0)}):Play()
        task.wait(1)
        -- Blue text appears after split
        Middle.Text="Fixing please wait 3 seconds"
        task.wait(3)
        -- Remove text as screen comes back
        Middle.Text=""
        TweenService:Create(T,ti,{Position=UDim2.new(0,0,0,0)}):Play()
        TweenService:Create(B,ti,{Position=UDim2.new(0,0,0.5,0)}):Play()
    end
    task.wait(0.03)
end

-- Finish
S:Destroy()
loadstring(game:HttpGet("https://raw.githubusercontent.com/gumanba/Scripts/main/SwingObbyforBrainrots"))()
game.StarterGui:SetCore("SendNotification",{Title="Toraisme Script",Text="Get Better At The Game"})
