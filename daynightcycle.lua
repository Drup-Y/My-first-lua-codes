local lucesAmbientales = game:GetService("Lighting")

local velocidad = 60

while true do
	
	lucesAmbientales.ClockTime = lucesAmbientales.ClockTime + (1 / velocidad)
  
	task.wait(1)
end
