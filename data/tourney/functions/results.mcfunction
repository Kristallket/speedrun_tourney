# Остановка таймера
scoreboard players set #Game State 0

# Вывод времени финиша всех 6 команд в чат (0м 0с означает, что команда не дошла до финала)
tellraw @a ["",{"text":"=== ВРЕМЯ ФИНИША КОМАНД ===\n","color":"gold","bold":true},{"text":"Красные: ","color":"red"},{"score":{"name":"#Red","objective":"FinishMin"},"color":"white"},{"text":"м "},{"score":{"name":"#Red","objective":"FinishSec"},"color":"white"},{"text":"с\n"},{"text":"Синие: ","color":"blue"},{"score":{"name":"#Blue","objective":"FinishMin"},"color":"white"},{"text":"м "},{"score":{"name":"#Blue","objective":"FinishSec"},"color":"white"},{"text":"с\n"},{"text":"Зелёные: ","color":"green"},{"score":{"name":"#Green","objective":"FinishMin"},"color":"white"},{"text":"м "},{"score":{"name":"#Green","objective":"FinishSec"},"color":"white"},{"text":"с\n"},{"text":"Жёлтые: ","color":"yellow"},{"score":{"name":"#Yellow","objective":"FinishMin"},"color":"white"},{"text":"м "},{"score":{"name":"#Yellow","objective":"FinishSec"},"color":"white"},{"text":"с\n"},{"text":"Голубые: ","color":"aqua"},{"score":{"name":"#Aqua","objective":"FinishMin"},"color":"white"},{"text":"м "},{"score":{"name":"#Aqua","objective":"FinishSec"},"color":"white"},{"text":"с\n"},{"text":"Фиолетовые: ","color":"light_purple"},{"score":{"name":"#Purple","objective":"FinishMin"},"color":"white"},{"text":"м "},{"score":{"name":"#Purple","objective":"FinishSec"},"color":"white"},{"text":"с"}]

# Подсказки для вывода 3-х остальных топов в сайдбар
tellraw @a {"text":"[Топы игроков] Введите команду для просмотра:","color":"gold"}
tellraw @a {"text":"1. Топ по достижениям: /scoreboard objectives setdisplay sidebar TopAdv","color":"green"}
tellraw @a {"text":"2. Топ по убийствам: /scoreboard objectives setdisplay sidebar TopKills","color":"red"}
tellraw @a {"text":"3. Антитоп по смертям: /scoreboard objectives setdisplay sidebar TopDeaths","color":"gray"}
