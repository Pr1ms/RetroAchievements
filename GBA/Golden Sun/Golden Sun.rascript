// Golden Sun
// #ID = 767

achievementsetluckoftheadepts = achievement_set("Luck of the Adepts", type="BONUS", id=38643)

function location32(values){
    cond = always_false()
    for value in values
    {
       cond = cond || dword(0x8400) == value
    }
    return cond
}

function saveProtection() => prev(word(0x8400) != 0x0001)

function location(value) => word(0x8400) == value
function entrance(value) => word(0x8402) == value

CharIDLookup = {
    0x00: "Isaac",
    0x01: "Garet",
    0x02: "Ivan",
    0x03: "Mia",
    0x04: "Felix",
    0x05: "Jenna",
    0x06: "Sheba",
}

achievement(
    title = "Washed Away", points = 2, type="progression",
    description = "Survive the incident", id = 15732, 
    trigger = saveProtection() && location(0x0000) && entrance(0x0001) && prev(bit4(0x008146)) > bit4(0x008146)
)

achievement(
    title = "The Origins of Alchemy", points = 3, type="progression",
    description = "Find the heart of the Sol Sanctum", id = 15733, 
    trigger = saveProtection() && location(0x0011) && prev(bit3(0x008147)) < bit3(0x008147)
)

achievement(
    title = "The Windseer", points = 5, type="progression",
    description = "Recruit Ivan", id = 16363,
    trigger = saveProtection() && location(0x0015) && prev(bit6(0x00814a)) < bit6(0x00814a)
)

achievement(
    title = "Out of Order", points = 25, type="missable",
    description = "Complete the Mercury Lighthouse before fighting Tret", id = 34238, 
    trigger = saveProtection() && location(0x003a) && bit4(0x008148) == 0 && prev(bit0(0x008150)) < bit0(0x008150)
)

achievement(
    title = "The Cursed Tree", points = 5, type="progression",
    description = "Defeat Tret", id = 16417, 
    trigger = saveProtection() && location(0x002d) && prev(bit4(0x008148)) < bit4(0x008148)
)

achievement(
    title = "Cleansing Light", points = 10, type="progression",
    description = "Complete the Mercury Lighthouse", id = 34217, 
    trigger = saveProtection() && location(0x003a) && prev(bit0(0x008150)) < bit0(0x008150)
)

achievement(
    title = "Phrasing?!", points = 5, type="missable",
    description = "Get rewarded for saving a girl from being washed downstream", id = 34226,
    trigger = saveProtection() && location(0x0023) && prev(bit1(0x008149)) < bit1(0x008149)
)

achievement(
    title = "Killer Kong", points = 10, type="progression",
    description = "Defeat the beast of Mogall Forest", id = 34218,
    trigger = saveProtection() && location(0x0046) && prev(bit6(0x008153)) < bit6(0x008153)
)

achievement(
    title = "May the Force Not Be With You", points = 10, type="missable",
    description = "Clear the way to the ruins in Altin Peak before picking up the Orb of Force in Fuchin Falls", id = 34239, 
    trigger = saveProtection() && location(0x0055) && bit4(0x008222) == 0 && prev(bit0(0x008161)) < bit0(0x008161)
)

achievement(
    title = "Dry Season", points = 10, type="progression",
    description = "Save Altin from the floods", id = 34219, 
    trigger = saveProtection() && location(0x0056) && prev(bit1(0x008161)) < bit1(0x008161)
)

achievement(
    title = "Do You Even Lift?", points = 5, type="missable",
    description = "Rescue Hsu", id = 34227, 
    trigger = saveProtection() && location(0x004a) && prev(bit2(0x008156)) < bit2(0x008156)
)

achievement(
    title = "Poison Tail", points = 10, type="progression",
    description = "Defeat the Manticore", id = 34220, 
    trigger = saveProtection() && location(0x005b) && prev(bit2(0x008161)) < bit2(0x008161) 
)

achievement(
    title = "Competently Incompetent", points = 5, type="missable",
    description = "Pick an imbalanced rowing team and explore the uncharted island", id = 34230,
    trigger = saveProtection() && bit0(0x8154) == 1 && prev(location(0x0002)) && location(0x0071)
)

achievement(
    title = "Drenched", points = 10, type="progression",
    description = "Slay the Kraken", id = 34221, 
    trigger = saveProtection() && location(0x006d) && prev(bit3(0x008165)) < bit3(0x008165)
)

achievement(
    title = "Colosso King", points = 10, type="missable",
    description = "Win the Colosso Finals", id = 34222,
    trigger = saveProtection() && location(0x008a) && prev(bit1(0x00816a)) < bit1(0x00816a)
)

achievement(
    title = "Run, Isaac, Run!", points = 10, type="missable",
    description = "Outrun the Storm Lizard's tornado and escape Suhalla Desert", id = 34224,
    trigger = saveProtection() &&  bit7(0x008176) == 0 && entrance(0x0037) && prev(location(0x00a5)) && location(0x0002)
)

achievement(
    title = "Tornado DDT", points = 10,
    description = "Defeat the Storm Lizard", id = 34223,
    trigger = saveProtection() && location(0x00a5) && prev(bit7(0x8176)) < bit7(0x8176)
)

achievement(
    title = "Red Mist", points = 10,
    description = "Defeat the Tempest Lizard", id = 34225, 
    trigger = saveProtection() && location(0x01fe) && entrance(0x0121) && prev(word(0x388b0)) > 0 && word(0x388b0) == 0
)

achievement(
    title = "Mad Dash", points = 5,
    description = "Find out what happened to the Bandit Trio", id = 34228, 
    trigger = saveProtection() && (location(0x0017) || location(0x0018)) && prev(bit0(0x814d)) < bit0(0x814d)
)

achievement(
    title = "Worried Sick", points = 5,
    description = "Check in on Dora", id = 34229, 
    trigger = saveProtection() && location(0x0008) && prev(bit6(0x8143)) < bit6(0x8143) 
)

achievement(
    title = "Dark Blessing", points = 10,
    description = "Rescue Lord Hammet", id = 34231, 
    trigger = saveProtection() && location(0x00a3) && prev(bit1(0x8168)) < bit1(0x8168)    
)

achievement(
    title = "Praise the Sun!", points = 25, type="win_condition",
    description = "Defeat the final boss and complete the game", id = 16412, 
    trigger = saveProtection() && location(0x01fe) && entrance(0x015b) && prev(word(0x388b0)) > 0 && word(0x388b0) == 0
)

achievement(
    title = "Pirate's Treasure", points = 25,
    description = "Defeat Deadbeard and obtain his treasure", id = 34232, 
    trigger = saveProtection() && location(0x007d) && bit1(0x815a) == 1 && prev(bit6(0x821c)) < bit6(0x821c)
)

