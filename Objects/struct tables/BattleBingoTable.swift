//
//  BattleBingoStruct.swift
//  GoD Tool
//
//  Created by Stars Momodu on 18/03/2021.
//

import Foundation

let mysteryPanelsStruct = GoDStruct(name: "Mystery Panel", format: [
	.byte(name: "Panel Type", description: "", type: .battleBingoMysteryPanelType),
	.byte(name: "Position Index", description: "Which position on the board this panel is inserted between the pokemon", type: .uint)
])

let bingoPokemonStruct = GoDStruct(name: "Battle Bingo Pokemon", format: [
	.byte(name: "Type Slot", description: "Which of the species' two types the panel shows (getPanelType)", type: .uint),
	.byte(name: "Use Secondary Ability", description: "Where the pokemon has its first ability slot or second", type: .bool),
	.byte(name: "Nature", description: "The pokemon's nature", type: .natureID),
	.byte(name: "Gender", description: "The pokemon's gender", type: .genderID),
	.short(name: "Species", description: "The pokemon species", type: .pokemonID),
	.short(name: "Move", description: "The one move the pokemon will know", type: .moveID),
	// One u16, not two bytes: getPanelHoseiKind reads (v >> 12) & 0xF and
	// getPanelHoseiVal reads v & 0xFF. Splitting it into bytes reported the
	// 0x2246 row as EV stat 0x22.
	.bitMask(name: "EV Bonus", description: "An EV the panel awards; 0 for none", length: .short, values: [
		(name: "EV Stat", type: .uint, numberOfBits: 4, firstBitIndexLittleEndian: 12, mod: nil, div: nil, scale: nil),
		(name: "Unknown Bits", type: .uint, numberOfBits: 4, firstBitIndexLittleEndian: 8, mod: nil, div: nil, scale: nil),
		(name: "EV Amount", type: .uint, numberOfBits: 8, firstBitIndexLittleEndian: 0, mod: nil, div: nil, scale: nil),
	]),
])

let battleBingoCardStruct = GoDStruct(name: "Battle Bingo Card", format: [
	.byte(name: "Index", description: "", type: .uint),
	.byte(name: "Difficulty", description: "", type: .uint),
	.byte(name: "Sub index", description: "Index within difficulty level", type: .uint),
	.byte(name: "Pokemon Level", description: "All pokemon will be set to this level for this card", type: .uint),
	.byte(name: "Unknown 1", description: "Unread; 2 on every card", type: .uintHex),
	.byte(name: "Master Ball Count", description: "Master Balls the card starts with (getBall)", type: .uint),
	.byte(name: "Pokemon Count", description: "Number of Pokemon on Card, including starter. Unread; the game assumes 14", type: .uint),
	.byte(name: "Myster Panel Count", description: "Number of Mystery Panels on card", type: .uint),
	.word(name: "Name ID", description: "Msg ID of card's name", type: .msgID(file: .typeAndFsysName(.msg, "D4_tower_1F_2"))),
	.word(name: "Description", description: "Msg ID of description for card", type: .msgID(file: .typeAndFsysName(.msg, "D4_tower_1F_2"))),
	.array(name: "Rewards", description: "The number of coupons for each number of bingo lines completed", property: .short(name: "Reward", description: "", type: .uint), count: 10),
	.subStruct(name: "Starting Pokemon", description: "", property: bingoPokemonStruct),
	.array(name: "Panel Pokemon", description: "Data for each pokemon available on the card in order of position", property: .subStruct(name: "Panel Pokemon", description: "", property: bingoPokemonStruct), count: 13),
	.array(name: "Mystery Panels", description: "The locations for each type of mystery panel", property: .subStruct(name: "Mystery Panel", description: "", property: mysteryPanelsStruct), count: 3)
])

var battleBingoTable = CommonStructTable(index: 0, properties: battleBingoCardStruct)

