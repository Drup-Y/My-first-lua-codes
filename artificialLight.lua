local lucesAmbientales = game:GetService("Lighting")
local espacioDeTrabajo = game:GetService("Workspace")

local function actualizarEfectos()

	for _, objeto in pairs(espacioDeTrabajo:GetChildren()) do
		

		if objeto:IsA("Part") and objeto.Name == "Part" then
			if lucesAmbientales.ClockTime >= 6 and lucesAmbientales.ClockTime < 18 then

				objeto.Color = Color3.new(1, 0.5, 0)
			else

				objeto.Color = Color3.new(0.8, 0.2, 0)
			end
		end
	  
		local puntoDeLuz = objeto:FindFirstChild("PointLight")
		
		
		if objeto:IsA("Part") and puntoDeLuz then
			if lucesAmbientales.ClockTime >= 6 and lucesAmbientales.ClockTime < 18 then
				-- De día: apaga la luz (Brillo = 0)
				puntoDeLuz.Brightness = 0
			else
			  
				puntoDeLuz.Brightness = 2
			end
		end
	end
end


lucesAmbientales:GetPropertyChangedSignal("ClockTime"):Connect(actualizarEfectos)

actualizarEfectos()