achievement(
    title = "Battle Seeker", points = 5,
    description = "Defeat 3 consecutive hordes of enemies in Battle Mode", id = 16413, 
    trigger = saveProtection() && location(0xbe) && prev(word(0x0084ea)) == 2 && measured(word(0x0084ea) == 3)
)

achievement(
    title = "Battle Master", points = 10,
    description = "Defeat 10 consecutive hordes of enemies in Battle Mode", id = 16414, 
    trigger = saveProtection() && location(0xbe) && prev(word(0x0084ea)) == 9 && measured(word(0x0084ea) == 10)
)

achievement(
    title = "Battle God", points = 10,
    description = "Defeat 15 consecutive hordes of enemies in Battle Mode", id = 16415, 
    trigger = saveProtection() && location(0xbe) && prev(word(0x0084ea)) == 14 && measured(word(0x0084ea) == 15)
)

achievement(
    title = "Lord of Gods", points = 25,
    description = "Defeat 25 consecutive hordes of enemies in Battle Mode while Isaac is level 40 or higher", id = 16416, 
    trigger = saveProtection() && location(0xbe) && prev(word(0x0084ea)) == 2 && measured(word(0x0084ea) == 3, when=byte(0x00850f) >= 40)
)

achievement(
    title = "Mortal Danger", points = 10,
    description = "Obtain the Assassin Blade.", id = 34237,
    trigger = dword(0x008400) == 65725 && prev(dword(0x008400)) != 65537 && byte(0x007E30) == 23 &&
              prev(byte(0x007E30)) == 3
)

achievement(
    title = "Titan Blade", points = 10,
    description = "Obtain the Gaia Blade", id = 34235, 
    trigger = (dword(0x008400) == 852154 || dword(0x008400) == 917690) && prev(dword(0x008400)) != 65537 &&
              bit6(0x008226) == 1 && prev(bit6(0x008226)) == 0
)

achievement(
    title = "Demon Fire", points = 10,
    description = "Obtain the Muramasa and the Cleric's Ring", id = 34236, 
    trigger = (dword(0x008400) == 65659 || dword(0x008400) == 131195 || dword(0x008400) == 65658 || dword(0x008400) == 131194) &&
              prev(dword(0x008400)) != 65537 && (bit4(0x00821C) + bit0(0x00821C)) == 2 &&
              (prev(bit4(0x00821C)) + prev(bit0(0x00821C))) == 1
)

achievement(
    title = "Dance of Ashura", points = 10,
    description = "Obtain the Kikuichimonji", id = 34233, 
    trigger = (prior(dword(0x008400)) == 1179831 || prior(dword(0x008400)) == 1048759 ||
                  prior(dword(0x008400)) == 1114295 || prior(dword(0x008400)) == 983223 ||
                  prior(dword(0x008400)) == 655543 || prior(dword(0x008400)) == 721079 ||
                  prior(dword(0x008400)) == 458936 || prior(dword(0x008400)) == 786615 ||
                  prior(dword(0x008400)) == 393399 || prior(dword(0x008400)) == 852151 ||
                  prior(dword(0x008400)) == 131255 || prior(dword(0x008400)) == 1245367 ||
                  prior(dword(0x008400)) == 65719 || prior(dword(0x008400)) == 65720 || prior(dword(0x008400)) == 196791 ||
                  prior(dword(0x008400)) == 327863 || prior(dword(0x008400)) == 262327 ||
                  prior(dword(0x008400)) == 196792 || prior(dword(0x008400)) == 131256 ||
                  prior(dword(0x008400)) == 655544 || prior(dword(0x008400)) == 327864 ||
                  prior(dword(0x008400)) == 524472 || prior(dword(0x008400)) == 590008 ||
                  prior(dword(0x008400)) == 721080 || prior(dword(0x008400)) == 458935 ||
                  prior(dword(0x008400)) == 917687 || prior(dword(0x008400)) == 262328 ||
                  prior(dword(0x008400)) == 524471 || prior(dword(0x008400)) == 393400 ||
                  prior(dword(0x008400)) == 1114297 || prior(dword(0x008400)) == 1048761 ||
                  prior(dword(0x008400)) == 917689 || prior(dword(0x008400)) == 262330 ||
                  prior(dword(0x008400)) == 655545 || prior(dword(0x008400)) == 393401 ||
                  prior(dword(0x008400)) == 590009 || prior(dword(0x008400)) == 196793 ||
                  prior(dword(0x008400)) == 327865 || prior(dword(0x008400)) == 131257 ||
                  prior(dword(0x008400)) == 262329 || prior(dword(0x008400)) == 65722 || prior(dword(0x008400)) == 65721 ||
                  prior(dword(0x008400)) == 196794 || prior(dword(0x008400)) == 131258 ||
                  prior(dword(0x008400)) == 1179834 || prior(dword(0x008400)) == 590010 ||
                  prior(dword(0x008400)) == 852153 || prior(dword(0x008400)) == 852154 ||
                  prior(dword(0x008400)) == 655546 || prior(dword(0x008400)) == 721082 ||
                  prior(dword(0x008400)) == 917690 || prior(dword(0x008400)) == 524474 ||
                  prior(dword(0x008400)) == 1245370 || prior(dword(0x008400)) == 458937 ||
                  prior(dword(0x008400)) == 327866 || prior(dword(0x008400)) == 721081 ||
                  prior(dword(0x008400)) == 458938 || prior(dword(0x008400)) == 786617 ||
                  prior(dword(0x008400)) == 1114298 || prior(dword(0x008400)) == 1507510 || prior(dword(0x008400)) == 393402
              ) && (word(0x038588) == 25 || word(0x03858A) == 25 || word(0x03858C) == 25 || word(0x03858E) == 25) &&
              (dword(0x008624) > prev(dword(0x008624)) || dword(0x008770) > prev(dword(0x008770)) ||
                  dword(0x0088BC) > prev(dword(0x0088BC)) || dword(0x008A08) > prev(dword(0x008A08))
              )
)

