on chargedAlert()
	set highMessage to "Time to plug her out!"
	set highTitle to "Battery Charged"
	
	activate
	display alert highTitle message highMessage buttons {"OK"} default button "OK"
	
end chargedAlert

on lowAlert()
	set lowTitle to "Low Battery"
	set lowMessage to "Your mac's running out of juice!"
	
	activate
	display alert lowTitle message lowMessage buttons {"OK"} default button "OK"
	
end lowAlert

on idle
	set min_rest to 13 * 60
	set percent to do shell script "pmset -g batt | awk '/InternalBattery/ { print $3 }' | sed 's/%;$//'"
	set percent to percent as integer
	set status to do shell script "pmset -g batt | grep ';' | awk '{print substr($4, 1, length($4)-1)}'"
	
	if (status = "A" or status = "charging") and percent > 79 then
		chargedAlert()
	else if status = "discharging" and percent < 21 then
		lowAlert()
	else
		return min_rest
	end if
	
	return 120
end idle
