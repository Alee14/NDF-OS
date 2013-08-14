--Control
tbColor=8
tbtColor=1
slic = 0
cps=0
cpd=0
cola = kernal.getLine(".var/gui", 2)
colb = kernal.getLine(".var/gui", 3)
dBack = "documents/pictures/ComputerCraft.nfp"
dCol=1
aBack = kernal.getLine("programs/.system/control.nse", 9)
dCola = kernal.getLine("programs/.system/control.nse", 10)




kernal.replaceLine("programs/.system/paintsplash.spl", 2, cola)
kernal.replaceLine("programs/.system/paintsplash.spl", 3, colb)

function drawDesktop()

term.setBackgroundColour(colors.white)
term.clear()
if fs.exists(dBack) then
image = paintutils.loadImage(dBack)
paintutils.drawImage(image,1 ,1)
else
image = paintutils.loadImage("documents/pictures/.background")
paintutils.drawImage(image,1 ,1)
end	
	if kernal.getLine(".var/settings", 4)=="Show Icons: True" then
			kernal.iconFireWolf(3, 3)
			kernal.iconNPaintPro(3, 11)
			kernal.iconLuaBasic(41, 3)
			else
	end

end

function titleTime()
	if kernal.getLine(".var/settings", 6)=="OSTime: Visible" then
term.setBackgroundColor(tbColor)
term.setTextColor(tbtColor)

term.setCursorPos(43,1)
print(textutils.formatTime(os.time()).." ")
end
end

function programTitle()
term.setBackgroundColor(tbColor)
term.setTextColor(tbtColor)
term.setCursorPos(1,1)
term.clearLine()
term.setCursorPos(2,1)
print("[Begin]")
term.setCursorPos(10,1)
print("[Close]")
	titleTime()
end

function drawGCS()
kernal.drawCP()
programTitle()
end

function drawCPBack()
kernal.drawCPBackground()
programTitle()
kernal.drawCPallet(30, 14)
end

function drawCPDTop()
kernal.drawCPDesktop()
programTitle()
end

function drawCPSta()
kernal.drawCPStartup()
programTitle()
end

function drawCPUser()
kernal.drawCPUA()
programTitle()
end


drawGCS()
local oTimer = os.startTimer(1) 
while true do
local event, button, X, Y = os.pullEvent()
if event=="timer" then
os.startTimer(1)
titleTime()
elseif event=="mouse_click" then

if slic==0 then
			if X >=1 and X <=9 and Y == 1 and button==1 then
				slic = 1 
				kernal.drawStartMenu(1, 2)
					elseif X >=9 and X <=16 and Y==1 and button==1 then
					kernal.replaceLine("programs/.system/paintsplash.spl", 2, cola)
					kernal.replaceLine("programs/.system/paintsplash.spl", 3, colb)
					kernal.replaceLine(".var/gui", 16, aBack)
					kernal.replaceLine("programs/.system/paintsplash.spl", 4, aBack)

					kernal.replaceLine(".var/gui", 17, dCola)
					kernal.replaceLine("programs/.system/paintsplash.spl", 5, dCola)
					return
					shell.run(".var/gui")
						elseif X >=2 and X <=18 and Y==7 and button==1 then
							slic = 2
							drawCPSta()
								elseif X >=2 and X <=18 and Y==8 and button==1 then
								slic = 3
								drawCPDTop()
								term.setCursorPos(42 ,11)
								term.setBackgroundColor(tbColor)
								print("   ")

								term.setCursorPos(42 ,13)
								term.setBackgroundColor(tbtColor)
								print("   ")
									elseif X >=2 and X <=18 and Y==9 and button==1 then
									slic = 4
									drawCPUser()
										elseif X >=2 and X <=18 and Y==10 and button==1 then
										slic = 5
										drawCPBack()
										kernal.drawCPallet(30, 14)
											elseif slc==5 and X == 47 and Y ==8 and button==1 then
								term.setCursorPos(25,8)
								term.setBackgroundColor(128)
								term.setTextColor(1)
								print("   Grass Block     ")
								term.setCursorPos(25,9)
								print("  ComputerCraft    ")
								term.setCursorPos(25,10)
								print("     Custom        ")
								cpd=5
	




			end