achievement(
    title = "RNG Goddess", points = 10,
    description = "Obtain the Blessed Mace", id = 34234, 
    trigger = (prior(dword(0x008400)) == 1179831 || prior(dword(0x008400)) == 1048759 ||
                  prior(dword(0x008400)) == 1114295 || prior(dword(0x008400)) == 983223 ||
                  prior(dword(0x008400)) == 655543 || prior(dword(0x008400)) == 721079 ||
                  prior(dword(0x008400)) == 458936 || prior(dword(0x008400)) == 786615 ||
                  prior(dword(0x008400)) == 393399 || prior(dword(0x008400)) == 852151 ||
                  prior(dword(0x008400)) == 131255 || prior(dword(0x008400)) == 1245367 ||
                  prior(dword(0x008400)) == 65719 || prior(dword(0x008400)) == 65720 || prior(dword(0x008400)) == 196791 ||
                  prior(dword(0x008400)) == 327863 || prior(dword(0x008400)) == 262327 ||
                  prior(dword(0x008400)) == 196792 || prior(dword(0x008400)) == 131256 ||
                  prior(dword(0x008400)) == 655544 || prior(dword(0x008400)) == 327864 ||
                  prior(dword(0x008400)) == 524472 || prior(dword(0x008400)) == 590008 ||
                  prior(dword(0x008400)) == 721080 || prior(dword(0x008400)) == 458935 ||
                  prior(dword(0x008400)) == 917687 || prior(dword(0x008400)) == 262328 ||
                  prior(dword(0x008400)) == 524471 || prior(dword(0x008400)) == 393400 ||
                  prior(dword(0x008400)) == 1114297 || prior(dword(0x008400)) == 1048761 ||
                  prior(dword(0x008400)) == 917689 || prior(dword(0x008400)) == 262330 ||
                  prior(dword(0x008400)) == 655545 || prior(dword(0x008400)) == 393401 ||
                  prior(dword(0x008400)) == 590009 || prior(dword(0x008400)) == 196793 ||
                  prior(dword(0x008400)) == 327865 || prior(dword(0x008400)) == 131257 ||
                  prior(dword(0x008400)) == 262329 || prior(dword(0x008400)) == 65722 || prior(dword(0x008400)) == 65721 ||
                  prior(dword(0x008400)) == 196794 || prior(dword(0x008400)) == 131258 ||
                  prior(dword(0x008400)) == 1179834 || prior(dword(0x008400)) == 590010 ||
                  prior(dword(0x008400)) == 852153 || prior(dword(0x008400)) == 852154 ||
                  prior(dword(0x008400)) == 655546 || prior(dword(0x008400)) == 721082 ||
                  prior(dword(0x008400)) == 917690 || prior(dword(0x008400)) == 524474 ||
                  prior(dword(0x008400)) == 1245370 || prior(dword(0x008400)) == 458937 ||
                  prior(dword(0x008400)) == 327866 || prior(dword(0x008400)) == 721081 ||
                  prior(dword(0x008400)) == 458938 || prior(dword(0x008400)) == 786617 ||
                  prior(dword(0x008400)) == 1114298 || prior(dword(0x008400)) == 393402 ||
                  prior(dword(0x008400)) == 19661310 || prior(dword(0x008400)) == 852141 ||
                  prior(dword(0x008400)) == 1048749
              ) && (word(0x038588) == 49 || word(0x03858A) == 49 || word(0x03858C) == 49 || word(0x03858E) == 49) &&
              (dword(0x008624) > prev(dword(0x008624)) || dword(0x008770) > prev(dword(0x008770)) ||
                  dword(0x0088BC) > prev(dword(0x0088BC)) || dword(0x008A08) > prev(dword(0x008A08))
              )
)

rankToWord = {
    1: "first",
    2: "second",
    3: "third",
    4: "fourth",
    5: "fifth",
    6: "sixth",
    7: "seventh",
}

// Djinnis by deity
// [achievementId, djinniOrder, djinniName, bitFlag, locationId or fightId, isOnWorldMap]
venusDjinnis = [
    [15734, 1, "Flint", bit0(0x8046), 0x001c, true],
    [15735, 2, "Granite", bit1(0x8046), 0x0024, false],
    [15736, 3, "Quartz", bit2(0x8046), 0x0045, false],
    [15737, 4, "Vine", bit3(0x8046), 0x0169, true],
    [15738, 5, "Sap", bit4(0x8046), 0x0017, false],
    [15739, 6, "Ground", bit5(0x8046), 0x006b, false],
    [15740, 7, "Bane", bit6(0x8046), 0x0078, false]
]

marsDjinnis = [
    [16364, 1, "Forge", bit0(0x804b), 0x001b, false],
    [16365, 2, "Fever", bit1(0x804b), 0x0034, false],
    [16366, 3, "Corona", bit2(0x804b), 0x0174, true],
    [16367, 4, "Scorch", bit3(0x804b), 0x009c, false],
    [16368, 5, "Ember", bit4(0x804b), 0x0087, false],
    [16369, 6, "Flash", bit5(0x804b), 0x00a5, false],
    [16370, 7, "Torch", bit6(0x804b), 0x00b2, false]
]

jupiterDjinnis = [
    [16371, 1, "Gust", bit4(0x804d), 0x0020, false],
    [16399, 2, "Breeze", bit5(0x804d), 0x002e, false],
    [16400, 3, "Zephyr", bit6(0x804d), 0x003f, false],
    [16401, 4, "Smog", bit7(0x804d), 0x005a, false],
    [16402, 5, "Kite", bit0(0x804e), 0x005e, false],
    [16403, 6, "Squall", bit1(0x804e), 0x0095, false],
    [16404, 7, "Luff", bit2(0x804e), 0x00af, false]
]

mercuryDjinnis = [
    [16405, 1, "Fizz", bit4(0x8048), 0x0036, false], 
    [16406, 2, "Sleet", bit5(0x8048), 0x0037, false],
    [16407, 3, "Mist", bit6(0x8048), 0x0048, false],
    [16408, 4, "Spritz", bit7(0x8048), 0x0053, false],
    [16409, 5, "Hail", bit0(0x8049), 0x016f, true],
    [16410, 6, "Tonic", bit1(0x8049), 0x00a1, false],
    [16411, 7, "Dew", bit2(0x8049), 0x00aa, false]
]

function djinniNotWorldMap(deity, achievementId, order, name, bitFlag, locationId)
{
    achievement(
        title = "Djinni Journey - " + name, points = 5,
        description = "Find " + name + ", the "+ rankToWord[order] + " " + deity + " Djinni", id = achievementId, 
        trigger = saveProtection() && location(locationId) && prev(bitFlag) < bitFlag
    )
}

function djinniWorldMap(deity, achievementId, order, name, bitFlag, fightId)
{
     achievement(
        title = "Djinni Journey - " + name, points = 5,
        description = "Find " + name + ", the "+ rankToWord[order] + " " + deity + " Djinni", id = achievementId, 
        trigger = saveProtection() && prior(location(0x01fe)) && prior(entrance(fightId)) && prev(bitFlag) < bitFlag && location(0x02)
    )
}

function djinniAchievements(deity, djinniArray)
{
    for entry in djinniArray
    {
        if(entry[5])
        {
            djinniWorldMap(deity, entry[0], entry[1], entry[2], entry[3], entry[4])
        } else {
             djinniNotWorldMap(deity, entry[0], entry[1], entry[2], entry[3], entry[4])
        }
    }
}

djinniAchievements("Venus", venusDjinnis)
djinniAchievements("Mars", marsDjinnis)
djinniAchievements("Jupiter", jupiterDjinnis)
djinniAchievements("Mercury", mercuryDjinnis)

