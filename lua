-- palofsc
-- Finalized Authentication UI script structure
-- Replace 'YOUR_LOADSTRING_URL' with your actual script link
-- Replace 'YOUR_GROUP_LINK' with your specific destination URL

local Fluent = nil
local success, err = pcall(function() 
    Fluent = loadstring(game:HttpGet("YOUR_LOADSTRING_URL"))() 
end) 

if not success or not Fluent then 
    warn("Aurora: Failed to load UI library. Retrying...") 
    task.wait(1) 
    Fluent = loadstring(game:HttpGet("YOUR_LOADSTRING_URL"))() 
end

local GroupLink = "YOUR_GROUP_LINK"

local Window = Fluent:CreateWindow({
    Title = "Aurora",
    SubTitle = "Premium Build",
    TabWidth = 160,
    Size = UDim2.fromOffset(480, 320),
    Acrylic = true,
    Theme = "Dark",
    MinimizeKey = Enum.KeyCode.LeftControl
})

local Tabs = {
    Auth = Window:AddTab({ Title = "Authentication", Icon = "shield-check" }),
    Instructions = Window:AddTab({ Title = "Instructions", Icon = "info" })
}

Tabs.Auth:AddParagraph({
    Title = "Access Locked",
    Content = "This Scripthub requires you to join our group to access the rest of the script"
})

Tabs.Auth:AddButton({
    Title = "Copy Access Link",
    Description = "Copies the group URL to your clipboard",
    Callback = function()
        if setclipboard then
            setclipboard(GroupLink)
            Fluent:Notify({ Title = "Aurora", Content = "Access Link copied!", Duration = 2 })
        else
            Fluent:Notify({ Title = "Aurora", Content = "Clipboard not supported", Duration = 2 })
        end
    end
})

Tabs.Instructions:AddParagraph({
    Title = "1. Open Browser",
    Content = "Open your preferred web browser on your device"
})

Tabs.Instructions:AddParagraph({
    Title = "2. Paste Link",
    Content = "Paste the link you copied from the Authentication tab into the URL bar"
})

Tabs.Instructions:AddParagraph({
    Title = "3. Final Step",
    Content = "Join the group and login to your account if needed to verify membership"
})