else

if slic==1 then
	if X >=3 and X <=15 and Y == 3 and button==1 then slic=0
	kernal.drawAbout()
	elseif X >=3 and X <=15 and Y == 4 and button==1 then slic=0
	--Control Panel // Current Location
	drawGCS()
	elseif X >=3 and X <=15 and Y == 5 and button==1 then slic=0
	shell.run(".var/filemanager")
	return
	elseif X >=3 and X <=15 and Y == 6 and button==1 then slic=0
	kernal.osReboot()
	elseif X >=3 and X <=15 and Y == 7 and button==1 then slic=0
	kernal.osShutdown()
	elseif X >=3 and X <=15 and Y == 8 and button==1 then slc=0
	term.setBackgroundColor(colors.black)
	term.clear()
	term.setCursorPos(1,1)
	return shell
	elseif X >=0 and X <=60 and Y >= 0 and Y <= 20 and button==1 then slic=0
	drawGCS()
	end
end

if slic==2 then
if X >=1 and X <=9 and Y == 1 and button==1 then
				slic = 1 
				kernal.drawStartMenu(1, 2)
					elseif X >=9 and X <=16 and Y==1 and button==1 then
					kernal.replaceLine(".var/gui", 16, aBack)
					kernal.replaceLine("programs/.system/paintsplash.spl", 4, aBack)

					kernal.replaceLine(".var/gui", 17, dCola)
					kernal.replaceLine("programs/.system/paintsplash.spl", 5, dCola)
					return
					shell.run(".var/gui")

elseif X >=2 and X <=18 and Y==7 and button==1 then
		slic = 2
		drawCPSta()
			elseif X >=2 and X <=18 and Y==8 and button==1 then
				slic = 3
				drawCPDTop()
				term.setCursorPos(42 ,11)
				term.setBackgroundColor(tbColor)
				print("   ")

				term.setCursorPos(42 ,13)
				term.setBackgroundColor(tbtColor)
				print("   ")
					elseif X >=2 and X <=18 and Y==9 and button==1 then
						slic = 4
						drawCPUser()
						elseif X >=2 and X <=18 and Y==10 and button==1 then
							slic = 5
							drawCPBack()
							elseif X == 47 and Y ==7 and button==1 then
								drawCPSta()
								term.setBackgroundColor(128)
								term.setTextColor(256)
								term.setCursorPos(39 ,7)
								print(" True  ")
								term.setCursorPos(39 ,8)
								print(" False ")
								cps=1
									elseif X == 47 and Y ==9 and button==1 then
										drawCPSta()
										term.setBackgroundColor(128)
										term.setTextColor(256)
										term.setCursorPos(39 ,9)
										print(" True  ")
										term.setCursorPos(39 ,10)
										print(" False ")
										cps=2
											

	end
end

if slic==3 then
term.setCursorPos(42 ,11)
term.setBackgroundColor(tbColor)
print("   ")

term.setCursorPos(42 ,13)
term.setBackgroundColor(tbtColor)
print("   ")
if X >=1 and X <=9 and Y == 1 and button==1 then
				slic = 1 
				kernal.drawStartMenu(1, 2)
					elseif X >=9 and X <=16 and Y==1 and button==1 then
					kernal.replaceLine(".var/gui", 16, aBack)
					kernal.replaceLine("programs/.system/paintsplash.spl", 4, aBack)

					kernal.replaceLine(".var/gui", 17, dCola)
					kernal.replaceLine("programs/.system/paintsplash.spl", 5, dCola)
					return
					shell.run(".var/gui")