leaderboard(
    id = 120361, title = "Lowest Level Run",
    description = "Complete the game with the lowest average Party Level you can manage!",
    start  = saveProtection() && entrance(0x0009) && prev(location(0x00bc)) && location(0x0000),
    cancel = always_false(),
    submit = always_true(),
    value  = measured((byte(0x00850F) / 4 + byte(0x00865B) / 4 + byte(0x0087A7) / 4 + byte(0x0088F3) / 4)),
    format = "VALUE", lower_is_better = true
)

rich_presence_conditional_display(location(0x0000), "On the Title Screen")
rich_presence_conditional_display(location(0x0001), "In the Main Menu")
rich_presence_conditional_display(word(0x8400) > 1, "{0} Lv {1}, {2} Lv {3}, {4} Lv {5}, {6} Lv {7}. IGT: {8}",
    rich_presence_lookup("CharID", byte(0x008438), CharIDLookup),
    rich_presence_value("Level", byte(0x00850F)),
    rich_presence_lookup("CharID", byte(0x008439), CharIDLookup),
    rich_presence_value("Level", byte(0x00865B)),
    rich_presence_lookup("CharID", byte(0x00843A), CharIDLookup),
    rich_presence_value("Level", byte(0x0087A7)),
    rich_presence_lookup("CharID", byte(0x00843B), CharIDLookup),
    rich_presence_value("Level", byte(0x0088F3)),
    rich_presence_value("Time", dword(0x001C9C), format="FRAMES")
)
rich_presence_display("Playing Golden Sun")

// CORE ADDITIONS
achievement(title="Concealed Identity", points=1, type="missable",
            description="Before reaching the heart of Sol Sanctum with Kraden, talk to the strange masked man in Vale's inn",
            trigger=bit1(0x8141) == 0 && bit5(0x8040) == 1 && trigger_when(location(0x0008) && entrance(0x0008) && prev(word(0x381f4)) == 0x0000 && word(0x381f4) == 0x0010)
)

achievement(title="Treasures of the Sanctum", points=2, type="missable",
             description="Open every chest in Sol Sanctum",
             trigger=saveProtection() && prev(bit0(0x8228)) == 0 && location(0x000b) && measured(bit1(0x8220) + bit2(0x8220) + bit0(0x8228) == 3) 
)

// chestList = [[bitX(addr), locationId]]
function generalCaseChestCollection(chestList){
    sum = 0
    delta = always_false()
    for chest in chestList {
        sum = sum + chest[0]
        delta = delta || prev(chest[0]) == 0 && location(chest[1])
    }
    return measured(sum == length(chestList), when=word(0x8400) != 0x0001) && delta
}

achievement(title="Little Souvenirs from Home", points = 5,
            description="Open every chest in Vale and Vale Cave",
            trigger=saveProtection() && generalCaseChestCollection([
            // Vale
            [bit0(0x8225), 0x001c], 
            // Vale Cave
            [bit2(0x8238), 0x005e], 
            [bit3(0x8238), 0x005e]])
)

achievement(title="Wait, That's Not the Djinni I'm Looking For", points = 5,
            description="Open the chest in Vault Cave",
            trigger=saveProtection() && location(0x0061) && prev(bit4(0x8238)) < bit4(0x8238)
)

achievement(title="A Long Backtrack Later", points = 5,
            description="Open every chest in Bilibin, Bilibin Cave and Goma Cave",
            trigger=saveProtection() && generalCaseChestCollection([
            // Bilibin
            [bit6(0x814b), 0x0021], 
            // Bilibin Cave
            [bit5(0x822b), 0x0030], 
            [bit6(0x822b), 0x002f], 
            [bit6(0x8238), 0x002f], 
            [bit7(0x8238), 0x002f],
            // Goma Cave
            [bit7(0x8229), 0x001b]])
)

achievement(title="Chests Tucked in a Trunk", points = 5,
            description="Open every chest in Kolima Forest and Tret Tree",
            trigger=saveProtection() && generalCaseChestCollection([
            // Kolima Forest
            [bit0(0x8220), 0x002b], 
            // Tret Tree
            [bit3(0x822b), 0x002d], 
            [bit4(0x822b), 0x002d]])
)

achievement(title="Stealing from the Elderly", points = 5,
            description="Open every chest in Imil and Mercury Lighthouse",
            trigger=saveProtection() && generalCaseChestCollection([
            // Imil
            [bit6(0x8224), 0x0033], 
            [bit0(0x822c), 0x0032],
            // Mercury Lighthouse
            [bit4(0x8226), 0x0036],
            [bit5(0x8226), 0x0035], 
            [bit6(0x8226), 0x0037], 
            [bit7(0x8226), 0x0037]])
)

achievement(title="Lost My Way, Found Some Loot", points = 5,
            description="Open every chest in Fuchin Falls Cave and Mogall Forest",
            trigger=saveProtection() && generalCaseChestCollection([
            // Fuchin Falls Cave
            [bit3(0x822d), 0x0041], 
            [bit4(0x8222), 0x0042],
            // Mogall Forest
            [bit2(0x8223), 0x0046],
            [bit3(0x8223), 0x0045]])
)

achievement(title="Your Mine Is All Dried up Now", points = 5,
            description="Open every chest in Alpine Crossing and Altin Peak",
            trigger=saveProtection() && generalCaseChestCollection([
            // Alpine Crossing
            [bit2(0x822f), 0x0058], 
            // Altin Peak
            [bit3(0x822f), 0x0059],
            [bit4(0x822f), 0x005a],
            [bit5(0x822f), 0x005a],
            [bit6(0x822f), 0x005a],
            [bit7(0x822f), 0x005b]])
)

achievement(title="Time to Open Your Third Eye", points = 5,
            description="Open every chest in Lama Temple and Lamakan Desert",
            trigger=saveProtection() && generalCaseChestCollection([
            // Lama Temple 
            [bit1(0x822e), 0x004a], 
            // Lamakan Desert
            [bit7(0x8220), 0x0053],
            [bit7(0x822e), 0x0051],
            [bit0(0x822f), 0x0054],
            [bit0(0x8221), 0x0056],
            [bit1(0x822f), 0x0057],
            [bit6(0x822e), 0x00f4]])
)

achievement(title="Taking Back from the Thieves", points = 10,
            description="Open every chest in Lunpa and Lunpa Fortress",
            trigger=saveProtection() && generalCaseChestCollection([
            // Lunpa
            [bit4(0x8231), 0x0016], 
            [bit5(0x8231), 0x0016], 
            [bit6(0x8231), 0x0016], 
            [bit7(0x8231), 0x0016], 
            [bit0(0x8232), 0x0016], 
            [bit1(0x8232), 0x0016], 
            // Lunpa Fortress
            [bit2(0x8234), 0x00a0],
            [bit3(0x8234), 0x00a0],
            [bit4(0x8234), 0x00a0],
            [bit5(0x8234), 0x00a0],
            [bit7(0x8234), 0x00a3]])
)

