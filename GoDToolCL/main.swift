//
//  main.swift
//  XGCommandLineTools
//
//  Created by StarsMmd on 13/11/2015.
//  Copyright © 2015 StarsMmd. All rights reserved.
//
//

import Foundation

ToolProcess.loadISO(exitOnFailure: true)

let i = XGASM.loadImmediateShifted32bit(register: .r3, value: 0x8044)

print(i.0, i.0.code.hex(), i.1, i.1.code.hex())

//struct StatList: Encodable {
//	let hp: Int
//	let attack: Int
//	let defense: Int
//	let specialAttack: Int
//	let specialDefense: Int
//	let speed: Int
//}
//
//struct Trainer: Encodable {
//	struct Pokemon: Encodable {
//		let species: String
//		let item: String
//		let EVs: StatList
//		let IVs: StatList
//		let moves: [String]
//		let purifiedMoves: [String]?
//		let ability: String
//		let level: Int
//		let shadowBoostLevel: Int?
//		let gender: String
//		let nature: String
//		let happiness: Int
//
//		init(pokemon: XGTrainerPokemon) {
//			self.species = pokemon.species.name.unformattedString
//			self.item = pokemon.item.name.unformattedString
//			self.EVs = .init(hp: pokemon.EVs[0], attack: pokemon.EVs[1], defense: pokemon.EVs[2], specialAttack: pokemon.EVs[3], specialDefense: pokemon.EVs[4], speed: pokemon.EVs[5])
//
//			self.level = pokemon.level
//			self.happiness = pokemon.happiness
//
//			if pokemon.isShadowPokemon {
//				self.IVs = .init(hp: -1, attack: -1, defense: -1, specialAttack: -1, specialDefense: -1, speed: -1)
//				self.ability = pokemon.species.stats.ability2.index == 0 ? pokemon.species.ability1 : pokemon.species.ability1 +  "|" + pokemon.species.ability2
//				self.shadowBoostLevel = pokemon.shadowBoostLevel
//				self.purifiedMoves = pokemon.moves.map(\.name).map(\.unformattedString)
//
//				var moveset = [String]()
//				for i in 0 ... 3 {
//					if pokemon.shadowMoves[i].index > 0 {
//						moveset.append(pokemon.shadowMoves[i].name.unformattedString)
//					} else {
//						moveset.append(pokemon.moves[i].name.unformattedString)
//					}
//				}
//				self.moves = moveset
//				switch pokemon.species.stats.genderRatio {
//				case .genderless: self.gender = XGGenders.genderless.string
//				case .maleOnly: self.gender = XGGenders.male.string
//				case .femaleOnly: self.gender = XGGenders.female.string
//				default: self.gender = "RANDOM"
//				}
//				self.nature = "RANDOM"
//
//			} else {
//				self.IVs = .init(hp: pokemon.IVs[0], attack: pokemon.IVs[1], defense: pokemon.IVs[2], specialAttack: pokemon.IVs[3], specialDefense: pokemon.IVs[4], speed: pokemon.IVs[5])
//				self.ability = pokemon.ability == 0 ? pokemon.species.ability1 : pokemon.species.ability2
//				self.shadowBoostLevel = nil
//				self.moves = pokemon.moves.map(\.name).map(\.unformattedString)
//				self.purifiedMoves = nil
//				self.gender = pokemon.gender.string
//				self.nature = pokemon.nature.string
//			}
//		}
//	}
//	let name: String
//	let location: String
//	let pokemon: [Pokemon]
//
//	init(trainer: XGTrainer) {
//		self.name = trainer.trainerClass.name.unformattedString + " " + trainer.name.unformattedString
//		self.location = trainer.locationString
//		self.pokemon = trainer.pokemon.filter(\.isSet).map(\.data).map { Pokemon(pokemon: $0) }
//	}
//}
//
//[XGDecks.DeckStory, XGDecks.DeckColosseum, XGDecks.DeckHundred, XGDecks.DeckVirtual, XGDecks.DeckImasugu]
//	.flatMap((\.allTrainers))
//	.map { Trainer(trainer: $0) }
//	.writeJSON(to: .nameAndFolder("XD Trainers Dump.json", .Documents))