elseif X >=2 and X <=18 and Y==7 and button==1 then
		slic = 2
		drawCPSta()
			elseif X >=2 and X <=18 and Y==8 and button==1 then
				slic = 3
				drawCPDTop()
				term.setCursorPos(42 ,11)
				term.setBackgroundColor(tbColor)
				print("   ")

				term.setCursorPos(42 ,13)
				term.setBackgroundColor(tbtColor)
				print("   ")
					elseif X >=2 and X <=18 and Y==9 and button==1 then
						slic = 4
						drawCPUser()
						elseif X >=2 and X <=18 and Y==10 and button==1 then
							slic = 5
							drawCPBack()
							elseif X == 47 and Y ==7 and button==1 then
								drawCPDTop()
								term.setBackgroundColor(128)
								term.setTextColor(256)
								term.setCursorPos(39 ,7)
								print(" True  ")
								term.setCursorPos(39 ,8)
								print(" False ")
								cpd=1
									elseif X == 47 and Y ==9 and button==1 then
										drawCPDTop()
										term.setBackgroundColor(128)
										term.setTextColor(256)
										term.setCursorPos(39 ,9)
										print(" True  ")
										term.setCursorPos(39 ,10)
										print(" False ")
										cpd=2
											elseif X == 47 and Y == 11 and button==1 then
											kernal.drawCPallet(39,12)
											cpd=3
												elseif X == 47 and Y == 13 and button==1 then
												kernal.drawCPallet(39, 12)
												cpd=4
											
											


	end
end

if slic==4 then
if X >=1 and X <=9 and Y == 1 and button==1 then
				slic = 1 
				kernal.drawStartMenu(1, 2)
					elseif X >=9 and X <=16 and Y==1 and button==1 then
					kernal.replaceLine(".var/gui", 16, aBack)
					kernal.replaceLine("programs/.system/paintsplash.spl", 4, aBack)

					kernal.replaceLine(".var/gui", 17, dCola)
					kernal.replaceLine("programs/.system/paintsplash.spl", 5, dCola)
					return
					shell.run(".var/gui")

elseif X >=2 and X <=18 and Y==7 and button==1 then
		slic = 2
		drawCPSta()
			elseif X >=2 and X <=18 and Y==8 and button==1 then
				slic = 3
				drawCPDTop()
				term.setCursorPos(42 ,11)
				term.setBackgroundColor(tbColor)
				print("   ")

				term.setCursorPos(42 ,13)
				term.setBackgroundColor(tbtColor)
				print("   ")
					elseif X >=2 and X <=18 and Y==9 and button==1 then
						slic = 4
						drawCPUser()
						elseif X >=2 and X <=18 and Y==10 and button==1 then
							slic = 5
							drawCPBack()
							elseif X >=39 and X <= 50 and Y ==7 and button==1 then
								term.setBackgroundColor(colors.white)
								term.setTextColor(256)
								term.setCursorPos(39 ,7)
								print("          ")
								term.setCursorPos(39 ,7)
								write("")
								input = read()
									kernal.replaceLine(".var/uaconf", 10, input)
										elseif X >=39 and X <= 50 and Y ==8 and button==1 then
											term.setBackgroundColor(colors.white)
											term.setTextColor(256)
											term.setCursorPos(39 ,8)
											print("          ")
											term.setCursorPos(39 ,8)
											write("")
											input = read()
											kernal.replaceLine(".var/uaconf", 12, input)
												elseif X >=39 and X <= 50 and Y ==10 and button==1 then
													term.setBackgroundColor(colors.white)
													term.setTextColor(256)
													term.setCursorPos(39 ,10)
													print("          ")
													term.setCursorPos(39 ,10)
													write("")
													input = read()
													kernal.replaceLine(".var/uaconf", 15, input)
														elseif X >=39 and X <= 50 and Y ==11 and button==1 then
															term.setBackgroundColor(colors.white)
															term.setTextColor(256)
															term.setCursorPos(39 ,11)
															print("          ")
															term.setCursorPos(39 ,11)
															write("")
															input = read()
															kernal.replaceLine(".var/uaconf", 17, input)
																elseif X >=39 and X <= 50 and Y ==13 and button==1 then
																	term.setBackgroundColor(colors.white)
																	term.setTextColor(256)
																	term.setCursorPos(39 ,13)
																	print("          ")
																	term.setCursorPos(39 ,13)
																	write("")
																	input = read()
																	kernal.replaceLine(".var/uaconf", 20, input)
																		elseif X >=39 and X <= 50 and Y ==14 and button==1 then
																			term.setBackgroundColor(colors.white)
																			term.setTextColor(256)
																			term.setCursorPos(39 ,14)
																			print("          ")
																			term.setCursorPos(39 ,14)
																			write("")
																			input = read()
																			kernal.replaceLine(".var/uaconf", 22, input)
																				elseif X >=39 and X <= 50 and Y ==16 and button==1 then
																					term.setBackgroundColor(colors.white)
																					term.setTextColor(256)
																					term.setCursorPos(39 ,16)
																					print("          ")
																					term.setCursorPos(39 ,16)
																					write("")
																					input = read()
																					kernal.replaceLine(".var/uaconf", 25, input)
																						elseif X >=39 and X <= 50 and Y ==17 and button==1 then
																							term.setBackgroundColor(colors.white)
																							term.setTextColor(256)
																							term.setCursorPos(39 ,17)
																							print("          ")
																							term.setCursorPos(39 ,17)
																							write("")
																							input = read()
																							kernal.replaceLine(".var/uaconf", 27, input)


	end