achievement(title="I'll Pay Myself for Years of Service Master", points = 3,
            description="Open every chest in Kalay and Kalay Tunnel",
            trigger=saveProtection() && generalCaseChestCollection([
            // Kalay
            [bit6(0x8230), 0x0067], 
            // Kalay Tunnel
            [bit4(0x8223), 0x009c],
            [bit5(0x8223), 0x009c],
            [bit6(0x8223), 0x009c],
            [bit0(0x8224), 0x009c],            
            [bit1(0x8224), 0x009c],
            [bit2(0x8224), 0x009a]])
)

achievement(title="The Riches of Tolbi", points = 5,
            description="Open every chest in Altmiller Cave, Tolbi, Tolbi Docks and Gondowan Cave",
            trigger=saveProtection() && generalCaseChestCollection([
            // Altmiller Cave
            [bit0(0x8226), 0x0097], 
            [bit4(0x8233), 0x0094],
            [bit5(0x8233), 0x0096],
            // Tolbi
            [bit1(0x8233), 0x0087],
            // Tolbi Docks
            [bit6(0x8232), 0x0070],  
            // Gondowan Cave
            [bit0(0x8234), 0x009d],
            [bit1(0x8234), 0x009d]])
)

achievement(title="There's Plenty Lying Around for a Desertic Area", points = 5,
            description="Open every chest in Suhalla, Suhalla Desert and Suhalla Gate",
            trigger=saveProtection() && generalCaseChestCollection([
            // Suhalla
            [bit2(0x8235), 0x00a7], 
            // Suhalla Desert
            [bit1(0x8236), 0x00a4],
            [bit2(0x8236), 0x00a5],
            [bit3(0x8236), 0x00a5],
            // Suhalla Gate
            [bit4(0x8236), 0x00aa]])
)

achievement(title="A Pirate's Plunder", points = 10,
            description="Open every chest in Crossbone Isle, Crossbone Isle Cave and the Pirate Ship",
            trigger=saveProtection() && generalCaseChestCollection([
            // Crossbone Isle
            [bit0(0x8218), 0x0071], 
            [bit1(0x8218), 0x0071], 
            // Crossbone Isle Cave: Level -1
            [bit2(0x8218), 0x0073], 
            [bit3(0x8218), 0x0073], 
            [bit4(0x8218), 0x0073], 
            [bit5(0x8218), 0x0073], 
            // Crossbone Isle Cave: Level -2
            [bit6(0x8218), 0x0074], 
            [bit7(0x8218), 0x0074], 
            [bit0(0x8219), 0x0074], 
            [bit1(0x8219), 0x0074], 
            // Crossbone Isle Cave: Level -3
            [bit2(0x8219), 0x0075], 
            [bit3(0x8219), 0x0075], 
            [bit4(0x8219), 0x0075], 
            [bit5(0x8219), 0x0075], 
            // Crossbone Isle Cave: Level -4
            [bit6(0x8219), 0x0076], 
            [bit7(0x8219), 0x0076], 
            [bit0(0x821a), 0x0076], 
            [bit1(0x821a), 0x0076], 
            // Crossbone Isle Cave: Level -5
            [bit2(0x821a), 0x0077], 
            [bit3(0x821a), 0x0077], 
            [bit4(0x821a), 0x0077], 
            [bit5(0x821a), 0x0077], 
            // Crossbone Isle Cave: Level -6
            [bit6(0x821a), 0x0078], 
            [bit7(0x821a), 0x0078], 
            [bit0(0x821b), 0x0078], 
            [bit1(0x821b), 0x0078], 
            // Crossbone Isle Cave: Level -7
            [bit2(0x821b), 0x0079], 
            [bit3(0x821b), 0x0079], 
            [bit4(0x821b), 0x0079], 
            [bit5(0x821b), 0x0079], 
            // Crossbone Isle Cave: Level -8
            [bit6(0x821b), 0x007a], 
            [bit7(0x821b), 0x007a], 
            [bit0(0x821c), 0x007a], 
            [bit1(0x821c), 0x007a], 
            // Crossbone Isle Cave: Level -9
            [bit2(0x821c), 0x007b], 
            [bit3(0x821c), 0x007b], 
            [bit4(0x821c), 0x007b], 
            [bit5(0x821c), 0x007b], 
            // Pirate Ship
            [bit6(0x821c), 0x007d]])
)

achievement(title="Final Pieces of Gear", points = 10,
            description="Open every chest in Venus Lighthouse, Lalivero, Road to Babi Lighthouse and Tunnel Ruins",
            trigger=saveProtection() && generalCaseChestCollection([
            // Venus Lighthouse
            [bit4(0x8226), 0x00b7], 
            [bit5(0x8226), 0x00b9], 
            [bit6(0x8226), 0x00ba], 
            [bit7(0x8226), 0x00b6], 
            [bit0(0x8227), 0x00b6], 
            // Lalivero
            [bit0(0x8237), 0x00b2],
            // Road to Babi Lighthouse
            [bit4(0x8237), 0x00b1],
            // Tunnel Ruins
            [bit2(0x8226), 0x00ad],
            [bit3(0x8226), 0x00ad]])
)

achievement(title="A Mayor's Reward", points=5, type="missable",
             description="Obtain a Water of Life from Vault's mayor after defeating the Bandits",
             trigger=saveProtection() && location(0x0015) && entrance(0x000a) && prev(bit7(0x814a)) == 0 && bit7(0x814a) == 1
)

achievement(title="I'll Leave the Village in Your Hands", points=1, type="missable",
            description="Enter Imil's sanctuary after lighting Mercury's lighthouse and let Mia say goodbye to her friends",
            trigger=saveProtection() && location(0x0033) && prev(bit6(0x8145)) < bit6(0x8145)
)

achievement(title="The Ki to Crossing the Forest", points=3,
            description="Obtain the Orb of Force and talk to Master Nyunpa",
            trigger=saveProtection() && location(0x003d) && prev(bit3(0x8152)) < bit3(0x8152)
)

achievement(title="What the Warrior Did... It Is Not Chi", points=1, type="missable",
            description="Make the log fall in Xian's temple and learn about Chi",
            trigger=saveProtection() && location(0x003d) && prev(bit3(0x8153)) < bit3(0x8153)
)

achievement(title="Whispers of the Trees", points=1, type="missable",
            description="Use the Psynergy Mind Read and hear the inner voice of any of the Bilibin/Kolima NPCs who have been transformed into trees",
            trigger=(location(0x001e) && word(0x381f4) == 9 || location(0x0023) || location(0x0024) || location(0x0025)) && bit5(0x8148) == 0 && byte(0x3817e) == 0x8d && prev(word(0x2024)) == 0x15 && word(0x2024) == 0x0001
)

