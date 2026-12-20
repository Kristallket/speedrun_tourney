# Панель статистики над хотбаром (Actionbar)
execute as @a run title @s actionbar ["",{"text":"Время: ","color":"gray"},{"score":{"name":"#Game","objective":"Minutes"},"color":"yellow"},{"text":"м ","color":"yellow"},{"score":{"name":"#Game","objective":"Seconds"},"color":"yellow"},{"text":"с | ","color":"gray"},{"text":"Очки: ","color":"gold"},{"score":{"name":"@s","objective":"Points"},"color":"white"},{"text":" | Ачивки: ","color":"green"},{"score":{"name":"@s","objective":"AdvCount"},"color":"white"},{"text":" | У/С: ","color":"red"},{"score":{"name":"@s","objective":"Kills"},"color":"white"},{"text":"/","color":"gray"},{"score":{"name":"@s","objective":"Deaths"},"color":"white"}]

# Подсчет очков для всех 6 команд
scoreboard players set "§cКрасные" TeamPoints 0
execute as @a[team=red] run scoreboard players operation "§cКрасные" TeamPoints += @s Points

scoreboard players set "§9Синие" TeamPoints 0
execute as @a[team=blue] run scoreboard players operation "§9Синие" TeamPoints += @s Points

scoreboard players set "§aЗелёные" TeamPoints 0
execute as @a[team=green] run scoreboard players operation "§aЗелёные" TeamPoints += @s Points

scoreboard players set "§eЖёлтые" TeamPoints 0
execute as @a[team=yellow] run scoreboard players operation "§eЖёлтые" TeamPoints += @s Points

scoreboard players set "§bГолубые" TeamPoints 0
execute as @a[team=aqua] run scoreboard players operation "§bГолубые" TeamPoints += @s Points

scoreboard players set "§dФиолетовые" TeamPoints 0
execute as @a[team=purple] run scoreboard players operation "§dФиолетовые" TeamPoints += @s Points

# Запись командных очков в Tab
execute as @a[team=red] run scoreboard players operation @s TabTeam = "§cКрасные" TeamPoints
execute as @a[team=blue] run scoreboard players operation @s TabTeam = "§9Синие" TeamPoints
execute as @a[team=green] run scoreboard players operation @s TabTeam = "§aЗелёные" TeamPoints
execute as @a[team=yellow] run scoreboard players operation @s TabTeam = "§eЖёлтые" TeamPoints
execute as @a[team=aqua] run scoreboard players operation @s TabTeam = "§bГолубые" TeamPoints
execute as @a[team=purple] run scoreboard players operation @s TabTeam = "§dФиолетовые" TeamPoints

# Проверка всех достижений
function tourney:advancements

# Фиксация убийства дракона и времени финиша (ЗАМЕНИ КООРДИНАТЫ x=0,y=70,z=0 НА СПАВН)
# Красные
execute as @a[team=red,advancements={minecraft:end/kill_dragon=true}] run scoreboard players set #Red_Dragon State 1
execute as @a[team=red,x=0,y=90,z=0,distance=..6] if score #Red_Dragon State matches 1 unless score #Red_Done State matches 1 run scoreboard players operation #Red FinishMin = #Game Minutes
execute as @a[team=red,x=0,y=90,z=0,distance=..6] if score #Red_Dragon State matches 1 unless score #Red_Done State matches 1 run scoreboard players operation #Red FinishSec = #Game Seconds
execute as @a[team=red,x=0,y=90,z=0,distance=..6] if score #Red_Dragon State matches 1 unless score #Red_Done State matches 1 run scoreboard players set #Red_Done State 1

# Синие
execute as @a[team=blue,advancements={minecraft:end/kill_dragon=true}] run scoreboard players set #Blue_Dragon State 1
execute as @a[team=blue,x=0,y=90,z=0,distance=..6] if score #Blue_Dragon State matches 1 unless score #Blue_Done State matches 1 run scoreboard players operation #Blue FinishMin = #Game Minutes
execute as @a[team=blue,x=0,y=90,z=0,distance=..6] if score #Blue_Dragon State matches 1 unless score #Blue_Done State matches 1 run scoreboard players operation #Blue FinishSec = #Game Seconds
execute as @a[team=blue,x=0,y=90,z=0,distance=..6] if score #Blue_Dragon State matches 1 unless score #Blue_Done State matches 1 run scoreboard players set #Blue_Done State 1

# Зелёные
execute as @a[team=green,advancements={minecraft:end/kill_dragon=true}] run scoreboard players set #Green_Dragon State 1
execute as @a[team=green,x=0,y=90,z=0,distance=..6] if score #Green_Dragon State matches 1 unless score #Green_Done State matches 1 run scoreboard players operation #Green FinishMin = #Game Minutes
execute as @a[team=green,x=0,y=90,z=0,distance=..6] if score #Green_Dragon State matches 1 unless score #Green_Done State matches 1 run scoreboard players operation #Green FinishSec = #Game Seconds
execute as @a[team=green,x=0,y=90,z=0,distance=..6] if score #Green_Dragon State matches 1 unless score #Green_Done State matches 1 run scoreboard players set #Green_Done State 1

# Жёлтые
execute as @a[team=yellow,advancements={minecraft:end/kill_dragon=true}] run scoreboard players set #Yellow_Dragon State 1
execute as @a[team=yellow,x=0,y=90,z=0,distance=..6] if score #Yellow_Dragon State matches 1 unless score #Yellow_Done State matches 1 run scoreboard players operation #Yellow FinishMin = #Game Minutes
execute as @a[team=yellow,x=0,y=90,z=0,distance=..6] if score #Yellow_Dragon State matches 1 unless score #Yellow_Done State matches 1 run scoreboard players operation #Yellow FinishSec = #Game Seconds
execute as @a[team=yellow,x=0,y=90,z=0,distance=..6] if score #Yellow_Dragon State matches 1 unless score #Yellow_Done State matches 1 run scoreboard players set #Yellow_Done State 1

# Голубые
execute as @a[team=aqua,advancements={minecraft:end/kill_dragon=true}] run scoreboard players set #Aqua_Dragon State 1
execute as @a[team=aqua,x=0,y=90,z=0,distance=..6] if score #Aqua_Dragon State matches 1 unless score #Aqua_Done State matches 1 run scoreboard players operation #Aqua FinishMin = #Game Minutes
execute as @a[team=aqua,x=0,y=90,z=0,distance=..6] if score #Aqua_Dragon State matches 1 unless score #Aqua_Done State matches 1 run scoreboard players operation #Aqua FinishSec = #Game Seconds
execute as @a[team=aqua,x=0,y=90,z=0,distance=..6] if score #Aqua_Dragon State matches 1 unless score #Aqua_Done State matches 1 run scoreboard players set #Aqua_Done State 1

# Фиолетовые
execute as @a[team=purple,advancements={minecraft:end/kill_dragon=true}] run scoreboard players set #Purple_Dragon State 1
execute as @a[team=purple,x=0,y=90,z=0,distance=..6] if score #Purple_Dragon State matches 1 unless score #Purple_Done State matches 1 run scoreboard players operation #Purple FinishMin = #Game Minutes
execute as @a[team=purple,x=0,y=90,z=0,distance=..6] if score #Purple_Dragon State matches 1 unless score #Purple_Done State matches 1 run scoreboard players operation #Purple FinishSec = #Game Seconds
execute as @a[team=purple,x=0,y=90,z=0,distance=..6] if score #Purple_Dragon State matches 1 unless score #Purple_Done State matches 1 run scoreboard players set #Purple_Done State 1