end

if slic==5 then
drawCPBack()


if X >=1 and X <=9 and Y == 1 and button==1 then
				slic = 1 
				kernal.drawStartMenu(1, 2)
					elseif X >=9 and X <=16 and Y==1 and button==1 then
					kernal.replaceLine(".var/gui", 16, aBack)
					kernal.replaceLine("programs/.system/paintsplash.spl", 4, aBack)

					kernal.replaceLine(".var/gui", 17, dCola)
					kernal.replaceLine("programs/.system/paintsplash.spl", 5, dCola)
					return
					shell.run(".var/gui")

elseif X >=2 and X <=18 and Y==7 and button==1 then
		slic = 2
		drawCPSta()
			elseif X >=2 and X <=18 and Y==8 and button==1 then
				slic = 3
				drawCPDTop()
				term.setCursorPos(42 ,11)
				term.setBackgroundColor(tbColor)
				print("   ")

				term.setCursorPos(42 ,13)
				term.setBackgroundColor(tbtColor)
				print("   ")
					elseif X >=2 and X <=18 and Y==9 and button==1 then
						slic = 4
						drawCPUser()
						elseif X >=2 and X <=18 and Y==10 and button==1 then
							slic = 5
							drawCPBack()
							
								elseif X == 45 and Y ==8 and button==1 then
								term.setCursorPos(25,8)
								term.setBackgroundColor(128)
								term.setTextColor(1)
								print("   Grass Block     ")
								term.setCursorPos(25,9)
								print("  ComputerCraft    ")
								term.setCursorPos(25,10)
								print("     Custom        ")
								cpd=5