achievement(
        title = "This Better Be Worth Spending a Token", points = 5,
        description = "Win any of the 1st place rewards at the Tolbi Spring",    
        trigger = saveProtection() && location(0x00bd) && prev(word(0x007E30)) == 0x03 && word(0x007e2c) == 0x01 && 
        (prev(word(0x007e2c)) == 0x17 && word(0x007E30) == 0x17 || 
         prev(word(0x007e2c)) == 0x7c && word(0x007E30) == 0x7c || 
         prev(word(0x007e2c)) == 0x51 && word(0x007E30) == 0x51)
)

achievement(
        title = "So What If I Nudged It with Psynergy?", points = 5,
        description = "Multiply your bet by at least 5 at the Lucky Dice in Tolbi",    
        trigger = saveProtection() && location(0x01fd) && prev(dword(0x7c00)) == 0 && dword(0x7c00) >= 5 * dword(0x7c0c)
)

achievement(
        title = "Wheels and Whirls", points = 5,
        description = "Obtain any reward at the Lucky Wheels in Tolbi",    
        trigger = saveProtection() && location(0x0089) && prev(word(0x7e7c)) == 0xffff && word(0x7e7c) > 0 && word(0x7e7c) < 0xffff
)

achievement(
        title = "Couldn't we just use the Douse Drop?", points = 10,
        description = "In a single session, make your way through Lamakan desert without being damaged by the extreme heat - Renter from Lama Temple's side to retry",
        trigger = never(prev(word(0x8472) == 0x0258) && word(0x8472) == 0x0000) && 
                  never(prev(location(0x0059)) && location(0x0002)) && 
                  once(prev(location(0x0002)) && location(0x0059) && word(0x8402) == 0x0001) &&
                  trigger_when(prev(location(0x005c)) && location(0x0002))
)

rareDrops = [
    [0xa3, "Prophet's Hat", 0x68, "Dread Hound", "Death Curse Prophecy"],
    [0x86, "Aura Gloves", 0x5a, "Magicore", "Warding Mittens"],
    [0x23, "Giant Axe", 0x66, "Earth Golem", "Woodcutting Meltdown"],
    [0x70, "Feathered Robe", 0x63, "Wild Gryphon", "Wearable Windshield"],
    [0x55, "Spiked Armor", 0x6f, "Chimera Mage", "Come and Hug Me!"],
    [0x40, "Zodiac Wand", 0x67, "Grand Golem", "Shining Star on a Stick"],
    [0x19, "Kikuichimonji", 0x6a, "Fenrir", "Asura's Light"],
    [0x31, "Blessed Mace", 0x58, "Thunder Lizard", "Life Force Reservoir"]
]

function anyUniqueDrop(){
    monsterMatch = always_false()
    dropTrigger = always_false()
    for rareDrop in rareDrops {
        monsterId = rareDrop[2]
        itemId = rareDrop[0]
        for index in range(0, 6)
        {
            monsterMatch = monsterMatch || byte(0x389a0 + 332 * index) == monsterId
        }
        for index in range(0, 3)
        {
            dropTrigger = dropTrigger || trigger_when(prev(word(0x38588 + index * 2)) == 0 && word(0x38588 + index * 2) == itemId)
        }
    }
    return saveProtection() && location(0x01fe) && monsterMatch && dropTrigger  
} 

achievement(
        title="So You're the Only One That Could Drop That?", points = 5,
        description = "Obtain any of the unique monster drops",
        trigger = anyUniqueDrop()
)

function isaacPickedUpItem(itemId)
{
    result = always_false()
    for index in range(0, 14)
    {
        result = result || (prev(byte(0x8500 + 0xd8 + 2 * index)) == 0 && byte(0x8500 + 0xd8 + 2 * index) == itemId)
    }
    return result
}

achievement(
        title="Natural Born Athlete", points = 10, type = "missable",
        description = "During the Colloseum Finals, reach the center of the Arena before your opponent for all three 3 rounds without using any Psynergy shortcuts - Keep the received gear on you as proof",
        trigger = saveProtection() &&               
                   
                  never(word(0x8400) != 0x01fe && word(0x8400) < 0x008c && word(0x8400) > 0x0091) && // resets for the stored hits                                       
                 
                // never(bit1(0x80a0) > 0) && never(bit3(0x80a0) > 0) && never(bit4(0x80a0) > 0) && // Round 1 possible cheats
                // never(bit0(0x80a6) > 0) && never(bit1(0x80a6) > 0) && never(bit2(0x80a6) > 0) && never(bit3(0x80a6) > 0) && never(bit4(0x80a6) > 0) && never(byte(0x80a8) > 0) && never(byte(0x80a9) > 0) && never(byte(0x80aa) > 0) && // Round 2 possible cheats
                // never(bit0(0x80ac) > 0) && never(bit1(0x80ac) > 0) && never(bit2(0x80ac) > 0) && never(bit3(0x80ac) > 0) && never(byte(0x80ae) > 0)  &&// Round 3 possible cheats  
                 
                 measured(tally(3, once(byte(0x85d8) == 0x78 || byte(0x85da) == 0x78 || byte(0x85dc) == 0x78 || byte(0x85de) == 0x78 || byte(0x85e0) == 0x78 ||
                    byte(0x85e2) == 0x78 || byte(0x85e4) == 0x78 || byte(0x85e6) == 0x78 || byte(0x85e8) == 0x78 || byte(0x85ea) == 0x78 ||
                    byte(0x85ec) == 0x78 || byte(0x85ee) == 0x78 || byte(0x85f0) == 0x78 || byte(0x85f2) == 0x78 || byte(0x85f4) == 0x78),
                  once(byte(0x85d8) == 0x4d || byte(0x85da) == 0x4d || byte(0x85dc) == 0x4d || byte(0x85de) == 0x4d || byte(0x85e0) == 0x4d ||
                    byte(0x85e2) == 0x4d || byte(0x85e4) == 0x4d || byte(0x85e6) == 0x4d || byte(0x85e8) == 0x4d || byte(0x85ea) == 0x4d ||
                    byte(0x85ec) == 0x4d || byte(0x85ee) == 0x4d || byte(0x85f0) == 0x4d || byte(0x85f2) == 0x4d || byte(0x85f4) == 0x4d), 
                   once(byte(0x85d8) == 0x03 || byte(0x85da) == 0x03 || byte(0x85dc) == 0x03 || byte(0x85de) == 0x03 || byte(0x85e0) == 0x03 ||
                    byte(0x85e2) == 0x03 || byte(0x85e4) == 0x03 || byte(0x85e6) == 0x03 || byte(0x85e8) == 0x03 || byte(0x85ea) == 0x03 ||
                    byte(0x85ec) == 0x03 || byte(0x85ee) == 0x03 || byte(0x85f0) == 0x03 || byte(0x85f2) == 0x03 || byte(0x85f4) == 0x03)), 
                  when = bit1(0x80a0) == 0 && bit3(0x80a0) == 0 && bit4(0x80a0) == 0 && // Round 1 possible cheats
                  bit0(0x80a6) == 0 && bit1(0x80a6) == 0 && bit2(0x80a6) == 0 && bit3(0x80a6) == 0 && bit4(0x80a6) == 0 && byte(0x80a8) == 0 && byte(0x80a9) == 0 && byte(0x80aa) == 0 && // Round 2 possible cheats
                  bit0(0x80ac) == 0 && bit1(0x80ac) == 0 && bit2(0x80ac) == 0 && bit3(0x80ac) == 0 && byte(0x80ae) == 0) && // Round 3 possible cheats  
                  
                    isaacPickedUpItem(0x03)  // trigger when getting the Claymore 
                 
)

// Bosses challenges

function ourMove() => byte(0x386a0) <= 3 && prev(word(0x386ec)) != word(0x386ec)
// Note: those are all single enemy fights so we are sure of the id: 0x80
function theirMove() => byte(0x386a0) == 0x80 && prev(word(0x386ec)) != word(0x386ec)

/**



achievement(
    title = "You Don’t Have Hermes’ Water? I’ll Even the Odds!", points = 5, type="missable",
    description = "Defeat Tret without using regenerative items, psynergy or djinns",
    trigger = prev(word(0x008400)) != 1 &&
              disable_when(byte(0x0386A0) <= 3 && prev(word(0x0386EC)) != word(0x0386EC) && word(0x0386EC) >= 87 &&
                  word(0x0386EC) <= 98
              ) && disable_when(byte(0x0386A0) <= 3 && prev(word(0x0386EC)) != word(0x0386EC) && word(0x0386EC) == 101) &&
              disable_when(byte(0x0386A0) <= 3 && prev(word(0x0386EC)) != word(0x0386EC) && word(0x0386EC) >= 250 &&
                  word(0x0386EC) <= 254
              ) && disable_when(byte(0x0386A0) <= 3 && prev(word(0x0386EC)) != word(0x0386EC) && word(0x0386EC) == 258) &&
              disable_when(byte(0x0386A0) <= 3 && prev(word(0x0386EC)) != word(0x0386EC) && word(0x0386EC) == 320) &&
              word(0x008400) == 510 && word(0x008402) == 106 && prev(word(0x0388B0)) != 0 &&
              trigger_when(word(0x0388B0) == 0) &&
              (always_false() || (never(word(0x008400) < 510)))
)

*/

achievement(
    title="You Don’t Have Hermes’ Water? I’ll Even the Odds!", points = 5, type="missable",
    description="Defeat Tret without using regenerative items, psynergy or djinns",
    trigger = saveProtection() &&               
              disable_when(ourMove() && word(0x386ec) >= 0x0057 && word(0x386ec) <= 0x0062) && // Pauses when anything regenerative (heal, revive) is used
              disable_when(ourMove() && word(0x386ec) == 0x0065) &&
              disable_when(ourMove() && word(0x386ec) >= 0x00fa && word(0x386ec) <= 0x00fe) &&
              disable_when(ourMove() && word(0x386ec) == 0x0102) &&
              disable_when(ourMove() && word(0x386ec) == 0x0140) &&              
              location(0x01fe) && entrance(0x006a) && prev(word(0x388b0)) > 0 && trigger_when(word(0x388b0) == 0) // Triggers when the boss goes to 0 HP
              && (always_false() || never(word(0x8400) < 0x01fe)) // Resets when out of fight
)

achievement(
    title="It Doesn’t Take an Adept to Kill the Killer", points = 10, type="missable",
    description="Defeat the beast of Mogall Forest using only physical damage or weapon awakenings. Non-offensive items are allowed",
    trigger = saveProtection() && 
              disable_when(ourMove() && word(0x386ec) > 0x0001 && word(0x386ec) < 0x00d2) && // Pauses when using anyhing but physical or non-offensive items
              disable_when(ourMove() && word(0x386ec) > 0x00ee && word(0x386ec) < 0x00fa) && 
              disable_when(ourMove() && word(0x386ec) > 0x0103) &&
              location(0x01fe) && entrance(0x008b) && prev(word(0x388b0)) > 0 && trigger_when(word(0x388b0) == 0) // Triggers when the boss goes to 0 HP
              && (always_false() || never(word(0x8400) < 0x01fe)) // Resets when out of fight
)

achievement(
    title="You Weren’t Inept but Got Swept by the Adepts", points = 10, type="missable",
    description="Defeat the Hydros Statue using only psynergy skills",
    trigger = saveProtection() && 
              disable_when(ourMove() && word(0x386ec) < 0x0003) && // Pauses when anything other that a psynergy is used
              disable_when(ourMove() && word(0x386ec) > 0x0091) &&              
              location(0x01fe) && entrance(0x009e) && prev(word(0x388b0)) > 0 && trigger_when(word(0x388b0) == 0) // Triggers when the boss goes to 0 HP
              && (always_false() || never(word(0x8400) < 0x01fe)) // Resets when out of fight
)

achievement(
    title="Djinnis Will Fight While We Recover from the Heat", points = 10, type="missable",
    description="Defeat the Manticore using only Djinn attacks and Summons. You must start the fight with every Djinn Set",
    trigger = saveProtection() && 
              disable_when(ourMove() && word(0x386ec) < 0x012c) && // Pauses when anything but Djinns and Summons is used
              disable_when(ourMove() && word(0x386ec) > 0x019c) &&
              location(0x01fe) && entrance(0x00aa) && prev(word(0x388b0)) > 0 && trigger_when(word(0x388b0) == 0) // Triggers when the boss goes to 0 HP
              && (always_false() || never(word(0x8400) < 0x01fe)) // Resets when out of fight
)

achievement(
    title="Let's Mix It up for Fun", points = 10, type="missable",
    description="Defeat the Kraken using after entering the fight as Apprentice, Brute, Pilgrim or Swordsman classes, or any of their evolved variations",
    trigger = never(word(0x8400) != 0x6f && word(0x8400) < 0x01fe) && // Resets when out of fight and not in the oarsemen room
              ((saveProtection() &&              
               tally(4, 
               once(prev(location(0x006d)) && location(0x01fe) && byte(0x8629) >= 0x46 && byte(0x8629) <= 0x4a), // Isaac in Apprentice line
               once(prev(location(0x006d)) && location(0x01fe) && byte(0x8629) >= 0xa0 && byte(0x8629) <= 0xa5), // Isaac in Brute line
               once(prev(location(0x006d)) && location(0x01fe) && byte(0x8629) >= 0x28 && byte(0x8629) <= 0x2c), // Isaac in Swordsman (Venus) line
               once(prev(location(0x006d)) && location(0x01fe) && byte(0x8775) >= 0xa0 && byte(0x8775) <= 0xa5), // Garet in Brute line
               once(prev(location(0x006d)) && location(0x01fe) && byte(0x8775) >= 0x32 && byte(0x8775) <= 0x36), // Garet in Swordsman (Mars) line
               once(prev(location(0x006d)) && location(0x01fe) && byte(0x88c1) >= 0x8c && byte(0x88c1) <= 0x90), // Ivan in Pilgrim (Jupiter) line
               once(prev(location(0x006d)) && location(0x01fe) && byte(0x8a0d) >= 0x82 && byte(0x8a0d) <= 0x86)  // Mia in Pilgrim (Mercury) line
               ) &&  
              location(0x01fe) && entrance(0x00d5) && prev(word(0x388b0)) > 0 && trigger_when(word(0x388b0) == 0)) || // Triggers when the boss goes to 0 HP
              (word(0x8400) == 0x6f && bit2(0x8165) == 1 && bit3(0x008165) == 0  && trigger_when(always_false())))
)

