//
//  main.swift
//  ColosseumToolCL
//
//  Created by The Steez on 27/08/2018.
//
//

import Foundation

ToolProcess.loadISO(exitOnFailure: true)

//let file = XGFiles.nameAndFsysName("M3_shrine_1F.scd", "M3_shrine_1F")
//let script = XGScript(file: file)
//script.println()

let saveFile = XGSaveManager(file: .nameAndFolder("01-GC6E-pokemon_colosseum.gci", .SaveFiles), saveType: .gciSaveData)
guard let slot = saveFile.latestSaveSlot else {
	print("no save slot")
	exit(EXIT_FAILURE)
}

for i in 0 ..< 6 {
	let pokemon = slot.readPokemon(slot: .battleMode(partyIndex: 0, index: i))
	pokemon.species.name.println()
	let box = XGSave.XGSavePokemonSlot.pc(box: 1, index: 16 + i)
	slot.writePokemon(pokemon, to: box)
}

saveFile.save()




