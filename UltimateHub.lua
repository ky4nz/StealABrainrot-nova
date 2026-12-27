
local p = game:GetService("Players").LocalPlayer

print("===== NOVA SAB INSPECTOR =====")

for _, gui in ipairs(p.PlayerGui:GetChildren()) do
    print("GUI:", gui.Name, gui.ClassName)

    if gui:IsA("ScreenGui") then
        for _, obj in ipairs(gui:GetDescendants()) do
            if obj:IsA("TextButton") or obj:IsA("TextBox") then
                print("UI:", obj:GetFullName(),
                    "TEXT:", obj.Text)
            end
        end
    end
end

print("===== WORLD PROMPTS =====")

for _, obj in ipairs(workspace:GetDescendants()) do
    if obj:IsA("ProximityPrompt") then
        print("PROMPT:", obj:GetFullName(),
            "ACTION:", obj.ActionText,
            "OBJECT:", obj.ObjectText)
    end
end

print("===== WORLD BRAINROT CANDIDATES =====")

for _, obj in ipairs(workspace:GetChildren()) do
    if obj:IsA("Model") then
        print("MODEL:", obj.Name)
    end
end

print("===== INSPECTION DONE =====")
