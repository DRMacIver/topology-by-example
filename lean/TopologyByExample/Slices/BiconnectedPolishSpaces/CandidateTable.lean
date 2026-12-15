/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Slices.Sparse
public import TopologyByExample.Generated.StudyTheory

/-!
Generated candidate coverage for an encoded Boolean theory. Clause satisfaction
is an assumption; this file does not assert topological realizability.

The generator was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Generated expressions and proof tables are not manually line-wrapped.
set_option linter.style.longLine false
-- Exhaustive finite tables and case proofs can exceed the hand-written declaration limit.
set_option linter.longDeclaration false
-- Per-command style linters for hand-written source are a large share of this module's cost.
set_option linter.dupNamespace false
set_option linter.unnecessarySeqFocus false
set_option linter.style.docString false
set_option linter.style.nameCheck false
set_option linter.internalConstructors false
set_option linter.tacticAnalysis false
set_option linter.overlappingInstances false
set_option linter.concreteInstances false
set_option linter.unusedDecidableInType false
set_option linter.unusedFintypeInType false
set_option linter.style.whitespace false
open TopologyByExample.Slices TopologyByExample.Slices.Sparse
set_option maxRecDepth 20000
set_option maxErrors 1
public section
namespace TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates
@[expose] section
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The natural-number encoding of each candidate, with the first coordinate as bit zero. -/
def rowValue (i : Fin 125) : Nat := (if i.val < 62 then (if i.val < 31 then (if i.val < 15 then (if i.val < 7 then (if i.val < 3 then (if i.val < 1 then 0 else (if i.val < 2 then 1024 else 3072)) else (if i.val < 5 then (if i.val < 4 then 512 else 1536) else (if i.val < 6 then 3584 else 256))) else (if i.val < 11 then (if i.val < 9 then (if i.val < 8 then 1280 else 768) else (if i.val < 10 then 128 else 640)) else (if i.val < 13 then (if i.val < 12 then 384 else 896) else (if i.val < 14 then 192 else 704)))) else (if i.val < 23 then (if i.val < 19 then (if i.val < 17 then (if i.val < 16 then 448 else 960) else (if i.val < 18 then 992 else 16)) else (if i.val < 21 then (if i.val < 20 then 1040 else 3088) else (if i.val < 22 then 528 else 1552))) else (if i.val < 27 then (if i.val < 25 then (if i.val < 24 then 3600 else 272) else (if i.val < 26 then 1296 else 784)) else (if i.val < 29 then (if i.val < 28 then 144 else 656) else (if i.val < 30 then 400 else 912))))) else (if i.val < 46 then (if i.val < 38 then (if i.val < 34 then (if i.val < 32 then 208 else (if i.val < 33 then 720 else 464)) else (if i.val < 36 then (if i.val < 35 then 976 else 1008) else (if i.val < 37 then 24 else 1048))) else (if i.val < 42 then (if i.val < 40 then (if i.val < 39 then 3096 else 536) else (if i.val < 41 then 1560 else 3608)) else (if i.val < 44 then (if i.val < 43 then 280 else 1304) else (if i.val < 45 then 792 else 152)))) else (if i.val < 54 then (if i.val < 50 then (if i.val < 48 then (if i.val < 47 then 664 else 408) else (if i.val < 49 then 920 else 216)) else (if i.val < 52 then (if i.val < 51 then 728 else 472) else (if i.val < 53 then 984 else 1016))) else (if i.val < 58 then (if i.val < 56 then (if i.val < 55 then 28 else 1052) else (if i.val < 57 then 3100 else 540)) else (if i.val < 60 then (if i.val < 59 then 1564 else 3612) else (if i.val < 61 then 284 else 1308)))))) else (if i.val < 93 then (if i.val < 77 then (if i.val < 69 then (if i.val < 65 then (if i.val < 63 then 796 else (if i.val < 64 then 156 else 668)) else (if i.val < 67 then (if i.val < 66 then 412 else 924) else (if i.val < 68 then 220 else 732))) else (if i.val < 73 then (if i.val < 71 then (if i.val < 70 then 476 else 988) else (if i.val < 72 then 1020 else 30)) else (if i.val < 75 then (if i.val < 74 then 1054 else 3102) else (if i.val < 76 then 542 else 1566)))) else (if i.val < 85 then (if i.val < 81 then (if i.val < 79 then (if i.val < 78 then 3614 else 286) else (if i.val < 80 then 1310 else 798)) else (if i.val < 83 then (if i.val < 82 then 158 else 670) else (if i.val < 84 then 414 else 926))) else (if i.val < 89 then (if i.val < 87 then (if i.val < 86 then 222 else 734) else (if i.val < 88 then 478 else 990)) else (if i.val < 91 then (if i.val < 90 then 1022 else 513) else (if i.val < 92 then 769 else 641))))) else (if i.val < 109 then (if i.val < 101 then (if i.val < 97 then (if i.val < 95 then (if i.val < 94 then 897 else 705) else (if i.val < 96 then 961 else 993)) else (if i.val < 99 then (if i.val < 98 then 529 else 785) else (if i.val < 100 then 657 else 913))) else (if i.val < 105 then (if i.val < 103 then (if i.val < 102 then 721 else 977) else (if i.val < 104 then 1009 else 537)) else (if i.val < 107 then (if i.val < 106 then 793 else 665) else (if i.val < 108 then 921 else 729)))) else (if i.val < 117 then (if i.val < 113 then (if i.val < 111 then (if i.val < 110 then 985 else 1017) else (if i.val < 112 then 541 else 797)) else (if i.val < 115 then (if i.val < 114 then 669 else 925) else (if i.val < 116 then 733 else 989))) else (if i.val < 121 then (if i.val < 119 then (if i.val < 118 then 1021 else 543) else (if i.val < 120 then 799 else 671)) else (if i.val < 123 then (if i.val < 122 then 927 else 735) else (if i.val < 124 then 991 else 1023)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The finite table of candidate assignments to the projected study coordinates. -/
def candidates (i : Fin 125) (j : Fin 12) : Bool := (rowValue i).testBit j.val
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The inclusion of the ordered study coordinates into the full Boolean theory. -/
def projection (i : Fin 12) : Fin 307 := (if i.val < 6 then (if i.val < 3 then (if i.val < 1 then ⟨121, of_decide_eq_true rfl⟩ else (if i.val < 2 then ⟨82, of_decide_eq_true rfl⟩ else ⟨98, of_decide_eq_true rfl⟩)) else (if i.val < 4 then ⟨59, of_decide_eq_true rfl⟩ else (if i.val < 5 then ⟨295, of_decide_eq_true rfl⟩ else ⟨220, of_decide_eq_true rfl⟩))) else (if i.val < 9 then (if i.val < 7 then ⟨100, of_decide_eq_true rfl⟩ else (if i.val < 8 then ⟨62, of_decide_eq_true rfl⟩ else ⟨2, of_decide_eq_true rfl⟩)) else (if i.val < 10 then ⟨133, of_decide_eq_true rfl⟩ else (if i.val < 11 then ⟨134, of_decide_eq_true rfl⟩ else ⟨58, of_decide_eq_true rfl⟩))))
end
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The clauses of the encoded Boolean theory, indexed in certificate order. -/
@[expose]
noncomputable def clauses (i : Fin 2889) : List (Literal 307) := if h : i.val < 2885 then TopologyByExample.Generated.StudyTheory.clauses ⟨i.val, h⟩ else (if i.val < 2887 then (if i.val < 2886 then [(⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2888 then [(⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, true)]))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The complete SAT projection certificate, in preorder. -/
noncomputable def cert1 : Certificate 307 125 2889 :=
  packed_tree% 1021 298 [
    0x101d0038a010190024a010150009600c6d003560153100492015250047e004f90009e011d9000a20124d001fe010010024e006e5002ea006dd000ba006ad002ee006a90009a01249000be006f10036a003bd0045a003b90034a0190d0043a019090041e01905003c2018fd0033e006e90032a018f90032e018f1002da000220185d00352017a5002ae00ffd001c600c69003960179900436017950034e017a100292018ed00296012450031e018e90020a01059003a6000ce010550035a00fd9004b600fd50049a00fd10048e00fcd001b200fc90010600161000360015d00032001550002e001590002600fc50002a00c65001aa018e100142006c10036e00c75000c200675002d60067100146004990046600495003fe0066d0008a006690005602d19000b601aed000c60073100306002ed004ba002e9000ca02d1500062,
    0xe600665004b2004410013e004310005e0043d000760006e0024500082009950007a00989002120098500206009610010201f3d000fe01ccd0038601c9d001de00092009a50010a006ed0033202d1d003a20254900462025450044e025410044a025390039200ef90019a025350018e02531000460252d00006014e100252014d900242024390023a023e10042e023d90013a022ed001c201cd50040a0109500486006d5001be022010043201e01003d20218d003ca01dfd0001602185003c60207900116020010042a01ffd0042201e190039a01df1002de01da90034601cfd0033601ce90017201c81001ca01c7d0012e01c190031a018dd0041a018d9002ce01c15002d201a19003b201089001b60107d004020015a00b1d00126010710012a01a15001ba01a0500342015150008e015090023e015190024601021003da,
    0x4a6003620000e0035e003ea00322003120030e0046e0045e003e2003aa002be002ba002b6002a20028e0029a0028a0027e0027a00276000da0026e00256002360022a001fa0022e0023d0004e0137d0004a00416000a60005a004be00222001860010e004450007e000860037a00326002aa001ee001ea001da0003a00fe5001f6001a200196001820017e001760016e001620015e0015600202003020033a002f600136001220011e00316000f20014e0011a000de000d6000d2004760045600781002f2001f2002e20025a0026a002660016a000b20043e0029e002860028200232000ae000420001e000520006a00272004960003e00271003820021e0042602d21002e601e690039e01e2d0041201ded000e201de90001a012390020e006d90036601221002620089d0022600899004a2004ed000f6004710011201219,
    0x138001200000a000f0000d80000a0014a001ae00216000fa008c10049e00ef1000ee00ca100915000c0000b80000a01035000bc000b40000a001ae00216001a6000b00009c0000a01035000a8000900000a001ae00216000fa008c10049e0091500078000700000a00030000280000a0049e01035000740006c0000a0002c000240000a0049e001ae00216001a600068000540000a000200000c0000a0049e0103500060000480000a00018000000000a0049e001ae00216000fa000ee0014a0018a0019201a750015200132001ce001e2001e60037200482003fa0030a0040e000ea00012000660021a02c71004ca023fd001d60017a02bb1004c6004c2004ae004aa004720046a0019e004420025e003e6003de0047a003d6003be003ce003f6003f2002c6002c200002003b60037600406003ae0038e0037e003ee002b2,
    0xee00ca100915001ac001a80000a001a6001a4001a00000a000fa008c10049e00915001900018c0000a00174001700000a0049e001a600188001840000a0016c001680000a0049e000fa000ee0014a0018a00192023c90021600152002e10072d00b3500efd00160001580000a00118001100000a0014a010350015c001540000a001140010c0000a0014a001ae00216008c10049e00ef1000ee00ca1000d0000c80000a01035000cc000c40000a001ae00216008c10049e00088000800000a00040000380000a0049e01035000840007c0000a0003c000340000a0049e001ae00216000ee0014a0018a00f0d000aa00f050045200f01000fa001a60091500150001480000a00108001000000a0014a010350014c001440000a00104000fc0000a0014a001ae00216001a6001400012c0000a000f8000e40000a0014a01035,
    0x132001ce001e2001e600192000fa003f90006d007710068101b21022590263d00fa100d49001f0001d40014a008c10049e00ef1000ee00ca1001b8008c10049e0019c001800049e000ee0014a0018a00152002e10072d00b35001640011c0014a008c10049e00ef1000ee00ca1000d4008c10049e0008c000440049e000ee0014a0018a01a750015200132001ce001e2001e601e990021600f050045200f01000fa01e8d0019201e89000aa01e850000a001a600d4900efd001ec001e80000a001d0001cc0000a0014a008c10049e00ef1000ee00ca1001b4001b00000a008c10049e00198001940000a0017c001780000a0049e000ee0014a0018a00f0d000aa00f050045200f01000fa001a600915001e4001e00000a001c8001c40000a0014a001a6001dc001d80000a001c0001bc0000a0014a000fa008c10049e00ef1,
    0xf0101295002e10072d00b3500fa10000d000150103502015006810013c000f40014a008c10049e00ef1000ee00ca1000ac008c10049e000640001c0049e000ee0014a0018a0040e000ea0127500482001ae003fa0021600045026350206d00134000ec0014a004520068100130000e80014a0040e000ea008c10049e00ef1000ee00ca10206d000a4008c10049e0005c000140049e000ee0045200681000a0008c10049e00058000100049e000ee0040e000ea0014a0018a004820001201035020210206d00128000e00014a00452004820068100124000dc0014a0040e000ea008c10049e00ef1000ee00ca1020210206d00098008c10049e00050000080049e000ee00452004820068100094008c10049e0004c000040049e000ee0040e000ea0014a0018a001ae002160000a01a7500152012a50030a00372012a1001a6,
    0x7b10012500d750138500421019b500265002d900095003c10041100249000b900221005c9002fd003590036100385003c500649007290074100745000a9004c50077d0078900685007c1007f90082500a8d00895008c900aa100ab900b0500be500c7900c8500769002e500d6d00d8900db500e3500e8100e8d006bd00f1900f890017d010ed0116d01189011bd011c1012350067d009cd00edd013310078d0027d005a9006d1013bd014f1013a5014c90156d016950080d016dd016f10170501769017b101781018290187501881018950191101afd01b0d01b1501b3501bc101c3901d1101dbd0003501dc901e7d0186d01d1501f2901f8d02089021210076d0213d00009018ad018b5019150191901e6102179021b1019d10220d02229023ed0247502529025c1025fd026e5026ed02751019cd01285]
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked : Certificate.checkMask projection candidates clauses 0 0 cert1 = true := by
  decide +kernel
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem coverage (r : Row 307) (h : ∀ i, Satisfies (clauses i) r) :
    ∃ j, (fun i ↦ r (projection i)) = candidates j :=
  Certificate.coversMask projection candidates clauses cert1 checked r h
end TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates
