# Создание 6 команд
team add red "Красные"
team modify red color red
team add blue "Синие"
team modify blue color blue
team add green "Зелёные"
team modify green color green
team add yellow "Жёлтые"
team modify yellow color yellow
team add aqua "Голубые"
team modify aqua color aqua
team add purple "Фиолетовые"
team modify purple color light_purple

team modify red friendlyFire false
team modify blue friendlyFire false
team modify green friendlyFire false
team modify yellow friendlyFire false
team modify aqua friendlyFire false
team modify purple friendlyFire false


# Скорборды
scoreboard objectives add Points dummy "Очки"
scoreboard objectives add TeamPoints dummy "Очки команд"
scoreboard objectives add TabTeam dummy "Очки команды"
scoreboard objectives add AdvCount dummy "Достижения"
scoreboard objectives add Kills playerKillCount "Убийства"
scoreboard objectives add Deaths deathCount "Смерти"
scoreboard objectives add TempKills playerKillCount
scoreboard objectives add TempDeaths deathCount
scoreboard objectives add Timer dummy
scoreboard objectives add Seconds dummy
scoreboard objectives add Minutes dummy
scoreboard objectives add FinishMin dummy
scoreboard objectives add FinishSec dummy
scoreboard objectives add State dummy
scoreboard objectives add SidebarTimer dummy

scoreboard objectives add TopAdv dummy "Топ-3: Достижения"
scoreboard objectives add TopKills dummy "Топ-3: Убийства"
scoreboard objectives add TopDeaths dummy "Антитоп-3: Смерти"


scoreboard objectives add PlayerReset dummy

# Очистка лишних ников из таблицы команд и установка названий команд
scoreboard players reset * TeamPoints
scoreboard players set "§cКрасные" TeamPoints 0
scoreboard players set "§9Синие" TeamPoints 0
scoreboard players set "§aЗелёные" TeamPoints 0
scoreboard players set "§eЖёлтые" TeamPoints 0
scoreboard players set "§bГолубые" TeamPoints 0
scoreboard players set "§dФиолетовые" TeamPoints 0

scoreboard objectives setdisplay sidebar TeamPoints
scoreboard objectives setdisplay list TabTeam

# Начальные нули для игроков и таймера
scoreboard players set @a Points 0
scoreboard players set @a AdvCount 0
scoreboard players set @a Kills 0
scoreboard players set @a Deaths 0
scoreboard players set #Game Minutes 0
scoreboard players set #Game Seconds 0
scoreboard players set #Game SidebarTimer 0

tellraw @a {"text":"[Турнир] Дата-пак успешно загружен! Пропишите /function tourney:start для начала.","color":"green"}