achievement(
    title="A Dragon Huh? I Bet WE Can Beat You Without Our Mythical Beasts!", points = 25, type="missable",
    description="Defeat the final boss without using Summons",
    trigger = saveProtection() && 
              disable_when(ourMove() && word(0x386ec) >= 0x017c && word(0x386ec) <= 0x019c, until=word(0x8400) < 0x01fe) && // Pauses when Summons are used                
              location(0x01fe) && entrance(0x015b) && prev(word(0x388b0)) > 0 && trigger_when(word(0x388b0) == 0) // Triggers when Tret goes to 0 HP
)

achievement(
    title="We Won't Unleash Them on an Old Man", points = 25, type="missable",
    description="Defeat Deadbeard without using Summons",
    trigger = saveProtection() && 
              never(word(0x8400) < 0x01fe) && // Resets when out of fight
              disable_when(ourMove() && word(0x386ec) >= 0x017c && word(0x386ec) <= 0x019c, until=word(0x8400) < 0x01fe) && // Pauses when Summons are used         
              location(0x01fe) && entrance(0x012e) && prev(word(0x388b0)) > 0 && trigger_when(word(0x388b0) == 0) // Triggers when Tret goes to 0 HP
)

achievement(
    title="For an Undead Pirate, You Fight Pretty Ordinary", points = 25, type="missable",
    description="Defeat Deadbeard without letting him cast any psynergy spell. Try to seal his psynergy with Luff or the Bind psynergy!",
    trigger = saveProtection() && 
              // Pauses when Deadbeard uses one of his moves
              disable_when(theirMove() && word(0x386ec) == 0x20) && // Freeze Prism
              disable_when(theirMove() && word(0x386ec) == 0x7f) && // Break
              disable_when(theirMove() && word(0x386ec) == 0x66) && // Impact
              disable_when(theirMove() && word(0x386ec) == 0x6e) && // Ward
              disable_when(theirMove() && word(0x386ec) == 0x32) && // Inferno
              disable_when(theirMove() && word(0x386ec) == 0x6a) && // Guard
              disable_when(theirMove() && word(0x386ec) == 0x4a) && // Spark Plasma
              location(0x01fe) && entrance(0x012e) && prev(word(0x388b0)) > 0 && trigger_when(word(0x388b0) == 0) // Triggers when the boss goes to 0 HP
              && (always_false() || never(word(0x8400) < 0x01fe)) // Resets when out of fight
)

// SUBSET ACHIEVEMENTS

luckyFountainItems = [
    ["Assassin Blade", 0x17, "Mortal Danger"],
    ["Earth Shield", 0x7c, "Healing Aegis"],
    ["Spirit Armor", 0x51, "Flawless Resistance"],
    ["Adept's Helm", 0x98, "Psynergy Antenna"],
    ["Burning Axe", 0x25, "Broiler"],
    ["Cocktail Dress", 0x6c, "Psynergy Wrapping"],
    ["Glittering Tiara", 0xab, "Accessorized Lucidity"],
    ["Grievous Mace", 0x30, "Terra Striker"],
    ["Guardian Armlet", 0x8e, "Defensive Gloves"],
    ["Battle Gloves", 0x85, "Offensive Gloves"],
    ["Kimono", 0x61, "Fireproof Mobility"],
    ["Ninja Hood", 0xa0, "Fast and Silent"],
]

for luckyFountainItem in luckyFountainItems{
    achievement(
        title = luckyFountainItem[2], points = 5, set=achievementsetluckoftheadepts,
        description = "Win the " + luckyFountainItem[0] + " at the Tolbi Spring",    
        trigger = saveProtection() && location(0x00bd) && prev(word(0x007E30)) == 0x03 && prev(word(0x007e2c)) == luckyFountainItem[1] && word(0x007e2c) == 0x01 && word(0x007E30) == luckyFountainItem[1]       
    )
}

luckyWheelsItems = [
    [0x00fa, "Mythril Shirt", "If I Ever Loose the Star Bag I Can Use This Instead"],
    [0x00fb, "Silk Shirt", "Silk Is Way Bulkier than Cotton, for Sure!"],
    [0x00fc, "Running Shirt", "Why Is It Already All Sweaty?"],
    [0x0100, "Hyper Boots", "Now We Can Kick Them Under the Belt"],
    [0x0101, "Quick Boots", "The Sprinter Gear"],
    [0x0102, "Fur Boots", "Waterproof Footwear"],
    [0x0106, "Adept Ring", "Portable Psynergy Tank"],
    [0x0107, "War Ring", "A Ring to Bash Them All"],
    [0x0108, "Sleep Ring", "A Lullaby at My Fingertips"]
]

for luckyWheelsItem in luckyWheelsItems{
    achievement(
        title = luckyWheelsItem[2], points = 5, set=achievementsetluckoftheadepts,
        description = "Win the " + luckyWheelsItem[1] + " at the Lucky Wheels in Tolbi",    
        trigger = saveProtection() && location(0x0089) && prev(word(0x7e7c)) == 0xffff && word(0x7e7c) == luckyWheelsItem[0]
    )
}

function monsterDroppedItemTrigger(monsterId, itemId){
    monsterMatch = always_false()
    dropTrigger = always_false()
    for index in range(0, 6)
    {
        monsterMatch = monsterMatch || byte(0x389a0 + 332 * index) == monsterId
    }
    for index in range(0, 3)
    {
        dropTrigger = dropTrigger || trigger_when(prev(word(0x38588 + index * 2)) == 0 && word(0x38588 + index * 2) == itemId) 
    }
    return saveProtection() && location(0x01fe) && monsterMatch && dropTrigger  
} 

for rareDrop in rareDrops{
    achievement(
        title = rareDrop[4], points = 10, set=achievementsetluckoftheadepts,
        description = "Collect the " + rareDrop[1] + " from a " + rareDrop[3],    
        trigger = monsterDroppedItemTrigger(rareDrop[2], rareDrop[0])
    )
}