elseif X==30 and Y==14 and button==1 or X==31 and Y==14 and button==1 then
	kernal.replaceLine("programs/.system/control.nse", 10, "dCol=1")
	--kernal.replaceLine(".var/gui", 10, "dCol=1")
	shell.run("programs/.system/control.nse")
	return
	elseif X==32 and Y==14 and button==1 or X==33 and Y==14 and button==1 then
		kernal.replaceLine("programs/.system/control.nse", 10, "dCol=2")
		--kernal.replaceLine(".var/gui", 10, "dCol=2")
		shell.run("programs/.system/control.nse")
		return
			elseif X==34 and Y==14 and button==1 or X==35 and Y==14 and button==1 then
				kernal.replaceLine("programs/.system/control.nse", 10, "dCol=4")
				--kernal.replaceLine(".var/gui", 10, "dCol=4")
				shell.run("programs/.system/control.nse")
				return
					elseif X==36 and Y==14 and button==1 or X==37 and Y==14 and button==1 then
						kernal.replaceLine("programs/.system/control.nse", 10, "dCol=8")
						--kernal.replaceLine(".var/gui", 10, "dCol=8")
						shell.run("programs/.system/control.nse")
						return
							elseif X==30 and Y==15 and button==1 or X==31 and Y==15 and button==1 then
								kernal.replaceLine("programs/.system/control.nse", 10, "dCol=16")
								--kernal.replaceLine(".var/gui", 10, "dCol=16")
								shell.run("programs/.system/control.nse")
								return
									elseif X==32 and Y==15 and button==1 or X==33 and Y==15 and button==1 then
										kernal.replaceLine("programs/.system/control.nse", 10, "dCol=32")
										--kernal.replaceLine(".var/gui", 10, "dCol=32")
										shell.run("programs/.system/control.nse")
										return
											elseif X==34 and Y==15 and button==1 or X==35 and Y==15 and button==1 then
												kernal.replaceLine("programs/.system/control.nse", 10, "dCol=64")
												--kernal.replaceLine(".var/gui", 10, "dCol=64")
												shell.run("programs/.system/control.nse")
												return
													elseif X==36 and Y==15 and button==1 or X==37 and Y==15 and button==1 then
														kernal.replaceLine("programs/.system/control.nse", 10, "dCol=128")
														--kernal.replaceLine(".var/gui", 10, "dCol=128")
														shell.run("programs/.system/control.nse")
														return
															elseif X==30 and Y==16 and button==1 or X==31 and Y==16 and button==1 then
																kernal.replaceLine("programs/.system/control.nse", 10, "dCol=256")
																--kernal.replaceLine(".var/gui", 10, "dCol=256")
																shell.run("programs/.system/control.nse")
																return
																	elseif X==32 and Y==16 and button==1 or X==33 and Y==16 and button==1 then
																		kernal.replaceLine("programs/.system/control.nse", 10, "dCol=512")
																		--kernal.replaceLine(".var/gui", 10, "dCol=512")
																		shell.run("programs/.system/control.nse")
																		return
																			elseif X==34 and Y==16 and button==1 or X==35 and Y==16 and button==1 then
																				kernal.replaceLine("programs/.system/control.nse", 10, "dCol=1024")
																				--kernal.replaceLine(".var/gui", 10, "dCol=1024")
																				shell.run("programs/.system/control.nse")
																				return
																					elseif X==36 and Y==16 and button==1 or X==37 and Y==16 and button==1 then
																						kernal.replaceLine("programs/.system/control.nse", 10, "dCol=2048")
																						--kernal.replaceLine(".var/gui", 10, "dCol=2048")
																						shell.run("programs/.system/control.nse")
																						return
																							elseif X==30 and Y==17 and button==1 or X==31 and Y==17 and button==1 then
																								kernal.replaceLine("programs/.system/control.nse", 10, "dCol=4096")
																								--kernal.replaceLine(".var/gui", 10, "dCol=4096")
																								shell.run("programs/.system/control.nse")
																								return
																									elseif X==32 and Y==17 and button==1 or X==33 and Y==17 and button==1 then
																										kernal.replaceLine("programs/.system/control.nse", 10, "dCol=8192")
																										--kernal.replaceLine(".var/gui", 10, "dCol=8192")
																										shell.run("programs/.system/control.nse")
																										return
																											elseif X==34 and Y==17 and button==1 or X==35 and Y==17 and button==1 then
																												kernal.replaceLine("programs/.system/control.nse", 10, "dCol=16384")
																												--kernal.replaceLine(".var/gui", 10, "dCol=16384")
																												shell.run("programs/.system/control.nse")
																												return
																													elseif X==36 and Y==17 and button==1 or X==37 and Y==17 and button==1 then
																														kernal.replaceLine("programs/.system/control.nse", 10, "dCol=32768")
																														--kernal.replaceLine(".var/gui", 10, "dCol=32768")
																														shell.run("programs/.system/control.nse")
																														return



	--end
	end
end
if cps==1 then
	if X >=39 and X <= 45 and Y ==7 and button==1 then
		kernal.replaceLine(".var/settings", 3, "Auto Log-in: True")
		drawCPSta()
		cps=0
			elseif X >=39 and X <= 45 and Y ==8 and button==1 then
				kernal.replaceLine(".var/settings", 3, "Auto Log-in: False")
				drawCPSta()
				cps=0
	end
end

if cps==2 then
	if X >=39 and X <= 45 and Y ==9 and button==1 then
		kernal.replaceLine(".var/settings", 7, "Startup Logo: Hidden")
		drawCPSta()
		cps=0
			elseif X >=39 and X <= 45 and Y ==10 and button==1 then
				kernal.replaceLine(".var/settings", 7, "Startup Logo: Visible")
				drawCPSta()
				cps=0
	end