//// Access PC from anywhere with button press
//// WIP
//func accessPCAnywhere(activator buttonCombination: [ControllerButtons]) {
//	guard !buttonCombination.isEmpty, let freeSpace = XGAssembly.ASMfreeSpaceRAMPointer() else {
//		return
//	}
//	let buttonMask = buttonCombination.mask
//
//	let processEventsInjectionOffset: Int = {
//		switch region {
//		case .US: return 0x80
//		case .EU: return 0x80
//		case .JP: return 0x80
//		default: return -1
//		}
//	}()
//	let runScriptAddress: Int = {
//		switch region {
//		case .US: return 0x80
//		case .EU: return 0x80
//		case .JP: return 0x80
//		default: return -1
//		}
//	}()
//	let gsGetInput: Int = {
//		switch region {
//		case .US: return 0x80
//		case .EU: return 0x80
//		case .JP: return 0x80
//		default: return -1
//		}
//	}()
//	let getCurrentRoomID: Int = {
//		switch region {
//		case .US: return 0x80
//		case .EU: return 0x80
//		case .JP: return 0x80
//		default: return -1
//		}
//	}()
//
//	let lastWarpPointAddress: UInt32 = {
//		switch region {
//		case .US: return 0x80
//		case .EU: return 0x80
//		case .JP: return 0x80
//		default: return 0x0
//		}
//	}()
//
//	let loadLastWarpPointInstructions = XGASM.loadImmediateShifted32bit(register: .r5, value: lastWarpPointAddress)
//
//	XGAssembly.replaceRamASM(RAMOffset: processEventsInjectionOffset, newASM: [.b(freeSpace)])
//	XGAssembly.replaceRamASM(RAMOffset: freeSpace, newASM: [
//
//		.bl(gsGetInput),
//		.cmpwi(.r3, buttonMask),
//		.bne_l("pc end"),
//
//		.label("warp to pc"),
//		.bl(getCurrentRoomID),
//		.mr(.r4, .r3),
//		// get most recent warp point
//		loadLastWarpPointInstructions.0,
//		loadLastWarpPointInstructions.1,
//		.lwz(.r5, .r5, 0xc),
//		.li(.r6, 0),
//		.li(.r7, 0),
//		.lis(.r3, 0x596),
//		.addi(.r3, .r3, 13),
//		.bl(runScriptAddress),
//
//		.label("pc end"),
//		.b(processEventsInjectionOffset + 4)
//	])
//
//}


//XGUtility.extractAllFiles(decode: false)
//loadAllStrings(refresh: true)
//
//var msgIDs = [Int]()
//allStringTables.forEach { table in
//	table.stringIDs.forEach {
//		msgIDs.addUnique($0)
//	}
//}
//msgIDs.sort()
//var ranges = [
//	(0, msgIDs[0])
//]
//for index in 0 ..< msgIDs.count - 1 {
//	let currentId = msgIDs[index]
//	let nextId = msgIDs[index + 1]
//	let difference = nextId - currentId
//	if difference > 1 {
//		ranges.append((currentId + 1, nextId - 1))
//	}
//}
//ranges.append((msgIDs[msgIDs.count - 1], 0xFFFF))
//ranges.forEach { (min, max) in
//	print("\(min.hexString()) - \(max.hexString())")
//}






//var ids = [Int]()
//XGISO.current.allFileNames.forEach { filename in
//	guard filename.contains(".fsys") else { return }
//	let file = XGFiles.fsys(filename.replacingOccurrences(of: ".fsys", with: ""))
//	let fsys = file.fsysData
//	fsys.identifiers.forEach { id in
//		ids.addUnique(id >> 16)
//	}
//}
//ids.sort()
//var ranges = [
//	(0, ids[0])
//]
//for index in 0 ..< ids.count - 1 {
//	let currentId = ids[index]
//	let nextId = ids[index + 1]
//	let difference = nextId - currentId
//	if difference > 1 {
//		ranges.append((currentId + 1, nextId - 1))
//	}
//}
//ranges.append((ids[ids.count - 1], 0xFFFF))
//ranges.forEach { (min, max) in
//	print("\(min.hexString()) - \(max.hexString())")
//}

//XGUtility.getMewTutorTemplateMoves().forEach { moveset in
//	moveset.map(\.string).joined(separator: ", ").println()
//}
//
//XGUtility.getMewTutorFillMoves().forEach { (move, flags) in
//	printg("\(move.name.string) (\(flags.string))")
//}

//XGDecks.DeckDarkPokemon.allActivePokemon.forEach { mon in
//	print(mon.species.name.string, mon.shadowAggression)
//}

//for folder in XGFolders.ISOExport("").subfolders.sorted(by: { $0.name < $1.name }) where folder.name.contains("pkx") {
//	for file in folder.files where file.fileType == .pkx {
//		print("\n" + file.fileName)
//		let data = file.data!
//		let animationsMetaDataOffset = 0x84
//		let sizeOfEntry = 0xD0
//		let animationIDOffset = 0x90
//		let entryCount = 17
//		for i in 0 ..< entryCount {
//			let animationOffset = animationsMetaDataOffset + (i * sizeOfEntry) + animationIDOffset
//			let id = data.get4BytesAtOffset(animationOffset)
//			print("entry: \(i) = \(id)")
//		}
//	}
//}
