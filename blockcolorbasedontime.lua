local lucesAmbientales = game:GetService("Lighting")

local espacioDeTrabajo = game:GetService("Workspace")

local function actualizarColor()
	
	for _, bloque in pairs(espacioDeTrabajo:GetChildren()) do
		
		if bloque:IsA("Part") and bloque.Name == "Part" then
			
			if lucesAmbientales.ClockTime >= 6 and lucesAmbientales.ClockTime < 18 then
				
				bloque.Color = Color3.new(1, 0.5, 0)
			else
				
				bloque.Color = Color3.new(0.8, 0.2, 0)
			end
		end
	end
end

lucesAmbientales:GetPropertyChangedSignal("ClockTime"):Connect(actualizarColor)

actualizarColor()