end

if cpd==1 then
	if X >=39 and X <= 45 and Y ==7 and button==1 then
		kernal.replaceLine(".var/settings", 4, "Show Icons: True")
		drawCPDTop()
		cpd=0
			elseif X >=39 and X <= 45 and Y ==8 and button==1 then
				kernal.replaceLine(".var/settings", 4, "Show Icons: False")
				drawCPDTop()
				cpd=0
	end
end

if cpd==2 then
	if X >=39 and X <= 45 and Y ==9 and button==1 then
		kernal.replaceLine(".var/settings", 6, "OSTime: Visible")
		drawCPDTop()
		cpd=0
			elseif X >=39 and X <= 45 and Y ==10 and button==1 then
				kernal.replaceLine(".var/settings", 6, "OSTime: Hidden")
				drawCPDTop()
				cpd=0
	end

end

if cpd==3 then
	if X==39 and Y==12 and button==1 or X==40 and Y==12 and button==1 then
	kernal.replaceLine("programs/.system/control.nse", 2, "tbColor=1")
	kernal.replaceLine(".var/gui", 2, "tbColor=1")
	shell.run("programs/.system/control.nse")
	return
	elseif X==41 and Y==12 and button==1 or X==42 and Y==12 and button==1 then
		kernal.replaceLine("programs/.system/control.nse", 2, "tbColor=2")
		kernal.replaceLine(".var/gui", 2, "tbColor=2")
		shell.run("programs/.system/control.nse")
		return
			elseif X==43 and Y==12 and button==1 or X==44 and Y==12 and button==1 then
				kernal.replaceLine("programs/.system/control.nse", 2, "tbColor=4")
				kernal.replaceLine(".var/gui", 2, "tbColor=4")
				shell.run("programs/.system/control.nse")
				return
					elseif X==45 and Y==12 and button==1 or X==46 and Y==12 and button==1 then
						kernal.replaceLine("programs/.system/control.nse", 2, "tbColor=8")
						kernal.replaceLine(".var/gui", 2, "tbColor=8")
						shell.run("programs/.system/control.nse")
						return
							elseif X==39 and Y==13 and button==1 or X==40 and Y==13 and button==1 then
								kernal.replaceLine("programs/.system/control.nse", 2, "tbColor=16")
								kernal.replaceLine(".var/gui", 2, "tbColor=16")
								shell.run("programs/.system/control.nse")
								return
									elseif X==41 and Y==13 and button==1 or X==42 and Y==13 and button==1 then
										kernal.replaceLine("programs/.system/control.nse", 2, "tbColor=32")
										kernal.replaceLine(".var/gui", 2, "tbColor=32")
										shell.run("programs/.system/control.nse")
										return
											elseif X==43 and Y==13 and button==1 or X==44 and Y==13 and button==1 then
												kernal.replaceLine("programs/.system/control.nse", 2, "tbColor=64")
												kernal.replaceLine(".var/gui", 2, "tbColor=64")
												shell.run("programs/.system/control.nse")
												return
													elseif X==45 and Y==13 and button==1 or X==46 and Y==13 and button==1 then
														kernal.replaceLine("programs/.system/control.nse", 2, "tbColor=128")
														kernal.replaceLine(".var/gui", 2, "tbColor=128")
														shell.run("programs/.system/control.nse")
														return
															elseif X==39 and Y==14 and button==1 or X==40 and Y==14 and button==1 then
																kernal.replaceLine("programs/.system/control.nse", 2, "tbColor=256")
																kernal.replaceLine(".var/gui", 2, "tbColor=256")
																shell.run("programs/.system/control.nse")
																return
																	elseif X==41 and Y==14 and button==1 or X==42 and Y==14 and button==1 then
																		kernal.replaceLine("programs/.system/control.nse", 2, "tbColor=512")
																		kernal.replaceLine(".var/gui", 2, "tbColor=512")
																		shell.run("programs/.system/control.nse")
																		return
																			elseif X==43 and Y==14 and button==1 or X==44 and Y==14 and button==1 then
																				kernal.replaceLine("programs/.system/control.nse", 2, "tbColor=1024")
																				kernal.replaceLine(".var/gui", 2, "tbColor=1024")
																				shell.run("programs/.system/control.nse")
																				return
																					elseif X==45 and Y==14 and button==1 or X==46 and Y==14 and button==1 then
																						kernal.replaceLine("programs/.system/control.nse", 2, "tbColor=2048")
																						kernal.replaceLine(".var/gui", 2, "tbColor=2048")
																						shell.run("programs/.system/control.nse")
																						return
																							elseif X==39 and Y==15 and button==1 or X==40 and Y==15 and button==1 then
																								kernal.replaceLine("programs/.system/control.nse", 2, "tbColor=4096")
																								kernal.replaceLine(".var/gui", 2, "tbColor=4096")
																								shell.run("programs/.system/control.nse")
																								return
																									elseif X==41 and Y==15 and button==1 or X==42 and Y==15 and button==1 then
																										kernal.replaceLine("programs/.system/control.nse", 2, "tbColor=8192")
																										kernal.replaceLine(".var/gui", 2, "tbColor=8192")
																										shell.run("programs/.system/control.nse")
																										return
																											elseif X==43 and Y==15 and button==1 or X==44 and Y==15 and button==1 then
																												kernal.replaceLine("programs/.system/control.nse", 2, "tbColor=16384")
																												kernal.replaceLine(".var/gui", 2, "tbColor=16384")
																												shell.run("programs/.system/control.nse")
																												return
																													elseif X==45 and Y==15 and button==1 or X==46 and Y==15 and button==1 then
																														kernal.replaceLine("programs/.system/control.nse", 2, "tbColor=32768")
																														kernal.replaceLine(".var/gui", 2, "tbColor=32768")
																														shell.run("programs/.system/control.nse")
																														return



	end
end

if cpd==4 then
	if X==39 and Y==12 and button==1 or X==40 and Y==12 and button==1 then
	kernal.replaceLine("programs/.system/control.nse", 3, "tbtColor=1")
	kernal.replaceLine(".var/gui", 3, "tbtColor=1")
	shell.run("programs/.system/control.nse")
	return
	elseif X==41 and Y==12 and button==1 or X==42 and Y==12 and button==1 then
		kernal.replaceLine("programs/.system/control.nse", 3, "tbtColor=2")
		kernal.replaceLine(".var/gui", 3, "tbtColor=2")
		shell.run("programs/.system/control.nse")
		return
			elseif X==43 and Y==12 and button==1 or X==44 and Y==12 and button==1 then
				kernal.replaceLine("programs/.system/control.nse", 3, "tbtColor=4")
				kernal.replaceLine(".var/gui", 3, "tbtColor=4")
				shell.run("programs/.system/control.nse")
				return
					elseif X==45 and Y==12 and button==1 or X==46 and Y==12 and button==1 then
						kernal.replaceLine("programs/.system/control.nse", 3, "tbtColor=8")
						kernal.replaceLine(".var/gui", 3, "tbtColor=8")
						shell.run("programs/.system/control.nse")
						return
							elseif X==39 and Y==13 and button==1 or X==40 and Y==13 and button==1 then
								kernal.replaceLine("programs/.system/control.nse", 3, "tbtColor=16")
								kernal.replaceLine(".var/gui", 3, "tbtColor=16")
								shell.run("programs/.system/control.nse")
								return
									elseif X==41 and Y==13 and button==1 or X==42 and Y==13 and button==1 then
										kernal.replaceLine("programs/.system/control.nse", 3, "tbtColor=32")
										kernal.replaceLine(".var/gui", 3, "tbtColor=32")
										shell.run("programs/.system/control.nse")
										return
											elseif X==43 and Y==13 and button==1 or X==44 and Y==13 and button==1 then
												kernal.replaceLine("programs/.system/control.nse", 3, "tbtColor=64")
												kernal.replaceLine(".var/gui", 3, "tbtColor=64")
												shell.run("programs/.system/control.nse")
												return
													elseif X==45 and Y==13 and button==1 or X==46 and Y==13 and button==1 then
														kernal.replaceLine("programs/.system/control.nse", 3, "tbtColor=128")
														kernal.replaceLine(".var/gui", 3, "tbtColor=128")
														shell.run("programs/.system/control.nse")
														return
															elseif X==39 and Y==14 and button==1 or X==40 and Y==14 and button==1 then
																kernal.replaceLine("programs/.system/control.nse", 3, "tbtColor=256")
																kernal.replaceLine(".var/gui", 3, "tbtColor=256")
																shell.run("programs/.system/control.nse")
																return
																	elseif X==41 and Y==14 and button==1 or X==42 and Y==14 and button==1 then
																		kernal.replaceLine("programs/.system/control.nse", 3, "tbtColor=512")
																		kernal.replaceLine(".var/gui", 3, "tbtColor=512")
																		shell.run("programs/.system/control.nse")
																		return
																			elseif X==43 and Y==14 and button==1 or X==44 and Y==14 and button==1 then
																				kernal.replaceLine("programs/.system/control.nse", 3, "tbtColor=1024")
																				kernal.replaceLine(".var/gui", 3, "tbtColor=1024")
																				shell.run("programs/.system/control.nse")
																				return
																					elseif X==45 and Y==14 and button==1 or X==46 and Y==14 and button==1 then
																						kernal.replaceLine("programs/.system/control.nse", 3, "tbtColor=2048")
																						kernal.replaceLine(".var/gui", 3, "tbtColor=2048")
																						shell.run("programs/.system/control.nse")
																						return
																							elseif X==39 and Y==15 and button==1 or X==40 and Y==15 and button==1 then
																								kernal.replaceLine("programs/.system/control.nse", 3, "tbtColor=4096")
																								kernal.replaceLine(".var/gui", 3, "tbtColor=4096")
																								shell.run("programs/.system/control.nse")
																								return
																									elseif X==41 and Y==15 and button==1 or X==42 and Y==15 and button==1 then
																										kernal.replaceLine("programs/.system/control.nse", 3, "tbtColor=8192")
																										kernal.replaceLine(".var/gui", 3, "tbtColor=8192")
																										shell.run("programs/.system/control.nse")
																										return
																											elseif X==43 and Y==15 and button==1 or X==44 and Y==15 and button==1 then
																												kernal.replaceLine("programs/.system/control.nse", 3, "tbtColor=16384")
																												kernal.replaceLine(".var/gui", 3, "tbtColor=16384")
																												shell.run("programs/.system/control.nse")
																												return
																													elseif X==45 and Y==15 and button==1 or X==46 and Y==15 and button==1 then
																														kernal.replaceLine("programs/.system/control.nse", 3, "tbtColor=32768")
																														kernal.replaceLine(".var/gui", 3, "tbtColor=32768")
																														shell.run("programs/.system/control.nse")
																														return



	end
end
if cpd==5 then
term.setCursorPos(25,8)
term.setBackgroundColor(128)
term.setTextColor(1)
print("   Grass Block     ")
term.setCursorPos(25,9)
print("  ComputerCraft    ")
term.setCursorPos(25,10)
print("     Custom        ")
	if X>=25 and X<=44 and Y==8 and button==1 then cpd=0
	kernal.replaceLine("programs/.system/control.nse", 9, 'dBack = "documents/pictures/GrassBlock.nfp"')
				shell.run("programs/.system/control.nse")
				return
		elseif X>=25 and X<=44 and Y==9 and button==1 then cpd=0
		kernal.replaceLine("programs/.system/control.nse", 9, 'dBack = "documents/pictures/ComputerCraft.nfp"')
				shell.run("programs/.system/control.nse")
				return
			elseif X>=25 and X<=44 and Y==10 and button==1 then cpd=0
			drawCPBack()
			term.setBackgroundColor(1)
			term.setTextColor(256)
			term.setCursorPos(25,9)
			write("Picture Name: ")
				input = read()
				kernal.replaceLine("programs/.system/control.nse", 9, 'dBack = "documents/pictures/'..input)
				reWriteLine = kernal.getLine("programs/.system/control.nse", 9)
				kernal.replaceLine("programs/.system/control.nse", 9, reWriteLine..'.nfp"')
				shell.run("programs/.system/control.nse")
				return
			

	end
end

end
end
end
