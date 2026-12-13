/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Slices.Sparse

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
namespace TopologyByExample.Slices.WeakSeparation.Candidates
@[expose] section
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The natural-number encoding of each candidate, with the first coordinate as bit zero. -/
def rowValue (i : Fin 249) : Nat := (if i.val < 124 then (if i.val < 62 then (if i.val < 31 then (if i.val < 15 then (if i.val < 7 then (if i.val < 3 then (if i.val < 1 then 0 else (if i.val < 2 then 16384 else 17408)) else (if i.val < 5 then (if i.val < 4 then 19456 else 23552) else (if i.val < 6 then 512 else 16896))) else (if i.val < 11 then (if i.val < 9 then (if i.val < 8 then 17920 else 19968) else (if i.val < 10 then 24064 else 256)) else (if i.val < 13 then (if i.val < 12 then 16640 else 17664) else (if i.val < 14 then 19712 else 23808)))) else (if i.val < 23 then (if i.val < 19 then (if i.val < 17 then (if i.val < 16 then 768 else 17152) else (if i.val < 18 then 18176 else 20224)) else (if i.val < 21 then (if i.val < 20 then 24320 else 640) else (if i.val < 22 then 17024 else 24448))) else (if i.val < 27 then (if i.val < 25 then (if i.val < 24 then 64 else 16448) else (if i.val < 26 then 17472 else 19520)) else (if i.val < 29 then (if i.val < 28 then 23616 else 576) else (if i.val < 30 then 16960 else 17984))))) else (if i.val < 46 then (if i.val < 38 then (if i.val < 34 then (if i.val < 32 then 20032 else (if i.val < 33 then 24128 else 320)) else (if i.val < 36 then (if i.val < 35 then 16704 else 17728) else (if i.val < 37 then 19776 else 23872))) else (if i.val < 42 then (if i.val < 40 then (if i.val < 39 then 832 else 17216) else (if i.val < 41 then 18240 else 20288)) else (if i.val < 44 then (if i.val < 43 then 24384 else 704) else (if i.val < 45 then 17088 else 96)))) else (if i.val < 54 then (if i.val < 50 then (if i.val < 48 then (if i.val < 47 then 16480 else 17504) else (if i.val < 49 then 19552 else 23648)) else (if i.val < 52 then (if i.val < 51 then 608 else 16992) else (if i.val < 53 then 18016 else 20064))) else (if i.val < 58 then (if i.val < 56 then (if i.val < 55 then 24160 else 352) else (if i.val < 57 then 16736 else 17760)) else (if i.val < 60 then (if i.val < 59 then 19808 else 23904) else (if i.val < 61 then 864 else 17248)))))) else (if i.val < 93 then (if i.val < 77 then (if i.val < 69 then (if i.val < 65 then (if i.val < 63 then 18272 else (if i.val < 64 then 20320 else 24416)) else (if i.val < 67 then (if i.val < 66 then 24544 else 1) else (if i.val < 68 then 16385 else 17409))) else (if i.val < 73 then (if i.val < 71 then (if i.val < 70 then 19457 else 23553) else (if i.val < 72 then 513 else 16897)) else (if i.val < 75 then (if i.val < 74 then 17921 else 19969) else (if i.val < 76 then 24065 else 257)))) else (if i.val < 85 then (if i.val < 81 then (if i.val < 79 then (if i.val < 78 then 16641 else 17665) else (if i.val < 80 then 19713 else 23809)) else (if i.val < 83 then (if i.val < 82 then 769 else 17153) else (if i.val < 84 then 18177 else 20225))) else (if i.val < 89 then (if i.val < 87 then (if i.val < 86 then 24321 else 65) else (if i.val < 88 then 16449 else 17473)) else (if i.val < 91 then (if i.val < 90 then 19521 else 23617) else (if i.val < 92 then 577 else 16961))))) else (if i.val < 108 then (if i.val < 100 then (if i.val < 96 then (if i.val < 94 then 17985 else (if i.val < 95 then 20033 else 24129)) else (if i.val < 98 then (if i.val < 97 then 321 else 16705) else (if i.val < 99 then 17729 else 19777))) else (if i.val < 104 then (if i.val < 102 then (if i.val < 101 then 23873 else 833) else (if i.val < 103 then 17217 else 18241)) else (if i.val < 106 then (if i.val < 105 then 20289 else 24385) else (if i.val < 107 then 97 else 16481)))) else (if i.val < 116 then (if i.val < 112 then (if i.val < 110 then (if i.val < 109 then 17505 else 19553) else (if i.val < 111 then 23649 else 609)) else (if i.val < 114 then (if i.val < 113 then 16993 else 18017) else (if i.val < 115 then 20065 else 24161))) else (if i.val < 120 then (if i.val < 118 then (if i.val < 117 then 353 else 16737) else (if i.val < 119 then 17761 else 19809)) else (if i.val < 122 then (if i.val < 121 then 23905 else 865) else (if i.val < 123 then 17249 else 18273))))))) else (if i.val < 186 then (if i.val < 155 then (if i.val < 139 then (if i.val < 131 then (if i.val < 127 then (if i.val < 125 then 20321 else (if i.val < 126 then 24417 else 3)) else (if i.val < 129 then (if i.val < 128 then 16387 else 8195) else (if i.val < 130 then 24579 else 515))) else (if i.val < 135 then (if i.val < 133 then (if i.val < 132 then 16899 else 8707) else (if i.val < 134 then 25091 else 259)) else (if i.val < 137 then (if i.val < 136 then 16643 else 8451) else (if i.val < 138 then 24835 else 771)))) else (if i.val < 147 then (if i.val < 143 then (if i.val < 141 then (if i.val < 140 then 17155 else 8963) else (if i.val < 142 then 25347 else 67)) else (if i.val < 145 then (if i.val < 144 then 16451 else 8259) else (if i.val < 146 then 24643 else 579))) else (if i.val < 151 then (if i.val < 149 then (if i.val < 148 then 16963 else 8771) else (if i.val < 150 then 25155 else 323)) else (if i.val < 153 then (if i.val < 152 then 16707 else 8515) else (if i.val < 154 then 24899 else 835))))) else (if i.val < 170 then (if i.val < 162 then (if i.val < 158 then (if i.val < 156 then 17219 else (if i.val < 157 then 9027 else 25411)) else (if i.val < 160 then (if i.val < 159 then 99 else 16483) else (if i.val < 161 then 8291 else 24675))) else (if i.val < 166 then (if i.val < 164 then (if i.val < 163 then 611 else 16995) else (if i.val < 165 then 8803 else 25187)) else (if i.val < 168 then (if i.val < 167 then 355 else 16739) else (if i.val < 169 then 8547 else 24931)))) else (if i.val < 178 then (if i.val < 174 then (if i.val < 172 then (if i.val < 171 then 867 else 17251) else (if i.val < 173 then 9059 else 25443)) else (if i.val < 176 then (if i.val < 175 then 519 else 16903) else (if i.val < 177 then 8711 else 25095))) else (if i.val < 182 then (if i.val < 180 then (if i.val < 179 then 17927 else 19975) else (if i.val < 181 then 583 else 16967)) else (if i.val < 184 then (if i.val < 183 then 8775 else 25159) else (if i.val < 185 then 17991 else 20039)))))) else (if i.val < 217 then (if i.val < 201 then (if i.val < 193 then (if i.val < 189 then (if i.val < 187 then 615 else (if i.val < 188 then 16999 else 8807)) else (if i.val < 191 then (if i.val < 190 then 25191 else 18023) else (if i.val < 192 then 20071 else 527))) else (if i.val < 197 then (if i.val < 195 then (if i.val < 194 then 16911 else 8719) else (if i.val < 196 then 25103 else 17935)) else (if i.val < 199 then (if i.val < 198 then 19983 else 8847) else (if i.val < 200 then 25231 else 591)))) else (if i.val < 209 then (if i.val < 205 then (if i.val < 203 then (if i.val < 202 then 16975 else 8783) else (if i.val < 204 then 25167 else 17999)) else (if i.val < 207 then (if i.val < 206 then 20047 else 8911) else (if i.val < 208 then 25295 else 543))) else (if i.val < 213 then (if i.val < 211 then (if i.val < 210 then 16927 else 8735) else (if i.val < 212 then 25119 else 17951)) else (if i.val < 215 then (if i.val < 214 then 19999 else 24095) else (if i.val < 216 then 799 else 17183))))) else (if i.val < 233 then (if i.val < 225 then (if i.val < 221 then (if i.val < 219 then (if i.val < 218 then 8991 else 25375) else (if i.val < 220 then 18207 else 20255)) else (if i.val < 223 then (if i.val < 222 then 24351 else 8863) else (if i.val < 224 then 25247 else 32671))) else (if i.val < 229 then (if i.val < 227 then (if i.val < 226 then 607 else 16991) else (if i.val < 228 then 8799 else 25183)) else (if i.val < 231 then (if i.val < 230 then 18015 else 20063) else (if i.val < 232 then 24159 else 863)))) else (if i.val < 241 then (if i.val < 237 then (if i.val < 235 then (if i.val < 234 then 17247 else 9055) else (if i.val < 236 then 25439 else 18271)) else (if i.val < 239 then (if i.val < 238 then 20319 else 24415) else (if i.val < 240 then 8927 else 25311))) else (if i.val < 245 then (if i.val < 243 then (if i.val < 242 then 895 else 17279) else (if i.val < 244 then 9087 else 25471)) else (if i.val < 247 then (if i.val < 246 then 18303 else 20351) else (if i.val < 248 then 24447 else 32767))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The finite table of candidate assignments to the projected study coordinates. -/
def candidates (i : Fin 249) (j : Fin 15) : Bool := (rowValue i).testBit j.val
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The inclusion of the ordered study coordinates into the full Boolean theory. -/
def projection (i : Fin 15) : Fin 304 := (if i.val < 7 then (if i.val < 3 then (if i.val < 1 then ⟨267, of_decide_eq_true rfl⟩ else (if i.val < 2 then ⟨285, of_decide_eq_true rfl⟩ else ⟨146, of_decide_eq_true rfl⟩)) else (if i.val < 5 then (if i.val < 4 then ⟨147, of_decide_eq_true rfl⟩ else ⟨268, of_decide_eq_true rfl⟩) else (if i.val < 6 then ⟨43, of_decide_eq_true rfl⟩ else ⟨71, of_decide_eq_true rfl⟩))) else (if i.val < 11 then (if i.val < 9 then (if i.val < 8 then ⟨14, of_decide_eq_true rfl⟩ else ⟨154, of_decide_eq_true rfl⟩) else (if i.val < 10 then ⟨38, of_decide_eq_true rfl⟩ else ⟨231, of_decide_eq_true rfl⟩)) else (if i.val < 13 then (if i.val < 12 then ⟨107, of_decide_eq_true rfl⟩ else ⟨105, of_decide_eq_true rfl⟩) else (if i.val < 14 then ⟨233, of_decide_eq_true rfl⟩ else ⟨69, of_decide_eq_true rfl⟩))))
end
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The clauses of the encoded Boolean theory, indexed in certificate order. -/
@[expose]
noncomputable def clauses (i : Fin 1790) : List (Literal 304) := (if i.val < 895 then (if i.val < 447 then (if i.val < 223 then (if i.val < 111 then (if i.val < 55 then (if i.val < 27 then (if i.val < 13 then (if i.val < 6 then (if i.val < 3 then (if i.val < 1 then [(⟨0, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] else (if i.val < 2 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 4 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 5 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 9 then (if i.val < 7 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else (if i.val < 8 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)])) else (if i.val < 11 then (if i.val < 10 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]) else (if i.val < 12 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 20 then (if i.val < 16 then (if i.val < 14 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 15 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)])) else (if i.val < 18 then (if i.val < 17 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)]) else (if i.val < 19 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 23 then (if i.val < 21 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 22 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)])) else (if i.val < 25 then (if i.val < 24 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)]) else (if i.val < 26 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 41 then (if i.val < 34 then (if i.val < 30 then (if i.val < 28 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 29 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)])) else (if i.val < 32 then (if i.val < 31 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)]) else (if i.val < 33 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 37 then (if i.val < 35 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false)] else (if i.val < 36 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)])) else (if i.val < 39 then (if i.val < 38 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)]) else (if i.val < 40 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 48 then (if i.val < 44 then (if i.val < 42 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else (if i.val < 43 then [(⟨9, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)])) else (if i.val < 46 then (if i.val < 45 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨12, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)]) else (if i.val < 47 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 51 then (if i.val < 49 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 50 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 53 then (if i.val < 52 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)]) else (if i.val < 54 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 83 then (if i.val < 69 then (if i.val < 62 then (if i.val < 58 then (if i.val < 56 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 57 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)])) else (if i.val < 60 then (if i.val < 59 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)]) else (if i.val < 61 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 65 then (if i.val < 63 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else (if i.val < 64 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨263, of_decide_eq_true rfl⟩, true)])) else (if i.val < 67 then (if i.val < 66 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]) else (if i.val < 68 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 76 then (if i.val < 72 then (if i.val < 70 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 71 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)])) else (if i.val < 74 then (if i.val < 73 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 75 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 79 then (if i.val < 77 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else (if i.val < 78 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨20, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])) else (if i.val < 81 then (if i.val < 80 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)]) else (if i.val < 82 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 97 then (if i.val < 90 then (if i.val < 86 then (if i.val < 84 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)] else (if i.val < 85 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)])) else (if i.val < 88 then (if i.val < 87 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true), (⟨263, of_decide_eq_true rfl⟩, true)]) else (if i.val < 89 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 93 then (if i.val < 91 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else (if i.val < 92 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])) else (if i.val < 95 then (if i.val < 94 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)]) else (if i.val < 96 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 104 then (if i.val < 100 then (if i.val < 98 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 99 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)])) else (if i.val < 102 then (if i.val < 101 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)]) else (if i.val < 103 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 107 then (if i.val < 105 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else (if i.val < 106 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨25, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 109 then (if i.val < 108 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true)]) else (if i.val < 110 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 167 then (if i.val < 139 then (if i.val < 125 then (if i.val < 118 then (if i.val < 114 then (if i.val < 112 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 113 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)])) else (if i.val < 116 then (if i.val < 115 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]) else (if i.val < 117 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨31, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 121 then (if i.val < 119 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 120 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false)] else [(⟨33, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])) else (if i.val < 123 then (if i.val < 122 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨33, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false)]) else (if i.val < 124 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 132 then (if i.val < 128 then (if i.val < 126 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else (if i.val < 127 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 130 then (if i.val < 129 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)]) else (if i.val < 131 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 135 then (if i.val < 133 then [(⟨37, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 134 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)])) else (if i.val < 137 then (if i.val < 136 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)]) else (if i.val < 138 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 153 then (if i.val < 146 then (if i.val < 142 then (if i.val < 140 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)] else (if i.val < 141 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])) else (if i.val < 144 then (if i.val < 143 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)]) else (if i.val < 145 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 149 then (if i.val < 147 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else (if i.val < 148 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)])) else (if i.val < 151 then (if i.val < 150 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)]) else (if i.val < 152 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 160 then (if i.val < 156 then (if i.val < 154 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else (if i.val < 155 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)])) else (if i.val < 158 then (if i.val < 157 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 159 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 163 then (if i.val < 161 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 162 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])) else (if i.val < 165 then (if i.val < 164 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 166 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 195 then (if i.val < 181 then (if i.val < 174 then (if i.val < 170 then (if i.val < 168 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else (if i.val < 169 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)])) else (if i.val < 172 then (if i.val < 171 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true)]) else (if i.val < 173 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 177 then (if i.val < 175 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else (if i.val < 176 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true), (⟨297, of_decide_eq_true rfl⟩, true)])) else (if i.val < 179 then (if i.val < 178 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)]) else (if i.val < 180 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 188 then (if i.val < 184 then (if i.val < 182 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else (if i.val < 183 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)])) else (if i.val < 186 then (if i.val < 185 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 187 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 191 then (if i.val < 189 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else (if i.val < 190 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)])) else (if i.val < 193 then (if i.val < 192 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 194 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 209 then (if i.val < 202 then (if i.val < 198 then (if i.val < 196 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 197 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])) else (if i.val < 200 then (if i.val < 199 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)]) else (if i.val < 201 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨218, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 205 then (if i.val < 203 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 204 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)])) else (if i.val < 207 then (if i.val < 206 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 208 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 216 then (if i.val < 212 then (if i.val < 210 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else (if i.val < 211 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)])) else (if i.val < 214 then (if i.val < 213 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 215 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 219 then (if i.val < 217 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else (if i.val < 218 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)])) else (if i.val < 221 then (if i.val < 220 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)]) else (if i.val < 222 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 335 then (if i.val < 279 then (if i.val < 251 then (if i.val < 237 then (if i.val < 230 then (if i.val < 226 then (if i.val < 224 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else (if i.val < 225 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)])) else (if i.val < 228 then (if i.val < 227 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)]) else (if i.val < 229 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 233 then (if i.val < 231 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else (if i.val < 232 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)])) else (if i.val < 235 then (if i.val < 234 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)]) else (if i.val < 236 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 244 then (if i.val < 240 then (if i.val < 238 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 239 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])) else (if i.val < 242 then (if i.val < 241 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)]) else (if i.val < 243 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 247 then (if i.val < 245 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else (if i.val < 246 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true), (⟨152, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)])) else (if i.val < 249 then (if i.val < 248 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 250 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 265 then (if i.val < 258 then (if i.val < 254 then (if i.val < 252 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 253 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)])) else (if i.val < 256 then (if i.val < 255 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)]) else (if i.val < 257 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 261 then (if i.val < 259 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true), (⟨152, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else (if i.val < 260 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true), (⟨263, of_decide_eq_true rfl⟩, true)])) else (if i.val < 263 then (if i.val < 262 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)]) else (if i.val < 264 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 272 then (if i.val < 268 then (if i.val < 266 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false)] else (if i.val < 267 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false)])) else (if i.val < 270 then (if i.val < 269 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false)]) else (if i.val < 271 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 275 then (if i.val < 273 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false)] else (if i.val < 274 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false)])) else (if i.val < 277 then (if i.val < 276 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 278 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 307 then (if i.val < 293 then (if i.val < 286 then (if i.val < 282 then (if i.val < 280 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else (if i.val < 281 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)])) else (if i.val < 284 then (if i.val < 283 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)]) else (if i.val < 285 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 289 then (if i.val < 287 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else (if i.val < 288 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])) else (if i.val < 291 then (if i.val < 290 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)]) else (if i.val < 292 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 300 then (if i.val < 296 then (if i.val < 294 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else (if i.val < 295 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 298 then (if i.val < 297 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)]) else (if i.val < 299 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 303 then (if i.val < 301 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else (if i.val < 302 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 305 then (if i.val < 304 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)]) else (if i.val < 306 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 321 then (if i.val < 314 then (if i.val < 310 then (if i.val < 308 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else (if i.val < 309 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)])) else (if i.val < 312 then (if i.val < 311 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)]) else (if i.val < 313 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 317 then (if i.val < 315 then [(⟨223, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, true)] else (if i.val < 316 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 319 then (if i.val < 318 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)]) else (if i.val < 320 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 328 then (if i.val < 324 then (if i.val < 322 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else (if i.val < 323 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 326 then (if i.val < 325 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 327 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 331 then (if i.val < 329 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else (if i.val < 330 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)])) else (if i.val < 333 then (if i.val < 332 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)]) else (if i.val < 334 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 391 then (if i.val < 363 then (if i.val < 349 then (if i.val < 342 then (if i.val < 338 then (if i.val < 336 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else (if i.val < 337 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)])) else (if i.val < 340 then (if i.val < 339 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true), (⟨72, of_decide_eq_true rfl⟩, true)]) else (if i.val < 341 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨63, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 345 then (if i.val < 343 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else (if i.val < 344 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)])) else (if i.val < 347 then (if i.val < 346 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)]) else (if i.val < 348 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, false)] else [(⟨66, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 356 then (if i.val < 352 then (if i.val < 350 then [(⟨66, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else (if i.val < 351 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)])) else (if i.val < 354 then (if i.val < 353 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)]) else (if i.val < 355 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨68, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 359 then (if i.val < 357 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else (if i.val < 358 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)])) else (if i.val < 361 then (if i.val < 360 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 362 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 377 then (if i.val < 370 then (if i.val < 366 then (if i.val < 364 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 365 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 368 then (if i.val < 367 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 369 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 373 then (if i.val < 371 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 372 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)])) else (if i.val < 375 then (if i.val < 374 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)]) else (if i.val < 376 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 384 then (if i.val < 380 then (if i.val < 378 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 379 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)])) else (if i.val < 382 then (if i.val < 381 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 383 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 387 then (if i.val < 385 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 386 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨208, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨186, of_decide_eq_true rfl⟩, true)])) else (if i.val < 389 then (if i.val < 388 then [(⟨208, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨186, of_decide_eq_true rfl⟩, true)] else [(⟨208, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨186, of_decide_eq_true rfl⟩, true)]) else (if i.val < 390 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 419 then (if i.val < 405 then (if i.val < 398 then (if i.val < 394 then (if i.val < 392 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else (if i.val < 393 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true), (⟨93, of_decide_eq_true rfl⟩, true)])) else (if i.val < 396 then (if i.val < 395 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true), (⟨243, of_decide_eq_true rfl⟩, false)]) else (if i.val < 397 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 401 then (if i.val < 399 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨263, of_decide_eq_true rfl⟩, true), (⟨106, of_decide_eq_true rfl⟩, false)] else (if i.val < 400 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 403 then (if i.val < 402 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)]) else (if i.val < 404 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 412 then (if i.val < 408 then (if i.val < 406 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else (if i.val < 407 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)])) else (if i.val < 410 then (if i.val < 409 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true), (⟨218, of_decide_eq_true rfl⟩, false)]) else (if i.val < 411 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 415 then (if i.val < 413 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨106, of_decide_eq_true rfl⟩, false)] else (if i.val < 414 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)])) else (if i.val < 417 then (if i.val < 416 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 418 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 433 then (if i.val < 426 then (if i.val < 422 then (if i.val < 420 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else (if i.val < 421 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)])) else (if i.val < 424 then (if i.val < 423 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)]) else (if i.val < 425 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 429 then (if i.val < 427 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 428 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true), (⟨243, of_decide_eq_true rfl⟩, true)])) else (if i.val < 431 then (if i.val < 430 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true), (⟨243, of_decide_eq_true rfl⟩, true)]) else (if i.val < 432 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 440 then (if i.val < 436 then (if i.val < 434 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 435 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)])) else (if i.val < 438 then (if i.val < 437 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)]) else (if i.val < 439 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 443 then (if i.val < 441 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else (if i.val < 442 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)])) else (if i.val < 445 then (if i.val < 444 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 446 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 671 then (if i.val < 559 then (if i.val < 503 then (if i.val < 475 then (if i.val < 461 then (if i.val < 454 then (if i.val < 450 then (if i.val < 448 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 449 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)])) else (if i.val < 452 then (if i.val < 451 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)]) else (if i.val < 453 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 457 then (if i.val < 455 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else (if i.val < 456 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])) else (if i.val < 459 then (if i.val < 458 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, true)]) else (if i.val < 460 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 468 then (if i.val < 464 then (if i.val < 462 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else (if i.val < 463 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)])) else (if i.val < 466 then (if i.val < 465 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)]) else (if i.val < 467 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 471 then (if i.val < 469 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)] else (if i.val < 470 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)])) else (if i.val < 473 then (if i.val < 472 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 474 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 489 then (if i.val < 482 then (if i.val < 478 then (if i.val < 476 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else (if i.val < 477 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)])) else (if i.val < 480 then (if i.val < 479 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)]) else (if i.val < 481 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 485 then (if i.val < 483 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else (if i.val < 484 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)])) else (if i.val < 487 then (if i.val < 486 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)]) else (if i.val < 488 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 496 then (if i.val < 492 then (if i.val < 490 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 491 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)])) else (if i.val < 494 then (if i.val < 493 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true), (⟨51, of_decide_eq_true rfl⟩, true)]) else (if i.val < 495 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 499 then (if i.val < 497 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else (if i.val < 498 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)])) else (if i.val < 501 then (if i.val < 500 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)]) else (if i.val < 502 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 531 then (if i.val < 517 then (if i.val < 510 then (if i.val < 506 then (if i.val < 504 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true), (⟨152, of_decide_eq_true rfl⟩, true)] else (if i.val < 505 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 508 then (if i.val < 507 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true), (⟨43, of_decide_eq_true rfl⟩, false)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)]) else (if i.val < 509 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 513 then (if i.val < 511 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else (if i.val < 512 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)])) else (if i.val < 515 then (if i.val < 514 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true), (⟨218, of_decide_eq_true rfl⟩, false)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)]) else (if i.val < 516 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 524 then (if i.val < 520 then (if i.val < 518 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else (if i.val < 519 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)])) else (if i.val < 522 then (if i.val < 521 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)]) else (if i.val < 523 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 527 then (if i.val < 525 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 526 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨94, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)])) else (if i.val < 529 then (if i.val < 528 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨94, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)]) else (if i.val < 530 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true), (⟨51, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 545 then (if i.val < 538 then (if i.val < 534 then (if i.val < 532 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false)] else (if i.val < 533 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)])) else (if i.val < 536 then (if i.val < 535 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)]) else (if i.val < 537 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 541 then (if i.val < 539 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 540 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)])) else (if i.val < 543 then (if i.val < 542 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 544 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 552 then (if i.val < 548 then (if i.val < 546 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else (if i.val < 547 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])) else (if i.val < 550 then (if i.val < 549 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)]) else (if i.val < 551 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 555 then (if i.val < 553 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else (if i.val < 554 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)])) else (if i.val < 557 then (if i.val < 556 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, true)]) else (if i.val < 558 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false)]))))))) else (if i.val < 615 then (if i.val < 587 then (if i.val < 573 then (if i.val < 566 then (if i.val < 562 then (if i.val < 560 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true)] else (if i.val < 561 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)])) else (if i.val < 564 then (if i.val < 563 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 565 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 569 then (if i.val < 567 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)] else (if i.val < 568 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)])) else (if i.val < 571 then (if i.val < 570 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]) else (if i.val < 572 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 580 then (if i.val < 576 then (if i.val < 574 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else (if i.val < 575 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 578 then (if i.val < 577 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]) else (if i.val < 579 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 583 then (if i.val < 581 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else (if i.val < 582 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)])) else (if i.val < 585 then (if i.val < 584 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)]) else (if i.val < 586 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 601 then (if i.val < 594 then (if i.val < 590 then (if i.val < 588 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 589 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])) else (if i.val < 592 then (if i.val < 591 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)]) else (if i.val < 593 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 597 then (if i.val < 595 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else (if i.val < 596 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)])) else (if i.val < 599 then (if i.val < 598 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)]) else (if i.val < 600 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 608 then (if i.val < 604 then (if i.val < 602 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else (if i.val < 603 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)])) else (if i.val < 606 then (if i.val < 605 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)]) else (if i.val < 607 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 611 then (if i.val < 609 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)] else (if i.val < 610 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)])) else (if i.val < 613 then (if i.val < 612 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)]) else (if i.val < 614 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨112, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 643 then (if i.val < 629 then (if i.val < 622 then (if i.val < 618 then (if i.val < 616 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else (if i.val < 617 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)])) else (if i.val < 620 then (if i.val < 619 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)]) else (if i.val < 621 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 625 then (if i.val < 623 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 624 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)])) else (if i.val < 627 then (if i.val < 626 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)]) else (if i.val < 628 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨253, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 636 then (if i.val < 632 then (if i.val < 630 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else (if i.val < 631 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)])) else (if i.val < 634 then (if i.val < 633 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)]) else (if i.val < 635 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 639 then (if i.val < 637 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else (if i.val < 638 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)])) else (if i.val < 641 then (if i.val < 640 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)]) else (if i.val < 642 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 657 then (if i.val < 650 then (if i.val < 646 then (if i.val < 644 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else (if i.val < 645 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])) else (if i.val < 648 then (if i.val < 647 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨125, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)]) else (if i.val < 649 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 653 then (if i.val < 651 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 652 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)])) else (if i.val < 655 then (if i.val < 654 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 656 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 664 then (if i.val < 660 then (if i.val < 658 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else (if i.val < 659 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true), (⟨253, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 662 then (if i.val < 661 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 663 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 667 then (if i.val < 665 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else (if i.val < 666 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)])) else (if i.val < 669 then (if i.val < 668 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 670 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 783 then (if i.val < 727 then (if i.val < 699 then (if i.val < 685 then (if i.val < 678 then (if i.val < 674 then (if i.val < 672 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else (if i.val < 673 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)])) else (if i.val < 676 then (if i.val < 675 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)]) else (if i.val < 677 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true), (⟨155, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 681 then (if i.val < 679 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 680 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 683 then (if i.val < 682 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)]) else (if i.val < 684 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 692 then (if i.val < 688 then (if i.val < 686 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 687 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true), (⟨62, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 690 then (if i.val < 689 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true), (⟨186, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)]) else (if i.val < 691 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 695 then (if i.val < 693 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 694 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false)])) else (if i.val < 697 then (if i.val < 696 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)]) else (if i.val < 698 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 713 then (if i.val < 706 then (if i.val < 702 then (if i.val < 700 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else (if i.val < 701 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)])) else (if i.val < 704 then (if i.val < 703 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)]) else (if i.val < 705 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 709 then (if i.val < 707 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false)] else (if i.val < 708 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 711 then (if i.val < 710 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 712 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 720 then (if i.val < 716 then (if i.val < 714 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 715 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 718 then (if i.val < 717 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 719 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 723 then (if i.val < 721 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else (if i.val < 722 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)])) else (if i.val < 725 then (if i.val < 724 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)]) else (if i.val < 726 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 755 then (if i.val < 741 then (if i.val < 734 then (if i.val < 730 then (if i.val < 728 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else (if i.val < 729 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])) else (if i.val < 732 then (if i.val < 731 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, false)]) else (if i.val < 733 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 737 then (if i.val < 735 then [(⟨100, of_decide_eq_true rfl⟩, true), (⟨18, of_decide_eq_true rfl⟩, true)] else (if i.val < 736 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨230, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false)])) else (if i.val < 739 then (if i.val < 738 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false)] else [(⟨137, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)]) else (if i.val < 740 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 748 then (if i.val < 744 then (if i.val < 742 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else (if i.val < 743 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)])) else (if i.val < 746 then (if i.val < 745 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)]) else (if i.val < 747 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 751 then (if i.val < 749 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 750 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨142, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)])) else (if i.val < 753 then (if i.val < 752 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)]) else (if i.val < 754 then [(⟨144, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else [(⟨144, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 769 then (if i.val < 762 then (if i.val < 758 then (if i.val < 756 then [(⟨145, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else (if i.val < 757 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 760 then (if i.val < 759 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)]) else (if i.val < 761 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 765 then (if i.val < 763 then [(⟨147, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else (if i.val < 764 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨300, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)])) else (if i.val < 767 then (if i.val < 766 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨300, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨300, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨218, of_decide_eq_true rfl⟩, false)]) else (if i.val < 768 then [(⟨148, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else [(⟨148, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 776 then (if i.val < 772 then (if i.val < 770 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else (if i.val < 771 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)])) else (if i.val < 774 then (if i.val < 773 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]) else (if i.val < 775 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 779 then (if i.val < 777 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else (if i.val < 778 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)])) else (if i.val < 781 then (if i.val < 780 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]) else (if i.val < 782 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 839 then (if i.val < 811 then (if i.val < 797 then (if i.val < 790 then (if i.val < 786 then (if i.val < 784 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else (if i.val < 785 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])) else (if i.val < 788 then (if i.val < 787 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)]) else (if i.val < 789 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 793 then (if i.val < 791 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else (if i.val < 792 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)])) else (if i.val < 795 then (if i.val < 794 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)]) else (if i.val < 796 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 804 then (if i.val < 800 then (if i.val < 798 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else (if i.val < 799 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 802 then (if i.val < 801 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)] else [(⟨223, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 803 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 807 then (if i.val < 805 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 806 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 809 then (if i.val < 808 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 810 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 825 then (if i.val < 818 then (if i.val < 814 then (if i.val < 812 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 813 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)])) else (if i.val < 816 then (if i.val < 815 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)]) else (if i.val < 817 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 821 then (if i.val < 819 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else (if i.val < 820 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)])) else (if i.val < 823 then (if i.val < 822 then [(⟨157, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else [(⟨157, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 824 then [(⟨157, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else [(⟨157, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 832 then (if i.val < 828 then (if i.val < 826 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 827 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨159, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)])) else (if i.val < 830 then (if i.val < 829 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else [(⟨161, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]) else (if i.val < 831 then [(⟨161, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else [(⟨161, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 835 then (if i.val < 833 then [(⟨161, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)] else (if i.val < 834 then [(⟨162, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else [(⟨163, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)])) else (if i.val < 837 then (if i.val < 836 then [(⟨163, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨164, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]) else (if i.val < 838 then [(⟨164, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] else [(⟨164, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 867 then (if i.val < 853 then (if i.val < 846 then (if i.val < 842 then (if i.val < 840 then [(⟨165, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)] else (if i.val < 841 then [(⟨165, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨166, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)])) else (if i.val < 844 then (if i.val < 843 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨167, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)]) else (if i.val < 845 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] else [(⟨169, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 849 then (if i.val < 847 then [(⟨169, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] else (if i.val < 848 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨170, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)])) else (if i.val < 851 then (if i.val < 850 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else [(⟨171, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)]) else (if i.val < 852 then [(⟨171, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨172, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 860 then (if i.val < 856 then (if i.val < 854 then [(⟨172, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else (if i.val < 855 then [(⟨173, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)] else [(⟨174, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)])) else (if i.val < 858 then (if i.val < 857 then [(⟨174, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)] else [(⟨175, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)]) else (if i.val < 859 then [(⟨175, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else [(⟨176, of_decide_eq_true rfl⟩, false), (⟨175, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 863 then (if i.val < 861 then [(⟨176, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else (if i.val < 862 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨177, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)])) else (if i.val < 865 then (if i.val < 864 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)]) else (if i.val < 866 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 881 then (if i.val < 874 then (if i.val < 870 then (if i.val < 868 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else (if i.val < 869 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨180, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])) else (if i.val < 872 then (if i.val < 871 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else [(⟨180, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)]) else (if i.val < 873 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else [(⟨180, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 877 then (if i.val < 875 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] else (if i.val < 876 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else [(⟨180, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)])) else (if i.val < 879 then (if i.val < 878 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else [(⟨180, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)]) else (if i.val < 880 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨180, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 888 then (if i.val < 884 then (if i.val < 882 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else (if i.val < 883 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨182, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)])) else (if i.val < 886 then (if i.val < 885 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)]) else (if i.val < 887 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 891 then (if i.val < 889 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 890 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨183, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)])) else (if i.val < 893 then (if i.val < 892 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨183, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 894 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨183, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])))))))))) else (if i.val < 1342 then (if i.val < 1118 then (if i.val < 1006 then (if i.val < 950 then (if i.val < 922 then (if i.val < 908 then (if i.val < 901 then (if i.val < 898 then (if i.val < 896 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 897 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨183, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)])) else (if i.val < 899 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else (if i.val < 900 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨183, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 904 then (if i.val < 902 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 903 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 906 then (if i.val < 905 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨183, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 907 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨183, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 915 then (if i.val < 911 then (if i.val < 909 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 910 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)])) else (if i.val < 913 then (if i.val < 912 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)]) else (if i.val < 914 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)] else [(⟨276, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 918 then (if i.val < 916 then [(⟨284, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 917 then [(⟨294, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)])) else (if i.val < 920 then (if i.val < 919 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]) else (if i.val < 921 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 936 then (if i.val < 929 then (if i.val < 925 then (if i.val < 923 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else (if i.val < 924 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)])) else (if i.val < 927 then (if i.val < 926 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)]) else (if i.val < 928 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 932 then (if i.val < 930 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else (if i.val < 931 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)])) else (if i.val < 934 then (if i.val < 933 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 935 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 943 then (if i.val < 939 then (if i.val < 937 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else (if i.val < 938 then [(⟨124, of_decide_eq_true rfl⟩, true), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨233, of_decide_eq_true rfl⟩, true)])) else (if i.val < 941 then (if i.val < 940 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨230, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)]) else (if i.val < 942 then [(⟨267, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨100, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 946 then (if i.val < 944 then [(⟨267, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨155, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 945 then [(⟨267, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨155, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨199, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)])) else (if i.val < 948 then (if i.val < 947 then [(⟨267, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨199, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨230, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)]) else (if i.val < 949 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨189, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 978 then (if i.val < 964 then (if i.val < 957 then (if i.val < 953 then (if i.val < 951 then [(⟨190, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)] else (if i.val < 952 then [(⟨191, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨192, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)])) else (if i.val < 955 then (if i.val < 954 then [(⟨192, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨192, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 956 then [(⟨192, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨192, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 960 then (if i.val < 958 then [(⟨300, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else (if i.val < 959 then [(⟨193, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 962 then (if i.val < 961 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)]) else (if i.val < 963 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨195, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 971 then (if i.val < 967 then (if i.val < 965 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 966 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨195, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)])) else (if i.val < 969 then (if i.val < 968 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨195, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 970 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)] else [(⟨195, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 974 then (if i.val < 972 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else (if i.val < 973 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else [(⟨195, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)])) else (if i.val < 976 then (if i.val < 975 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)]) else (if i.val < 977 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 992 then (if i.val < 985 then (if i.val < 981 then (if i.val < 979 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 980 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)])) else (if i.val < 983 then (if i.val < 982 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 984 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 988 then (if i.val < 986 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)] else (if i.val < 987 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)])) else (if i.val < 990 then (if i.val < 989 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨198, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)]) else (if i.val < 991 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 999 then (if i.val < 995 then (if i.val < 993 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 994 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)])) else (if i.val < 997 then (if i.val < 996 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true), (⟨280, of_decide_eq_true rfl⟩, true)]) else (if i.val < 998 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true), (⟨280, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1002 then (if i.val < 1000 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 1001 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1004 then (if i.val < 1003 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1005 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1062 then (if i.val < 1034 then (if i.val < 1020 then (if i.val < 1013 then (if i.val < 1009 then (if i.val < 1007 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else (if i.val < 1008 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1011 then (if i.val < 1010 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1012 then [(⟨202, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨202, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1016 then (if i.val < 1014 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨106, of_decide_eq_true rfl⟩, false)] else (if i.val < 1015 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1018 then (if i.val < 1017 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1019 then [(⟨205, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨205, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1027 then (if i.val < 1023 then (if i.val < 1021 then [(⟨205, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else (if i.val < 1022 then [(⟨205, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨205, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1025 then (if i.val < 1024 then [(⟨205, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨206, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1026 then [(⟨208, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else [(⟨209, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1030 then (if i.val < 1028 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)] else (if i.val < 1029 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨211, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1032 then (if i.val < 1031 then [(⟨211, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨212, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1033 then [(⟨212, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨212, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1048 then (if i.val < 1041 then (if i.val < 1037 then (if i.val < 1035 then [(⟨213, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 1036 then [(⟨213, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false)] else [(⟨213, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1039 then (if i.val < 1038 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨214, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1040 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨215, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1044 then (if i.val < 1042 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else (if i.val < 1043 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨215, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1046 then (if i.val < 1045 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1047 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1055 then (if i.val < 1051 then (if i.val < 1049 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else (if i.val < 1050 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1053 then (if i.val < 1052 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1054 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1058 then (if i.val < 1056 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else (if i.val < 1057 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1060 then (if i.val < 1059 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1061 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1090 then (if i.val < 1076 then (if i.val < 1069 then (if i.val < 1065 then (if i.val < 1063 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 1064 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1067 then (if i.val < 1066 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1068 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1072 then (if i.val < 1070 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else (if i.val < 1071 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1074 then (if i.val < 1073 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1075 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1083 then (if i.val < 1079 then (if i.val < 1077 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else (if i.val < 1078 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨218, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1081 then (if i.val < 1080 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨218, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1082 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1086 then (if i.val < 1084 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 1085 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨220, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1088 then (if i.val < 1087 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨220, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1089 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨220, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1104 then (if i.val < 1097 then (if i.val < 1093 then (if i.val < 1091 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else (if i.val < 1092 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, false)] else [(⟨220, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨120, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1095 then (if i.val < 1094 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨106, of_decide_eq_true rfl⟩, false)] else [(⟨220, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1096 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨186, of_decide_eq_true rfl⟩, true)] else [(⟨220, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨263, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1100 then (if i.val < 1098 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1099 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)] else [(⟨223, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1102 then (if i.val < 1101 then [(⟨223, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨223, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1103 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨220, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1111 then (if i.val < 1107 then (if i.val < 1105 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 1106 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨220, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1109 then (if i.val < 1108 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨220, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1110 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨223, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1114 then (if i.val < 1112 then [(⟨223, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else (if i.val < 1113 then [(⟨223, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨223, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1116 then (if i.val < 1115 then [(⟨223, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨223, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1117 then [(⟨223, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨223, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1230 then (if i.val < 1174 then (if i.val < 1146 then (if i.val < 1132 then (if i.val < 1125 then (if i.val < 1121 then (if i.val < 1119 then [(⟨223, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 1120 then [(⟨223, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else [(⟨223, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1123 then (if i.val < 1122 then [(⟨223, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)] else [(⟨223, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1124 then [(⟨223, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨223, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨31, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1128 then (if i.val < 1126 then [(⟨223, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else (if i.val < 1127 then [(⟨224, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨224, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1130 then (if i.val < 1129 then [(⟨227, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨227, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1131 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨230, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1139 then (if i.val < 1135 then (if i.val < 1133 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else (if i.val < 1134 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1137 then (if i.val < 1136 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else [(⟨230, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1138 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨230, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1142 then (if i.val < 1140 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 1141 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else [(⟨230, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1144 then (if i.val < 1143 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else [(⟨230, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1145 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨231, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1160 then (if i.val < 1153 then (if i.val < 1149 then (if i.val < 1147 then [(⟨231, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else (if i.val < 1148 then [(⟨231, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨231, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1151 then (if i.val < 1150 then [(⟨231, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨231, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1152 then [(⟨231, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨231, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1156 then (if i.val < 1154 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 1155 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨233, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1158 then (if i.val < 1157 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false)] else [(⟨233, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1159 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)] else [(⟨233, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1167 then (if i.val < 1163 then (if i.val < 1161 then [(⟨234, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)] else (if i.val < 1162 then [(⟨208, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨208, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1165 then (if i.val < 1164 then [(⟨208, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1166 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1170 then (if i.val < 1168 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false)] else (if i.val < 1169 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1172 then (if i.val < 1171 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1173 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false)])))))) else (if i.val < 1202 then (if i.val < 1188 then (if i.val < 1181 then (if i.val < 1177 then (if i.val < 1175 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false)] else (if i.val < 1176 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1179 then (if i.val < 1178 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1180 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨236, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1184 then (if i.val < 1182 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else (if i.val < 1183 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1186 then (if i.val < 1185 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else [(⟨239, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1187 then [(⟨239, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨240, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1195 then (if i.val < 1191 then (if i.val < 1189 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨175, of_decide_eq_true rfl⟩, true)] else (if i.val < 1190 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1193 then (if i.val < 1192 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1194 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1198 then (if i.val < 1196 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false)] else (if i.val < 1197 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1200 then (if i.val < 1199 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1201 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1216 then (if i.val < 1209 then (if i.val < 1205 then (if i.val < 1203 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] else (if i.val < 1204 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1207 then (if i.val < 1206 then [(⟨244, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨244, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1208 then [(⟨244, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)] else [(⟨244, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1212 then (if i.val < 1210 then [(⟨244, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else (if i.val < 1211 then [(⟨244, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨244, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1214 then (if i.val < 1213 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1215 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1223 then (if i.val < 1219 then (if i.val < 1217 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 1218 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true)] else [(⟨246, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1221 then (if i.val < 1220 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨247, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1222 then [(⟨247, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨247, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1226 then (if i.val < 1224 then [(⟨248, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else (if i.val < 1225 then [(⟨249, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨249, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1228 then (if i.val < 1227 then [(⟨250, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else [(⟨251, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1229 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] else [(⟨252, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1286 then (if i.val < 1258 then (if i.val < 1244 then (if i.val < 1237 then (if i.val < 1233 then (if i.val < 1231 then [(⟨252, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 1232 then [(⟨252, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨252, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true), (⟨276, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1235 then (if i.val < 1234 then [(⟨252, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨252, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1236 then [(⟨253, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1240 then (if i.val < 1238 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else (if i.val < 1239 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨255, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1242 then (if i.val < 1241 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨255, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1243 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)] else [(⟨256, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1251 then (if i.val < 1247 then (if i.val < 1245 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else (if i.val < 1246 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨258, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1249 then (if i.val < 1248 then [(⟨261, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else [(⟨261, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1250 then [(⟨261, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨261, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1254 then (if i.val < 1252 then [(⟨261, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else (if i.val < 1253 then [(⟨261, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else [(⟨261, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1256 then (if i.val < 1255 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1257 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1272 then (if i.val < 1265 then (if i.val < 1261 then (if i.val < 1259 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 1260 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1263 then (if i.val < 1262 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1264 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1268 then (if i.val < 1266 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 1267 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1270 then (if i.val < 1269 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1271 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1279 then (if i.val < 1275 then (if i.val < 1273 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 1274 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1277 then (if i.val < 1276 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1278 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1282 then (if i.val < 1280 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else (if i.val < 1281 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1284 then (if i.val < 1283 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨93, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1285 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1314 then (if i.val < 1300 then (if i.val < 1293 then (if i.val < 1289 then (if i.val < 1287 then [(⟨264, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 1288 then [(⟨264, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1291 then (if i.val < 1290 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1292 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1296 then (if i.val < 1294 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 1295 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1298 then (if i.val < 1297 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1299 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1307 then (if i.val < 1303 then (if i.val < 1301 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)] else (if i.val < 1302 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1305 then (if i.val < 1304 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1306 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1310 then (if i.val < 1308 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else (if i.val < 1309 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1312 then (if i.val < 1311 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1313 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1328 then (if i.val < 1321 then (if i.val < 1317 then (if i.val < 1315 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false)] else (if i.val < 1316 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1319 then (if i.val < 1318 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1320 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1324 then (if i.val < 1322 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else (if i.val < 1323 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1326 then (if i.val < 1325 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1327 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1335 then (if i.val < 1331 then (if i.val < 1329 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)] else (if i.val < 1330 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1333 then (if i.val < 1332 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1334 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1338 then (if i.val < 1336 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else (if i.val < 1337 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1340 then (if i.val < 1339 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1341 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨271, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 1566 then (if i.val < 1454 then (if i.val < 1398 then (if i.val < 1370 then (if i.val < 1356 then (if i.val < 1349 then (if i.val < 1345 then (if i.val < 1343 then [(⟨275, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else (if i.val < 1344 then [(⟨275, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨275, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1347 then (if i.val < 1346 then [(⟨275, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] else [(⟨275, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1348 then [(⟨275, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨275, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1352 then (if i.val < 1350 then [(⟨276, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 1351 then [(⟨276, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨276, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1354 then (if i.val < 1353 then [(⟨276, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨276, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1355 then [(⟨276, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨276, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1363 then (if i.val < 1359 then (if i.val < 1357 then [(⟨276, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else (if i.val < 1358 then [(⟨276, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨276, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1361 then (if i.val < 1360 then [(⟨276, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1362 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1366 then (if i.val < 1364 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1365 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1368 then (if i.val < 1367 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨280, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1369 then [(⟨280, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨280, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1384 then (if i.val < 1377 then (if i.val < 1373 then (if i.val < 1371 then [(⟨280, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 1372 then [(⟨280, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨280, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1375 then (if i.val < 1374 then [(⟨280, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨280, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1376 then [(⟨280, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨280, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1380 then (if i.val < 1378 then [(⟨280, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else (if i.val < 1379 then [(⟨280, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨280, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1382 then (if i.val < 1381 then [(⟨280, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨280, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1383 then [(⟨281, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨281, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1391 then (if i.val < 1387 then (if i.val < 1385 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)] else (if i.val < 1386 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else [(⟨283, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1389 then (if i.val < 1388 then [(⟨283, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨284, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1390 then [(⟨285, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨286, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1394 then (if i.val < 1392 then [(⟨286, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else (if i.val < 1393 then [(⟨286, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨286, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1396 then (if i.val < 1395 then [(⟨286, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨286, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1397 then [(⟨287, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨288, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1426 then (if i.val < 1412 then (if i.val < 1405 then (if i.val < 1401 then (if i.val < 1399 then [(⟨288, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else (if i.val < 1400 then [(⟨288, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨289, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1403 then (if i.val < 1402 then [(⟨291, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨292, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1404 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨293, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1408 then (if i.val < 1406 then [(⟨294, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)] else (if i.val < 1407 then [(⟨294, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨294, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1410 then (if i.val < 1409 then [(⟨294, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)] else [(⟨294, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1411 then [(⟨294, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨294, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1419 then (if i.val < 1415 then (if i.val < 1413 then [(⟨294, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 1414 then [(⟨294, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨294, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1417 then (if i.val < 1416 then [(⟨295, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨295, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1418 then [(⟨296, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] else [(⟨296, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1422 then (if i.val < 1420 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 1421 then [(⟨298, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨298, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1424 then (if i.val < 1423 then [(⟨299, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1425 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1440 then (if i.val < 1433 then (if i.val < 1429 then (if i.val < 1427 then [(⟨300, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1428 then [(⟨300, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨300, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1431 then (if i.val < 1430 then [(⟨300, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1432 then [(⟨300, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, true)] else [(⟨300, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1436 then (if i.val < 1434 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 1435 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1438 then (if i.val < 1437 then [(⟨300, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨300, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1439 then [(⟨300, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨300, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1447 then (if i.val < 1443 then (if i.val < 1441 then [(⟨301, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else (if i.val < 1442 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1445 then (if i.val < 1444 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1446 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1450 then (if i.val < 1448 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false)] else (if i.val < 1449 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1452 then (if i.val < 1451 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1453 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1510 then (if i.val < 1482 then (if i.val < 1468 then (if i.val < 1461 then (if i.val < 1457 then (if i.val < 1455 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 1456 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1459 then (if i.val < 1458 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1460 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1464 then (if i.val < 1462 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else (if i.val < 1463 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1466 then (if i.val < 1465 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1467 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1475 then (if i.val < 1471 then (if i.val < 1469 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 1470 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1473 then (if i.val < 1472 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1474 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1478 then (if i.val < 1476 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else (if i.val < 1477 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1480 then (if i.val < 1479 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1481 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1496 then (if i.val < 1489 then (if i.val < 1485 then (if i.val < 1483 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 1484 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1487 then (if i.val < 1486 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1488 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1492 then (if i.val < 1490 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else (if i.val < 1491 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1494 then (if i.val < 1493 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1495 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1503 then (if i.val < 1499 then (if i.val < 1497 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else (if i.val < 1498 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1501 then (if i.val < 1500 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1502 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1506 then (if i.val < 1504 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else (if i.val < 1505 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1508 then (if i.val < 1507 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1509 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1538 then (if i.val < 1524 then (if i.val < 1517 then (if i.val < 1513 then (if i.val < 1511 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 1512 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1515 then (if i.val < 1514 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1516 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1520 then (if i.val < 1518 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else (if i.val < 1519 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1522 then (if i.val < 1521 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1523 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1531 then (if i.val < 1527 then (if i.val < 1525 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else (if i.val < 1526 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1529 then (if i.val < 1528 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1530 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1534 then (if i.val < 1532 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else (if i.val < 1533 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1536 then (if i.val < 1535 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1537 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1552 then (if i.val < 1545 then (if i.val < 1541 then (if i.val < 1539 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 1540 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1543 then (if i.val < 1542 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1544 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1548 then (if i.val < 1546 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 1547 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1550 then (if i.val < 1549 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1551 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 1559 then (if i.val < 1555 then (if i.val < 1553 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else (if i.val < 1554 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1557 then (if i.val < 1556 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1558 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1562 then (if i.val < 1560 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 1561 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1564 then (if i.val < 1563 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1565 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1678 then (if i.val < 1622 then (if i.val < 1594 then (if i.val < 1580 then (if i.val < 1573 then (if i.val < 1569 then (if i.val < 1567 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else (if i.val < 1568 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1571 then (if i.val < 1570 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1572 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1576 then (if i.val < 1574 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else (if i.val < 1575 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1578 then (if i.val < 1577 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1579 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1587 then (if i.val < 1583 then (if i.val < 1581 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] else (if i.val < 1582 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1585 then (if i.val < 1584 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1586 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨175, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1590 then (if i.val < 1588 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else (if i.val < 1589 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1592 then (if i.val < 1591 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1593 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1608 then (if i.val < 1601 then (if i.val < 1597 then (if i.val < 1595 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else (if i.val < 1596 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1599 then (if i.val < 1598 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1600 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1604 then (if i.val < 1602 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else (if i.val < 1603 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1606 then (if i.val < 1605 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1607 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1615 then (if i.val < 1611 then (if i.val < 1609 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true)] else (if i.val < 1610 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1613 then (if i.val < 1612 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1614 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1618 then (if i.val < 1616 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else (if i.val < 1617 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1620 then (if i.val < 1619 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1621 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1650 then (if i.val < 1636 then (if i.val < 1629 then (if i.val < 1625 then (if i.val < 1623 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else (if i.val < 1624 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1627 then (if i.val < 1626 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1628 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1632 then (if i.val < 1630 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)] else (if i.val < 1631 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1634 then (if i.val < 1633 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1635 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1643 then (if i.val < 1639 then (if i.val < 1637 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 1638 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1641 then (if i.val < 1640 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1642 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1646 then (if i.val < 1644 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else (if i.val < 1645 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1648 then (if i.val < 1647 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1649 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1664 then (if i.val < 1657 then (if i.val < 1653 then (if i.val < 1651 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else (if i.val < 1652 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1655 then (if i.val < 1654 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1656 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1660 then (if i.val < 1658 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else (if i.val < 1659 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1662 then (if i.val < 1661 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1663 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1671 then (if i.val < 1667 then (if i.val < 1665 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else (if i.val < 1666 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1669 then (if i.val < 1668 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1670 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1674 then (if i.val < 1672 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1673 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1676 then (if i.val < 1675 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1677 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1734 then (if i.val < 1706 then (if i.val < 1692 then (if i.val < 1685 then (if i.val < 1681 then (if i.val < 1679 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else (if i.val < 1680 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1683 then (if i.val < 1682 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1684 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1688 then (if i.val < 1686 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)] else (if i.val < 1687 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1690 then (if i.val < 1689 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1691 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1699 then (if i.val < 1695 then (if i.val < 1693 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 1694 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1697 then (if i.val < 1696 then [(⟨105, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨223, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1698 then [(⟨230, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1702 then (if i.val < 1700 then [(⟨180, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1701 then [(⟨268, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1704 then (if i.val < 1703 then [(⟨235, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1705 then [(⟨232, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨294, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1720 then (if i.val < 1713 then (if i.val < 1709 then (if i.val < 1707 then [(⟨266, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1708 then [(⟨267, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨287, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1711 then (if i.val < 1710 then [(⟨217, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1712 then [(⟨185, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1716 then (if i.val < 1714 then [(⟨201, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1715 then [(⟨50, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1718 then (if i.val < 1717 then [(⟨155, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨169, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1719 then [(⟨275, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1727 then (if i.val < 1723 then (if i.val < 1721 then [(⟨300, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1722 then [(⟨150, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1725 then (if i.val < 1724 then [(⟨83, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1726 then [(⟨228, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨204, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1730 then (if i.val < 1728 then [(⟨171, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1729 then [(⟨237, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1732 then (if i.val < 1731 then [(⟨74, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1733 then [(⟨280, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨255, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1762 then (if i.val < 1748 then (if i.val < 1741 then (if i.val < 1737 then (if i.val < 1735 then [(⟨276, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1736 then [(⟨94, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨220, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1739 then (if i.val < 1738 then [(⟨45, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1740 then [(⟨7, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1744 then (if i.val < 1742 then [(⟨14, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1743 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1746 then (if i.val < 1745 then [(⟨223, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨230, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1747 then [(⟨151, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨180, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1755 then (if i.val < 1751 then (if i.val < 1749 then [(⟨268, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else (if i.val < 1750 then [(⟨43, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1753 then (if i.val < 1752 then [(⟨71, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1754 then [(⟨294, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1758 then (if i.val < 1756 then [(⟨267, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else (if i.val < 1757 then [(⟨287, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1760 then (if i.val < 1759 then [(⟨48, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1761 then [(⟨47, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1776 then (if i.val < 1769 then (if i.val < 1765 then (if i.val < 1763 then [(⟨50, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else (if i.val < 1764 then [(⟨199, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1767 then (if i.val < 1766 then [(⟨169, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨275, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1768 then [(⟨277, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨300, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1772 then (if i.val < 1770 then [(⟨150, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else (if i.val < 1771 then [(⟨57, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1774 then (if i.val < 1773 then [(⟨110, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨228, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1775 then [(⟨204, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨171, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1783 then (if i.val < 1779 then (if i.val < 1777 then [(⟨237, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else (if i.val < 1778 then [(⟨197, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1781 then (if i.val < 1780 then [(⟨134, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨280, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1782 then [(⟨255, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨276, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1786 then (if i.val < 1784 then [(⟨94, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else (if i.val < 1785 then [(⟨220, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1788 then (if i.val < 1787 then [(⟨7, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1789 then [(⟨14, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)])))))))))))
/-- The coverage subtree at node 43; `checked43` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert43 : Certificate 304 249 1790 := (.reject ⟨1699, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked43 : Certificate.checkMask projection candidates clauses 0 8148397669800509194126859727633057920535446906972312991051042239413522515224041490674090080 cert43 = true := by
  decide +kernel
/-- The coverage subtree at node 45; `checked45` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert45 : Certificate 304 249 1790 := (.reject ⟨1747, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked45 : Certificate.checkMask projection candidates clauses 8148143905337944345073782753637512644205873574663745002544561797417525199053346824733589504 16296541575138453539200642481270570564741320481636057993595604036831047714277388315407679584 cert45 = true := by
  decide +kernel
/-- The coverage subtree at node 83; `checked83` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert83 : Certificate 304 249 1790 := (.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨74, of_decide_eq_true rfl⟩)
(.split ⟨183, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨161, of_decide_eq_true rfl⟩
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨223, of_decide_eq_true rfl⟩
(.split ⟨238, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨187, of_decide_eq_true rfl⟩
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨0, of_decide_eq_true rfl⟩)
(.accept ⟨5, of_decide_eq_true rfl⟩))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨332, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨1, of_decide_eq_true rfl⟩)
(.accept ⟨6, of_decide_eq_true rfl⟩))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩)))
(.reject ⟨1401, of_decide_eq_true rfl⟩))
(.reject ⟨1015, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨604, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1146, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨1147, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨207, of_decide_eq_true rfl⟩
(.reject ⟨1148, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1149, of_decide_eq_true rfl⟩)
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨2, of_decide_eq_true rfl⟩)
(.accept ⟨7, of_decide_eq_true rfl⟩))
(.reject ⟨1015, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨3, of_decide_eq_true rfl⟩)
(.accept ⟨8, of_decide_eq_true rfl⟩))))
(.reject ⟨1420, of_decide_eq_true rfl⟩))))))
(.reject ⟨267, of_decide_eq_true rfl⟩))))
(.reject ⟨166, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨802, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨803, of_decide_eq_true rfl⟩)
(.split ⟨186, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨10, of_decide_eq_true rfl⟩)
(.accept ⟨15, of_decide_eq_true rfl⟩))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨332, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨11, of_decide_eq_true rfl⟩)
(.accept ⟨16, of_decide_eq_true rfl⟩))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩)))
(.reject ⟨1401, of_decide_eq_true rfl⟩))
(.reject ⟨1015, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨604, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1146, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨1147, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨207, of_decide_eq_true rfl⟩
(.reject ⟨1148, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1149, of_decide_eq_true rfl⟩)
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨12, of_decide_eq_true rfl⟩)
(.accept ⟨17, of_decide_eq_true rfl⟩))
(.reject ⟨1015, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨13, of_decide_eq_true rfl⟩)
(.accept ⟨18, of_decide_eq_true rfl⟩))))
(.reject ⟨1420, of_decide_eq_true rfl⟩))))))
(.reject ⟨267, of_decide_eq_true rfl⟩))))
(.reject ⟨1407, of_decide_eq_true rfl⟩))
(.reject ⟨916, of_decide_eq_true rfl⟩)))))
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨50, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨299, of_decide_eq_true rfl⟩
(.reject ⟨52, of_decide_eq_true rfl⟩)
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨937, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨237, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨20, of_decide_eq_true rfl⟩)
(.accept ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨1422, of_decide_eq_true rfl⟩))
(.reject ⟨1401, of_decide_eq_true rfl⟩))
(.reject ⟨1015, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨1182, of_decide_eq_true rfl⟩))
(.reject ⟨604, of_decide_eq_true rfl⟩))
(.reject ⟨1149, of_decide_eq_true rfl⟩))
(.reject ⟨1038, of_decide_eq_true rfl⟩)))))))
(.reject ⟨850, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))
(.reject ⟨803, of_decide_eq_true rfl⟩))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.reject ⟨61, of_decide_eq_true rfl⟩))
(.reject ⟨53, of_decide_eq_true rfl⟩)))
(.reject ⟨51, of_decide_eq_true rfl⟩)))
(.reject ⟨46, of_decide_eq_true rfl⟩)))
(.reject ⟨1153, of_decide_eq_true rfl⟩))
(.reject ⟨948, of_decide_eq_true rfl⟩))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨372, of_decide_eq_true rfl⟩)
(.split ⟨150, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨204, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨260, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨385, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨769, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨240, of_decide_eq_true rfl⟩
(.split ⟨177, of_decide_eq_true rfl⟩
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨237, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨250, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨175, of_decide_eq_true rfl⟩
(.split ⟨176, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.split ⟨258, of_decide_eq_true rfl⟩
(.split ⟨262, of_decide_eq_true rfl⟩
(.split ⟨283, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨23, of_decide_eq_true rfl⟩)
(.accept ⟨28, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨24, of_decide_eq_true rfl⟩)
(.accept ⟨29, of_decide_eq_true rfl⟩))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩)))
(.reject ⟨166, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨802, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨803, of_decide_eq_true rfl⟩)
(.split ⟨186, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨33, of_decide_eq_true rfl⟩)
(.accept ⟨38, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨34, of_decide_eq_true rfl⟩)
(.accept ⟨39, of_decide_eq_true rfl⟩))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩)))
(.reject ⟨916, of_decide_eq_true rfl⟩)))))
(.reject ⟨1401, of_decide_eq_true rfl⟩))
(.reject ⟨1015, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨604, of_decide_eq_true rfl⟩))
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨1145, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1146, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨1147, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨207, of_decide_eq_true rfl⟩
(.reject ⟨1148, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1149, of_decide_eq_true rfl⟩)
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨25, of_decide_eq_true rfl⟩)
(.accept ⟨30, of_decide_eq_true rfl⟩))
(.reject ⟨1015, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨26, of_decide_eq_true rfl⟩)
(.accept ⟨31, of_decide_eq_true rfl⟩))))
(.reject ⟨166, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨802, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨803, of_decide_eq_true rfl⟩)
(.split ⟨186, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨35, of_decide_eq_true rfl⟩)
(.accept ⟨40, of_decide_eq_true rfl⟩))
(.reject ⟨1015, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨36, of_decide_eq_true rfl⟩)
(.accept ⟨41, of_decide_eq_true rfl⟩))))
(.reject ⟨916, of_decide_eq_true rfl⟩)))))
(.reject ⟨1420, of_decide_eq_true rfl⟩))))))
(.reject ⟨267, of_decide_eq_true rfl⟩)))))
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨50, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨299, of_decide_eq_true rfl⟩
(.reject ⟨52, of_decide_eq_true rfl⟩)
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨937, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨43, of_decide_eq_true rfl⟩)
(.accept ⟨44, of_decide_eq_true rfl⟩))
(.reject ⟨1422, of_decide_eq_true rfl⟩))
(.reject ⟨1401, of_decide_eq_true rfl⟩))
(.reject ⟨1015, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨604, of_decide_eq_true rfl⟩))
(.reject ⟨1145, of_decide_eq_true rfl⟩))
(.reject ⟨1038, of_decide_eq_true rfl⟩)))))))
(.reject ⟨850, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))
(.reject ⟨803, of_decide_eq_true rfl⟩))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.reject ⟨61, of_decide_eq_true rfl⟩))
(.reject ⟨54, of_decide_eq_true rfl⟩))
(.reject ⟨53, of_decide_eq_true rfl⟩)))
(.reject ⟨51, of_decide_eq_true rfl⟩)))
(.reject ⟨46, of_decide_eq_true rfl⟩)))
(.reject ⟨1386, of_decide_eq_true rfl⟩))
(.reject ⟨1254, of_decide_eq_true rfl⟩))
(.reject ⟨1246, of_decide_eq_true rfl⟩))
(.reject ⟨1227, of_decide_eq_true rfl⟩))
(.reject ⟨1188, of_decide_eq_true rfl⟩))
(.reject ⟨859, of_decide_eq_true rfl⟩))
(.reject ⟨857, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨1226, of_decide_eq_true rfl⟩))
(.reject ⟨1185, of_decide_eq_true rfl⟩))
(.reject ⟨1181, of_decide_eq_true rfl⟩))
(.reject ⟨647, of_decide_eq_true rfl⟩))
(.reject ⟨1164, of_decide_eq_true rfl⟩))
(.reject ⟨1082, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨667, of_decide_eq_true rfl⟩))
(.reject ⟨977, of_decide_eq_true rfl⟩))
(.reject ⟨975, of_decide_eq_true rfl⟩))
(.reject ⟨863, of_decide_eq_true rfl⟩))
(.reject ⟨862, of_decide_eq_true rfl⟩))
(.reject ⟨380, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨344, of_decide_eq_true rfl⟩))
(.reject ⟨661, of_decide_eq_true rfl⟩))
(.reject ⟨533, of_decide_eq_true rfl⟩))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨131, of_decide_eq_true rfl⟩))))
(.reject ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨375, of_decide_eq_true rfl⟩)))))
(.reject ⟨371, of_decide_eq_true rfl⟩)))
(.reject ⟨1183, of_decide_eq_true rfl⟩))
(.reject ⟨1113, of_decide_eq_true rfl⟩))
(.reject ⟨1019, of_decide_eq_true rfl⟩))
(.reject ⟨988, of_decide_eq_true rfl⟩))
(.reject ⟨847, of_decide_eq_true rfl⟩))
(.reject ⟨829, of_decide_eq_true rfl⟩))
(.reject ⟨434, of_decide_eq_true rfl⟩))
(.reject ⟨69, of_decide_eq_true rfl⟩))
(.reject ⟨20, of_decide_eq_true rfl⟩))
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨580, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨582, of_decide_eq_true rfl⟩)
(.split ⟨288, of_decide_eq_true rfl⟩
(.reject ⟨583, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.reject ⟨584, of_decide_eq_true rfl⟩)
(.split ⟨298, of_decide_eq_true rfl⟩
(.reject ⟨585, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨604, of_decide_eq_true rfl⟩)
(.split ⟨207, of_decide_eq_true rfl⟩
(.reject ⟨1033, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1146, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨1147, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨187, of_decide_eq_true rfl⟩
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨587, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨195, of_decide_eq_true rfl⟩
(.split ⟨161, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨4, of_decide_eq_true rfl⟩)
(.accept ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨988, of_decide_eq_true rfl⟩))
(.reject ⟨829, of_decide_eq_true rfl⟩))
(.reject ⟨589, of_decide_eq_true rfl⟩))
(.reject ⟨51, of_decide_eq_true rfl⟩)))
(.reject ⟨166, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))
(.reject ⟨69, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨802, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨803, of_decide_eq_true rfl⟩)
(.split ⟨186, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨588, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨14, of_decide_eq_true rfl⟩)
(.accept ⟨19, of_decide_eq_true rfl⟩)))
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨50, of_decide_eq_true rfl⟩)
(.accept ⟨22, of_decide_eq_true rfl⟩))
(.reject ⟨46, of_decide_eq_true rfl⟩)))
(.reject ⟨916, of_decide_eq_true rfl⟩)))))
(.reject ⟨1153, of_decide_eq_true rfl⟩))
(.reject ⟨948, of_decide_eq_true rfl⟩))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨372, of_decide_eq_true rfl⟩)
(.split ⟨150, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨204, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨260, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨385, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨769, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨240, of_decide_eq_true rfl⟩
(.split ⟨177, of_decide_eq_true rfl⟩
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.split ⟨223, of_decide_eq_true rfl⟩
(.split ⟨238, of_decide_eq_true rfl⟩
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨1145, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨588, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨237, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨250, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨175, of_decide_eq_true rfl⟩
(.split ⟨176, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.split ⟨258, of_decide_eq_true rfl⟩
(.split ⟨262, of_decide_eq_true rfl⟩
(.split ⟨283, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨195, of_decide_eq_true rfl⟩
(.split ⟨161, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨27, of_decide_eq_true rfl⟩)
(.accept ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨829, of_decide_eq_true rfl⟩))
(.reject ⟨589, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))
(.reject ⟨69, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨802, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨803, of_decide_eq_true rfl⟩)
(.split ⟨186, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨37, of_decide_eq_true rfl⟩)
(.accept ⟨42, of_decide_eq_true rfl⟩))
(.reject ⟨916, of_decide_eq_true rfl⟩)))))
(.reject ⟨1386, of_decide_eq_true rfl⟩))
(.reject ⟨1254, of_decide_eq_true rfl⟩))
(.reject ⟨1246, of_decide_eq_true rfl⟩))
(.reject ⟨1227, of_decide_eq_true rfl⟩))
(.reject ⟨1188, of_decide_eq_true rfl⟩))
(.reject ⟨859, of_decide_eq_true rfl⟩))
(.reject ⟨857, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨1226, of_decide_eq_true rfl⟩))
(.reject ⟨1185, of_decide_eq_true rfl⟩))
(.reject ⟨1181, of_decide_eq_true rfl⟩))
(.reject ⟨647, of_decide_eq_true rfl⟩))
(.reject ⟨1164, of_decide_eq_true rfl⟩)))
(.reject ⟨54, of_decide_eq_true rfl⟩)))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨1111, of_decide_eq_true rfl⟩))
(.reject ⟨1082, of_decide_eq_true rfl⟩))
(.reject ⟨989, of_decide_eq_true rfl⟩))
(.reject ⟨1020, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨667, of_decide_eq_true rfl⟩))
(.reject ⟨977, of_decide_eq_true rfl⟩))
(.reject ⟨975, of_decide_eq_true rfl⟩))
(.reject ⟨863, of_decide_eq_true rfl⟩))
(.reject ⟨862, of_decide_eq_true rfl⟩))
(.reject ⟨380, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨344, of_decide_eq_true rfl⟩))
(.reject ⟨661, of_decide_eq_true rfl⟩))
(.reject ⟨533, of_decide_eq_true rfl⟩))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨131, of_decide_eq_true rfl⟩))))
(.reject ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨375, of_decide_eq_true rfl⟩)))))
(.reject ⟨371, of_decide_eq_true rfl⟩))))))))
(.reject ⟨272, of_decide_eq_true rfl⟩))))))))))))))
(.reject ⟨1214, of_decide_eq_true rfl⟩))
(.reject ⟨572, of_decide_eq_true rfl⟩))
(.reject ⟨896, of_decide_eq_true rfl⟩))))
(.reject ⟨715, of_decide_eq_true rfl⟩))
(.reject ⟨634, of_decide_eq_true rfl⟩))
(.reject ⟨548, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked83 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 1310758732045057535817523050310719538028025104713264583484832839280497964045837591904352 cert83 = true := by
  decide +kernel
/-- The coverage subtree at node 84; `checked84` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert84 : Certificate 304 249 1790 := (.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨148, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨149, of_decide_eq_true rfl⟩)
(.split ⟨171, of_decide_eq_true rfl⟩
(.reject ⟨150, of_decide_eq_true rfl⟩)
(.split ⟨187, of_decide_eq_true rfl⟩
(.reject ⟨151, of_decide_eq_true rfl⟩)
(.split ⟨197, of_decide_eq_true rfl⟩
(.reject ⟨152, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.reject ⟨153, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨372, of_decide_eq_true rfl⟩)
(.split ⟨150, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨204, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨385, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨739, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨769, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨186, of_decide_eq_true rfl⟩
(.split ⟨179, of_decide_eq_true rfl⟩
(.reject ⟨980, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨865, of_decide_eq_true rfl⟩)
(.split ⟨260, of_decide_eq_true rfl⟩
(.reject ⟨866, of_decide_eq_true rfl⟩)
(.split ⟨196, of_decide_eq_true rfl⟩
(.reject ⟨981, of_decide_eq_true rfl⟩)
(.split ⟨258, of_decide_eq_true rfl⟩
(.reject ⟨987, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨1164, of_decide_eq_true rfl⟩)
(.split ⟨293, of_decide_eq_true rfl⟩
(.reject ⟨775, of_decide_eq_true rfl⟩)
(.split ⟨241, of_decide_eq_true rfl⟩
(.reject ⟨1165, of_decide_eq_true rfl⟩)
(.split ⟨237, of_decide_eq_true rfl⟩
(.reject ⟨1179, of_decide_eq_true rfl⟩)
(.split ⟨175, of_decide_eq_true rfl⟩
(.reject ⟨1188, of_decide_eq_true rfl⟩)
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨857, of_decide_eq_true rfl⟩)
(.split ⟨250, of_decide_eq_true rfl⟩
(.reject ⟨0, of_decide_eq_true rfl⟩)
(.split ⟨177, of_decide_eq_true rfl⟩
(.reject ⟨1226, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1409, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨74, of_decide_eq_true rfl⟩)
(.split ⟨161, of_decide_eq_true rfl⟩
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨223, of_decide_eq_true rfl⟩
(.split ⟨238, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨183, of_decide_eq_true rfl⟩
(.split ⟨217, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨240, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨45, of_decide_eq_true rfl⟩)
(.accept ⟨50, of_decide_eq_true rfl⟩))
(.reject ⟨1185, of_decide_eq_true rfl⟩))
(.reject ⟨822, of_decide_eq_true rfl⟩))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨380, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨332, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨46, of_decide_eq_true rfl⟩)
(.accept ⟨51, of_decide_eq_true rfl⟩))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩)))
(.reject ⟨1401, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨604, of_decide_eq_true rfl⟩))
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨1145, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1146, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨1147, of_decide_eq_true rfl⟩)
(.split ⟨207, of_decide_eq_true rfl⟩
(.reject ⟨1148, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1149, of_decide_eq_true rfl⟩)
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨47, of_decide_eq_true rfl⟩)
(.accept ⟨52, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨48, of_decide_eq_true rfl⟩)
(.accept ⟨53, of_decide_eq_true rfl⟩))))
(.reject ⟨1420, of_decide_eq_true rfl⟩)))))
(.reject ⟨267, of_decide_eq_true rfl⟩)))))
(.reject ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨1213, of_decide_eq_true rfl⟩))
(.reject ⟨1037, of_decide_eq_true rfl⟩))
(.reject ⟨1014, of_decide_eq_true rfl⟩))
(.reject ⟨520, of_decide_eq_true rfl⟩))
(.reject ⟨436, of_decide_eq_true rfl⟩))
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨219, of_decide_eq_true rfl⟩))
(.reject ⟨1074, of_decide_eq_true rfl⟩))
(.reject ⟨895, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨802, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨183, of_decide_eq_true rfl⟩
(.split ⟨217, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨55, of_decide_eq_true rfl⟩)
(.accept ⟨56, of_decide_eq_true rfl⟩))
(.reject ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨1212, of_decide_eq_true rfl⟩))
(.reject ⟨1037, of_decide_eq_true rfl⟩))
(.reject ⟨436, of_decide_eq_true rfl⟩))
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨219, of_decide_eq_true rfl⟩))
(.reject ⟨1052, of_decide_eq_true rfl⟩))
(.reject ⟨894, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨60, of_decide_eq_true rfl⟩)
(.accept ⟨61, of_decide_eq_true rfl⟩)))
(.reject ⟨1401, of_decide_eq_true rfl⟩))
(.reject ⟨1015, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨604, of_decide_eq_true rfl⟩))
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨1145, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1146, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨1147, of_decide_eq_true rfl⟩)
(.split ⟨207, of_decide_eq_true rfl⟩
(.reject ⟨1148, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1149, of_decide_eq_true rfl⟩)
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨183, of_decide_eq_true rfl⟩
(.split ⟨217, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.accept ⟨57, of_decide_eq_true rfl⟩)
(.accept ⟨58, of_decide_eq_true rfl⟩))
(.reject ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨1212, of_decide_eq_true rfl⟩))
(.reject ⟨1037, of_decide_eq_true rfl⟩))
(.reject ⟨1014, of_decide_eq_true rfl⟩))
(.reject ⟨520, of_decide_eq_true rfl⟩))
(.reject ⟨436, of_decide_eq_true rfl⟩))
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨219, of_decide_eq_true rfl⟩))
(.reject ⟨1052, of_decide_eq_true rfl⟩))
(.reject ⟨894, of_decide_eq_true rfl⟩))
(.split ⟨107, of_decide_eq_true rfl⟩
(.accept ⟨62, of_decide_eq_true rfl⟩)
(.accept ⟨63, of_decide_eq_true rfl⟩)))
(.reject ⟨1420, of_decide_eq_true rfl⟩)))))
(.reject ⟨267, of_decide_eq_true rfl⟩)))))))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨1113, of_decide_eq_true rfl⟩))
(.reject ⟨1019, of_decide_eq_true rfl⟩))
(.reject ⟨988, of_decide_eq_true rfl⟩))
(.reject ⟨847, of_decide_eq_true rfl⟩))
(.reject ⟨829, of_decide_eq_true rfl⟩))))
(.reject ⟨716, of_decide_eq_true rfl⟩))
(.reject ⟨571, of_decide_eq_true rfl⟩))
(.reject ⟨544, of_decide_eq_true rfl⟩))
(.reject ⟨434, of_decide_eq_true rfl⟩))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨69, of_decide_eq_true rfl⟩))
(.reject ⟨61, of_decide_eq_true rfl⟩))
(.reject ⟨20, of_decide_eq_true rfl⟩))
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨580, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨582, of_decide_eq_true rfl⟩)
(.split ⟨288, of_decide_eq_true rfl⟩
(.reject ⟨583, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.reject ⟨584, of_decide_eq_true rfl⟩)
(.split ⟨298, of_decide_eq_true rfl⟩
(.reject ⟨585, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨604, of_decide_eq_true rfl⟩)
(.split ⟨207, of_decide_eq_true rfl⟩
(.reject ⟨1033, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨1145, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1146, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨1147, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨588, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨74, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨195, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨161, of_decide_eq_true rfl⟩
(.split ⟨183, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨217, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨49, of_decide_eq_true rfl⟩)
(.accept ⟨54, of_decide_eq_true rfl⟩))
(.reject ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨1213, of_decide_eq_true rfl⟩))
(.reject ⟨1037, of_decide_eq_true rfl⟩))
(.reject ⟨1018, of_decide_eq_true rfl⟩))
(.reject ⟨1014, of_decide_eq_true rfl⟩))
(.reject ⟨520, of_decide_eq_true rfl⟩))
(.reject ⟨436, of_decide_eq_true rfl⟩))
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨219, of_decide_eq_true rfl⟩))
(.reject ⟨1074, of_decide_eq_true rfl⟩))
(.reject ⟨988, of_decide_eq_true rfl⟩))
(.reject ⟨895, of_decide_eq_true rfl⟩))
(.reject ⟨829, of_decide_eq_true rfl⟩))
(.reject ⟨716, of_decide_eq_true rfl⟩))
(.reject ⟨589, of_decide_eq_true rfl⟩))
(.reject ⟨571, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))
(.reject ⟨69, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨802, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨59, of_decide_eq_true rfl⟩)
(.accept ⟨64, of_decide_eq_true rfl⟩)))))))
(.reject ⟨545, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨50, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨299, of_decide_eq_true rfl⟩
(.reject ⟨52, of_decide_eq_true rfl⟩)
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨55, of_decide_eq_true rfl⟩)
(.split ⟨7, of_decide_eq_true rfl⟩
(.reject ⟨61, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨19, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.reject ⟨21, of_decide_eq_true rfl⟩)
(.accept ⟨65, of_decide_eq_true rfl⟩)))))
(.reject ⟨53, of_decide_eq_true rfl⟩)))
(.reject ⟨51, of_decide_eq_true rfl⟩))))
(.reject ⟨46, of_decide_eq_true rfl⟩))))))))
(.reject ⟨272, of_decide_eq_true rfl⟩))))))))))))))))))))))))))))
(.reject ⟨916, of_decide_eq_true rfl⟩))
(.reject ⟨131, of_decide_eq_true rfl⟩)))))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked84 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160049270293790720 1310758732045057535817523050310719538028025104713264583484832839280497964037041498882144 cert84 = true := by
  decide +kernel
/-- The coverage subtree at node 82; `checked82` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert82 : Certificate 304 249 1790 := .split ⟨43, of_decide_eq_true rfl⟩ cert83 cert84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked82 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 1310758732045057535817523050310719538028025104713264583484832839280497964037041498882144 cert82 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 1310758732045057535817523050310719538028025104713264583484832839280497964037041498882144 24444431716013833035221348260912537932617620723991235007633685392252575597160049270293790720 1310758732045057535817523050310719538028025104713264583484832839280497964045837591904352 ⟨43, of_decide_eq_true rfl⟩ cert83 cert84 (by decide +kernel) checked83 checked84
/-- The coverage subtree at node 85; `checked85` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert85 : Certificate 304 249 1790 := (.reject ⟨129, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked85 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040508560506880 1310758732045057535817523050310719538028025104713264583484832839280497964037007139143776 cert85 = true := by
  decide +kernel
/-- The coverage subtree at node 81; `checked81` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert81 : Certificate 304 249 1790 := .split ⟨35, of_decide_eq_true rfl⟩ cert82 cert85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked81 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 1310758732045057535817523050310719538028025104713264583484832839280497964037007139143776 cert81 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 1310758732045057535817523050310719538028025104713264583484832839280497964037007139143776 24444431716013833035221348260912537932617620723991235007633685392252575597160040508560506880 1310758732045057535817523050310719538028025104713264583484832839280497964037041498882144 ⟨35, of_decide_eq_true rfl⟩ cert82 cert85 (by decide +kernel) checked82 checked85
/-- The coverage subtree at node 86; `checked86` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert86 : Certificate 304 249 1790 := (.reject ⟨1400, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked86 : Certificate.checkMask projection candidates clauses 24445426362486652608505659025408831574297821636292829703068566320206361916154065540951834624 316112259225484251506758554017077857827112803118569148603904885494178970011940388077664 cert86 = true := by
  decide +kernel
/-- The coverage subtree at node 80; `checked80` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert80 : Certificate 304 249 1790 := .split ⟨289, of_decide_eq_true rfl⟩ cert81 cert86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked80 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 316112259225484251506758554017077857827112803118569148603904885494178970011940388077664 cert80 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 316112259225484251506758554017077857827112803118569148603904885494178970011940388077664 24445426362486652608505659025408831574297821636292829703068566320206361916154065540951834624 1310758732045057535817523050310719538028025104713264583484832839280497964037007139143776 ⟨289, of_decide_eq_true rfl⟩ cert81 cert86 (by decide +kernel) checked81 checked86
/-- The coverage subtree at node 87; `checked87` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert87 : Certificate 304 249 1790 := (.reject ⟨352, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked87 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575744733993063877181440 316112259225484251506758554017077857827112803118569148603904885494031396059350711664736 cert87 = true := by
  decide +kernel
/-- The coverage subtree at node 79; `checked79` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert79 : Certificate 304 249 1790 := .split ⟨67, of_decide_eq_true rfl⟩ cert80 cert87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked79 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 316112259225484251506758554017077857827112803118569148603904885494031396059350711664736 cert79 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 316112259225484251506758554017077857827112803118569148603904885494031396059350711664736 24444431716013833035221348260912537932617620723991235007633685392252575744733993063877181440 316112259225484251506758554017077857827112803118569148603904885494178970011940388077664 ⟨67, of_decide_eq_true rfl⟩ cert80 cert87 (by decide +kernel) checked80 checked87
/-- The coverage subtree at node 88; `checked88` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert88 : Certificate 304 249 1790 := (.reject ⟨1243, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked88 : Certificate.checkMask projection candidates clauses 24444431716013948827310585577107961503602629411899088277618351032816615054744048387330408448 316112259109692162269442358593506872818424895265299163938264321454573812051437582024800 cert88 = true := by
  decide +kernel
/-- The coverage subtree at node 78; `checked78` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert78 : Certificate 304 249 1790 := .split ⟨256, of_decide_eq_true rfl⟩ cert79 cert88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked78 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 316112259109692162269442358593506872818424895265299163938264321454573812051437582024800 cert78 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 316112259109692162269442358593506872818424895265299163938264321454573812051437582024800 24444431716013948827310585577107961503602629411899088277618351032816615054744048387330408448 316112259225484251506758554017077857827112803118569148603904885494031396059350711664736 ⟨256, of_decide_eq_true rfl⟩ cert79 cert88 (by decide +kernel) checked79 checked88
/-- The coverage subtree at node 89; `checked89` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert89 : Certificate 304 249 1790 := (.reject ⟨762, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked89 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620724169640969221930377384861343341227366248611840 316112259109692162269442358593506872818424716859337575693279189168827630864545534181472 cert89 = true := by
  decide +kernel
/-- The coverage subtree at node 77; `checked77` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert77 : Certificate 304 249 1790 := .split ⟨147, of_decide_eq_true rfl⟩ cert78 cert89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked77 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 316112259109692162269442358593506872818424716859337575693279189168827630864545534181472 cert77 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 316112259109692162269442358593506872818424716859337575693279189168827630864545534181472 24444431716013833035221348260912537932617620724169640969221930377384861343341227366248611840 316112259109692162269442358593506872818424895265299163938264321454573812051437582024800 ⟨147, of_decide_eq_true rfl⟩ cert78 cert89 (by decide +kernel) checked78 checked89
/-- The coverage subtree at node 90; `checked90` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert90 : Certificate 304 249 1790 := (.reject ⟨758, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked90 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620724080437988427807884818718470250633920224690176 316112259109692162269442358593506872818424627656356781570786623025954540271099510259808 cert90 = true := by
  decide +kernel
/-- The coverage subtree at node 76; `checked76` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert76 : Certificate 304 249 1790 := .split ⟨146, of_decide_eq_true rfl⟩ cert77 cert90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked76 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 316112259109692162269442358593506872818424627656356781570786623025954540271099510259808 cert76 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 316112259109692162269442358593506872818424627656356781570786623025954540271099510259808 24444431716013833035221348260912537932617620724080437988427807884818718470250633920224690176 316112259109692162269442358593506872818424716859337575693279189168827630864545534181472 ⟨146, of_decide_eq_true rfl⟩ cert77 cert90 (by decide +kernel) checked77 checked90
/-- The coverage subtree at node 91; `checked91` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert91 : Certificate 304 249 1790 := (.reject ⟨743, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked91 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991931905921139474225748588356060735497830400 316112259109692162269442358593506872818424626959458494116704649852963344250838213197920 cert91 = true := by
  decide +kernel
/-- The coverage subtree at node 75; `checked75` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert75 : Certificate 304 249 1790 := .split ⟨139, of_decide_eq_true rfl⟩ cert76 cert91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked75 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 316112259109692162269442358593506872818424626959458494116704649852963344250838213197920 cert75 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 316112259109692162269442358593506872818424626959458494116704649852963344250838213197920 24444431716013833035221348260912537932617620723991931905921139474225748588356060735497830400 316112259109692162269442358593506872818424627656356781570786623025954540271099510259808 ⟨139, of_decide_eq_true rfl⟩ cert76 cert91 (by decide +kernel) checked76 checked91
/-- The coverage subtree at node 92; `checked92` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert92 : Certificate 304 249 1790 := (.reject ⟨746, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked92 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723994022600783501720145267561944121519389016064 316112259109692162269442358593506872818424624171865344300376757160998560169793024950368 cert92 = true := by
  decide +kernel
/-- The coverage subtree at node 74; `checked74` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert74 : Certificate 304 249 1790 := .split ⟨141, of_decide_eq_true rfl⟩ cert75 cert92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked74 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 316112259109692162269442358593506872818424624171865344300376757160998560169793024950368 cert74 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 316112259109692162269442358593506872818424624171865344300376757160998560169793024950368 24444431716013833035221348260912537932617620723994022600783501720145267561944121519389016064 316112259109692162269442358593506872818424626959458494116704649852963344250838213197920 ⟨141, of_decide_eq_true rfl⟩ cert75 cert92 (by decide +kernel) checked75 checked92
/-- The coverage subtree at node 93; `checked93` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert93 : Certificate 304 249 1790 := (.reject ⟨752, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked93 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620724002385380232950703823343456296364654953758720 316112259109692162269442358593506872818424613021492745035065186393139423845612271960160 cert93 = true := by
  decide +kernel
/-- The coverage subtree at node 73; `checked73` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert73 : Certificate 304 249 1790 := .split ⟨143, of_decide_eq_true rfl⟩ cert74 cert93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked73 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 316112259109692162269442358593506872818424613021492745035065186393139423845612271960160 cert73 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 316112259109692162269442358593506872818424613021492745035065186393139423845612271960160 24444431716013833035221348260912537932617620724002385380232950703823343456296364654953758720 316112259109692162269442358593506872818424624171865344300376757160998560169793024950368 ⟨143, of_decide_eq_true rfl⟩ cert74 cert93 (by decide +kernel) checked74 checked93
/-- The coverage subtree at node 94; `checked94` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert94 : Certificate 304 249 1790 := (.reject ⟨1389, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked94 : Certificate.checkMask projection candidates clauses 24444493881418384258551617683693556285222633281010084676098365450249687242097167040872710144 253946854558468832000019577575154267805867594171824280355007189281494486719045600018528 cert94 = true := by
  decide +kernel
/-- The coverage subtree at node 72; `checked72` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert72 : Certificate 304 249 1790 := .split ⟨285, of_decide_eq_true rfl⟩ cert73 cert94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked72 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253946854558468832000019577575154267805867594171824280355007189281494486719045600018528 cert72 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253946854558468832000019577575154267805867594171824280355007189281494486719045600018528 24444493881418384258551617683693556285222633281010084676098365450249687242097167040872710144 316112259109692162269442358593506872818424613021492745035065186393139423845612271960160 ⟨285, of_decide_eq_true rfl⟩ cert73 cert94 (by decide +kernel) checked73 checked94
/-- The coverage subtree at node 95; `checked95` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert95 : Certificate 304 249 1790 := (.reject ⟨1157, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked95 : Certificate.checkMask projection candidates clauses 24444431716013833035235151753606119060192490235715789058538587610196916370270365522648367104 253946854558468818196526883994026692936355869617773375452789244940721376393997152419936 cert95 = true := by
  decide +kernel
/-- The coverage subtree at node 71; `checked71` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert71 : Certificate 304 249 1790 := .split ⟨233, of_decide_eq_true rfl⟩ cert72 cert95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked71 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253946854558468818196526883994026692936355869617773375452789244940721376393997152419936 cert71 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253946854558468818196526883994026692936355869617773375452789244940721376393997152419936 24444431716013833035235151753606119060192490235715789058538587610196916370270365522648367104 253946854558468832000019577575154267805867594171824280355007189281494486719045600018528 ⟨233, of_decide_eq_true rfl⟩ cert72 cert95 (by decide +kernel) checked72 checked95
/-- The coverage subtree at node 96; `checked96` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert96 : Certificate 304 249 1790 := (.reject ⟨1025, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked96 : Certificate.checkMask projection candidates clauses 24444431716013833035221348261323914071947922234529977303273023018498259563568435440037920768 253946854558468818196526472617887362634845330875477736115162999256754967999031315267680 cert96 = true := by
  decide +kernel
/-- The coverage subtree at node 70; `checked70` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert70 : Certificate 304 249 1790 := .split ⟨208, of_decide_eq_true rfl⟩ cert71 cert96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked70 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253946854558468818196526472617887362634845330875477736115162999256754967999031315267680 cert70 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253946854558468818196526472617887362634845330875477736115162999256754967999031315267680 24444431716013833035221348261323914071947922234529977303273023018498259563568435440037920768 253946854558468818196526883994026692936355869617773375452789244940721376393997152419936 ⟨208, of_decide_eq_true rfl⟩ cert71 cert96 (by decide +kernel) checked71 checked96
/-- The coverage subtree at node 97; `checked97` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert97 : Certificate 304 249 1790 := (.reject ⟨1354, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked97 : Certificate.checkMask projection candidates clauses 24444431837430638799329415193378907109087552389141662448392405470490851205841558299526299648 253825437752704710129594006248710892703180180448036977395084760981146286481205989736544 cert97 = true := by
  decide +kernel
/-- The coverage subtree at node 69; `checked69` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert69 : Certificate 304 249 1790 := .split ⟨276, of_decide_eq_true rfl⟩ cert70 cert97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked69 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253825437752704710129594006248710892703180180448036977395084760981146286481205989736544 cert69 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253825437752704710129594006248710892703180180448036977395084760981146286481205989736544 24444431837430638799329415193378907109087552389141662448392405470490851205841558299526299648 253946854558468818196526472617887362634845330875477736115162999256754967999031315267680 ⟨276, of_decide_eq_true rfl⟩ cert70 cert97 (by decide +kernel) checked70 checked97
/-- The coverage subtree at node 98; `checked98` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert98 : Certificate 304 249 1790 := (.reject ⟨1347, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked98 : Certificate.checkMask projection candidates clauses 24444431776722235917275381727145722520852586556566448728013045431371713401500799386863534080 253764729349822656096127773064122657737347605234316598035045641843341945722293326970976 cert98 = true := by
  decide +kernel
/-- The coverage subtree at node 68; `checked68` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert68 : Certificate 304 249 1790 := .split ⟨275, of_decide_eq_true rfl⟩ cert69 cert98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked68 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764729349822656096127773064122657737347605234316598035045641843341945722293326970976 cert68 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764729349822656096127773064122657737347605234316598035045641843341945722293326970976 24444431776722235917275381727145722520852586556566448728013045431371713401500799386863534080 253825437752704710129594006248710892703180180448036977395084760981146286481205989736544 ⟨275, of_decide_eq_true rfl⟩ cert69 cert98 (by decide +kernel) checked69 checked98
/-- The coverage subtree at node 99; `checked99` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert99 : Certificate 304 249 1790 := (.reject ⟨1129, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked99 : Certificate.checkMask projection candidates clauses 24444431716013833035221563940485875137735978060111931164679074489407955921739889303082762240 253764729349822655880448199726917539380011484538159552645948486463017365873464444977248 cert99 = true := by
  decide +kernel
/-- The coverage subtree at node 67; `checked67` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert67 : Certificate 304 249 1790 := .split ⟨227, of_decide_eq_true rfl⟩ cert68 cert99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked67 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764729349822655880448199726917539380011484538159552645948486463017365873464444977248 cert67 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764729349822655880448199726917539380011484538159552645948486463017365873464444977248 24444431716013833035221563940485875137735978060111931164679074489407955921739889303082762240 253764729349822656096127773064122657737347605234316598035045641843341945722293326970976 ⟨227, of_decide_eq_true rfl⟩ cert68 cert99 (by decide +kernel) checked68 checked99
/-- The coverage subtree at node 100; `checked100` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert100 : Certificate 304 249 1790 := (.reject ⟨1286, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked100 : Certificate.checkMask projection candidates clauses 24444431716043475810066101206940972104779844828401672123708089376646676738666066235388592128 253764699707047811127502171292745377155907074101043478241964092361875859847703257153632 cert100 = true := by
  decide +kernel
/-- The coverage subtree at node 66; `checked66` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert66 : Certificate 304 249 1790 := .split ⟨264, of_decide_eq_true rfl⟩ cert67 cert100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked66 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811127502171292745377155907074101043478241964092361875859847703257153632 cert66 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811127502171292745377155907074101043478241964092361875859847703257153632 24444431716043475810066101206940972104779844828401672123708089376646676738666066235388592128 253764729349822655880448199726917539380011484538159552645948486463017365873464444977248 ⟨264, of_decide_eq_true rfl⟩ cert67 cert100 (by decide +kernel) checked67 checked100
/-- The coverage subtree at node 101; `checked101` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert101 : Certificate 304 249 1790 := (.reject ⟨1126, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked101 : Certificate.checkMask projection candidates clauses 24444431716013833035221375220859205083257415391006322027264359029396998137732521577811017728 253764699707047811100542224625594737361240059014023847568326947939335287366599646904416 cert101 = true := by
  decide +kernel
/-- The coverage subtree at node 65; `checked65` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert65 : Certificate 304 249 1790 := .split ⟨224, of_decide_eq_true rfl⟩ cert66 cert101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked65 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542224625594737361240059014023847568326947939335287366599646904416 cert65 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542224625594737361240059014023847568326947939335287366599646904416 24444431716013833035221375220859205083257415391006322027264359029396998137732521577811017728 253764699707047811127502171292745377155907074101043478241964092361875859847703257153632 ⟨224, of_decide_eq_true rfl⟩ cert66 cert101 (by decide +kernel) checked66 checked101
/-- The coverage subtree at node 102; `checked102` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert102 : Certificate 304 249 1790 := (.reject ⟨1005, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked102 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260914144870661879714266776969726026554855097800153823267036069888 253764699707047811100542223018656693102249783472061755227164345417132293583806811603040 cert102 = true := by
  decide +kernel
/-- The coverage subtree at node 64; `checked64` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert64 : Certificate 304 249 1790 := .split ⟨200, of_decide_eq_true rfl⟩ cert65 cert102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked64 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018656693102249783472061755227164345417132293583806811603040 cert64 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018656693102249783472061755227164345417132293583806811603040 24444431716013833035221348260914144870661879714266776969726026554855097800153823267036069888 253764699707047811100542224625594737361240059014023847568326947939335287366599646904416 ⟨200, of_decide_eq_true rfl⟩ cert65 cert102 (by decide +kernel) checked65 checked102
/-- The coverage subtree at node 103; `checked103` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert103 : Certificate 304 249 1790 := (.reject ⟨882, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked103 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537935682611805723012724350379446553193964397518718567972864 253764699707047811100542223018653628111168051694345038533110044798765056105562444398688 cert103 = true := by
  decide +kernel
/-- The coverage subtree at node 63; `checked63` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert63 : Certificate 304 249 1790 := .split ⟨181, of_decide_eq_true rfl⟩ cert64 cert103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked63 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653628111168051694345038533110044798765056105562444398688 cert63 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653628111168051694345038533110044798765056105562444398688 24444431716013833035221348260912537935682611805723012724350379446553193964397518718567972864 253764699707047811100542223018656693102249783472061755227164345417132293583806811603040 ⟨181, of_decide_eq_true rfl⟩ cert64 cert103 (by decide +kernel) checked64 checked103
/-- The coverage subtree at node 104; `checked104` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert104 : Certificate 304 249 1790 := (.reject ⟨844, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked104 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617994868410391718780745535569750965613072392931770368 253764699707047811100542223018653627737023632537633891472966727623396603073643713396832 cert104 = true := by
  decide +kernel
/-- The coverage subtree at node 62; `checked62` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert62 : Certificate 304 249 1790 := .split ⟨168, of_decide_eq_true rfl⟩ cert63 cert104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked62 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627737023632537633891472966727623396603073643713396832 cert62 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627737023632537633891472966727623396603073643713396832 24444431716013833035221348260912537932617994868410391718780745535569750965613072392931770368 253764699707047811100542223018653628111168051694345038533110044798765056105562444398688 ⟨168, of_decide_eq_true rfl⟩ cert63 cert104 (by decide +kernel) checked63 checked104
/-- The coverage subtree at node 105; `checked105` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert105 : Certificate 304 249 1790 := (.reject ⟨843, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked105 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617807796200813363207215463911163281386556433566269440 253764699707047811100542223018653627549951422959278317942895069035712376557684347895904 cert105 = true := by
  decide +kernel
/-- The coverage subtree at node 61; `checked61` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert61 : Certificate 304 249 1790 := .split ⟨167, of_decide_eq_true rfl⟩ cert62 cert105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked61 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627549951422959278317942895069035712376557684347895904 cert61 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627549951422959278317942895069035712376557684347895904 24444431716013833035221348260912537932617807796200813363207215463911163281386556433566269440 253764699707047811100542223018653627737023632537633891472966727623396603073643713396832 ⟨167, of_decide_eq_true rfl⟩ cert62 cert105 (by decide +kernel) checked62 checked105
/-- The coverage subtree at node 106; `checked106` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert106 : Certificate 304 249 1790 := (.reject ⟨841, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked106 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617714260096024185420450428081869439273298453883518976 253764699707047811100542223018653627456415318170100531177859239741870263299704665145440 cert106 = true := by
  decide +kernel
/-- The coverage subtree at node 60; `checked60` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert60 : Certificate 304 249 1790 := .split ⟨166, of_decide_eq_true rfl⟩ cert61 cert106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked60 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627456415318170100531177859239741870263299704665145440 cert60 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627456415318170100531177859239741870263299704665145440 24444431716013833035221348260912537932617714260096024185420450428081869439273298453883518976 253764699707047811100542223018653627549951422959278317942895069035712376557684347895904 ⟨166, of_decide_eq_true rfl⟩ cert61 cert106 (by decide +kernel) checked61 checked106
/-- The coverage subtree at node 107; `checked107` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert107 : Certificate 304 249 1790 := (.reject ⟨833, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked107 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617626569997784331245358206991906462292119097930940416 253764699707047811100542223018653627450569311620776919505044500411005131221080934973536 cert107 = true := by
  decide +kernel
/-- The coverage subtree at node 59; `checked59` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert59 : Certificate 304 249 1790 := .split ⟨162, of_decide_eq_true rfl⟩ cert60 cert107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked59 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627450569311620776919505044500411005131221080934973536 cert59 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627450569311620776919505044500411005131221080934973536 24444431716013833035221348260912537932617626569997784331245358206991906462292119097930940416 253764699707047811100542223018653627456415318170100531177859239741870263299704665145440 ⟨162, of_decide_eq_true rfl⟩ cert60 cert107 (by decide +kernel) checked60 checked107
/-- The coverage subtree at node 108; `checked108` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert108 : Certificate 304 249 1790 := (.reject ⟨839, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked108 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617667492043629596527067910167222518216669464042143744 253764699707047811100542223018653627403801259226188026122526585764084074592091093598304 cert108 = true := by
  decide +kernel
/-- The coverage subtree at node 58; `checked58` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert58 : Certificate 304 249 1790 := .split ⟨165, of_decide_eq_true rfl⟩ cert59 cert108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked58 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627403801259226188026122526585764084074592091093598304 cert58 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627403801259226188026122526585764084074592091093598304 24444431716013833035221348260912537932617667492043629596527067910167222518216669464042143744 253764699707047811100542223018653627450569311620776919505044500411005131221080934973536 ⟨165, of_decide_eq_true rfl⟩ cert59 cert108 (by decide +kernel) checked59 checked108
/-- The coverage subtree at node 109; `checked109` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert109 : Certificate 304 249 1790 := (.reject ⟨828, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked109 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617622185492872338536603595937408313443060130133311488 253764699707047811100542223018653627402339757588857123204322900931367791572435161055328 cert109 = true := by
  decide +kernel
/-- The coverage subtree at node 57; `checked57` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert57 : Certificate 304 249 1790 := .split ⟨160, of_decide_eq_true rfl⟩ cert58 cert109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked57 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627402339757588857123204322900931367791572435161055328 cert57 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627402339757588857123204322900931367791572435161055328 24444431716013833035221348260912537932617622185492872338536603595937408313443060130133311488 253764699707047811100542223018653627403801259226188026122526585764084074592091093598304 ⟨160, of_decide_eq_true rfl⟩ cert58 cert109 (by decide +kernel) checked58 checked109
/-- The coverage subtree at node 110; `checked110` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert110 : Certificate 304 249 1790 := (.reject ⟨827, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked110 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617621454742053673085144494094991955301550302167040000 253764699707047811100542223018653627401609006770191671745221058515009650062607194783840 cert110 = true := by
  decide +kernel
/-- The coverage subtree at node 56; `checked56` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert56 : Certificate 304 249 1790 := .split ⟨159, of_decide_eq_true rfl⟩ cert57 cert110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked56 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627401609006770191671745221058515009650062607194783840 cert56 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627401609006770191671745221058515009650062607194783840 24444431716013833035221348260912537932617621454742053673085144494094991955301550302167040000 253764699707047811100542223018653627402339757588857123204322900931367791572435161055328 ⟨159, of_decide_eq_true rfl⟩ cert57 cert110 (by decide +kernel) checked57 checked110
/-- The coverage subtree at node 111; `checked111` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert111 : Certificate 304 249 1790 := (.reject ⟨837, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked111 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617644108017432302080376651209899057688354969121456128 253764699707047811100542223018653627378224980572897225053962101191549121748112274096224 cert111 = true := by
  decide +kernel
/-- The coverage subtree at node 55; `checked55` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert55 : Certificate 304 249 1790 := .split ⟨164, of_decide_eq_true rfl⟩ cert56 cert111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked55 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627378224980572897225053962101191549121748112274096224 cert55 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627378224980572897225053962101191549121748112274096224 24444431716013833035221348260912537932617644108017432302080376651209899057688354969121456128 253764699707047811100542223018653627401609006770191671745221058515009650062607194783840 ⟨164, of_decide_eq_true rfl⟩ cert56 cert111 (by decide +kernel) checked56 checked111
/-- The coverage subtree at node 112; `checked112` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert112 : Certificate 304 249 1790 := (.reject ⟨835, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked112 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617632416004333654857031021731237327424197721661112320 253764699707047811100542223018653627366532967474250001708332622529818857590864813752416 cert112 = true := by
  decide +kernel
/-- The coverage subtree at node 54; `checked54` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert54 : Certificate 304 249 1790 := .split ⟨163, of_decide_eq_true rfl⟩ cert55 cert112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked54 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627366532967474250001708332622529818857590864813752416 cert54 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627366532967474250001708332622529818857590864813752416 24444431716013833035221348260912537932617632416004333654857031021731237327424197721661112320 253764699707047811100542223018653627378224980572897225053962101191549121748112274096224 ⟨163, of_decide_eq_true rfl⟩ cert55 cert112 (by decide +kernel) checked55 checked112
/-- The coverage subtree at node 113; `checked113` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert113 : Certificate 304 249 1790 := (.reject ⟨826, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked113 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617621089366644340359414943173783776230795388183904256 253764699707047811100542223018653627366167592064917275978781701321639786835950830616672 cert113 = true := by
  decide +kernel
/-- The coverage subtree at node 53; `checked53` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert53 : Certificate 304 249 1790 := .split ⟨158, of_decide_eq_true rfl⟩ cert54 cert113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked53 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627366167592064917275978781701321639786835950830616672 cert53 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627366167592064917275978781701321639786835950830616672 24444431716013833035221348260912537932617621089366644340359414943173783776230795388183904256 253764699707047811100542223018653627366532967474250001708332622529818857590864813752416 ⟨158, of_decide_eq_true rfl⟩ cert54 cert113 (by decide +kernel) checked54 checked113
/-- The coverage subtree at node 114; `checked114` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert114 : Certificate 304 249 1790 := (.reject ⟨624, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked114 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007799838891725690081273016356735811584 253764699707047811100542223018653627366167592064917109825282228207155673860068295573600 cert114 = true := by
  decide +kernel
/-- The coverage subtree at node 52; `checked52` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert52 : Certificate 304 249 1790 := .split ⟨117, of_decide_eq_true rfl⟩ cert53 cert114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked52 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627366167592064917109825282228207155673860068295573600 cert52 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627366167592064917109825282228207155673860068295573600 24444431716013833035221348260912537932617620723991235007799838891725690081273016356735811584 253764699707047811100542223018653627366167592064917275978781701321639786835950830616672 ⟨117, of_decide_eq_true rfl⟩ cert53 cert114 (by decide +kernel) checked53 checked114
/-- The coverage subtree at node 115; `checked115` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert115 : Certificate 304 249 1790 := (.reject ⟨613, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked115 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007636281540681843010974305722365378560 253764699707047811100542223018653627366167592064917107229133798939741859594820130963552 cert115 = true := by
  decide +kernel
/-- The coverage subtree at node 51; `checked51` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert51 : Certificate 304 249 1790 := .split ⟨111, of_decide_eq_true rfl⟩ cert52 cert115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked51 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627366167592064917107229133798939741859594820130963552 cert51 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627366167592064917107229133798939741859594820130963552 24444431716013833035221348260912537932617620723991235007636281540681843010974305722365378560 253764699707047811100542223018653627366167592064917109825282228207155673860068295573600 ⟨111, of_decide_eq_true rfl⟩ cert52 cert115 (by decide +kernel) checked52 checked115
/-- The coverage subtree at node 116; `checked116` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert116 : Certificate 304 249 1790 := (.reject ⟨614, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked116 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007638877689111110424788570970529988608 253764699707047811100542223018653627366167592064917102036836940404914231064323801743456 cert116 = true := by
  decide +kernel
/-- The coverage subtree at node 50; `checked50` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert50 : Certificate 304 249 1790 := .split ⟨112, of_decide_eq_true rfl⟩ cert51 cert116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked50 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627366167592064917102036836940404914231064323801743456 cert50 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627366167592064917102036836940404914231064323801743456 24444431716013833035221348260912537932617620723991235007638877689111110424788570970529988608 253764699707047811100542223018653627366167592064917107229133798939741859594820130963552 ⟨112, of_decide_eq_true rfl⟩ cert51 cert116 (by decide +kernel) checked51 checked116
/-- The coverage subtree at node 117; `checked117` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert117 : Certificate 304 249 1790 := (.reject ⟨606, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked117 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007634009910806234023886823630221344768 253764699707047811100542223018653627366167592064917101712318386746487504281167781167200 cert117 = true := by
  decide +kernel
/-- The coverage subtree at node 49; `checked49` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert49 : Certificate 304 249 1790 := .split ⟨108, of_decide_eq_true rfl⟩ cert50 cert117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked49 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627366167592064917101712318386746487504281167781167200 cert49 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627366167592064917101712318386746487504281167781167200 24444431716013833035221348260912537932617620723991235007634009910806234023886823630221344768 253764699707047811100542223018653627366167592064917102036836940404914231064323801743456 ⟨108, of_decide_eq_true rfl⟩ cert50 cert117 (by decide +kernel) checked50 checked117
/-- The coverage subtree at node 118; `checked118` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert118 : Certificate 304 249 1790 := (.reject ⟨519, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked118 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685393490515636445420749099892736 253764699707047811100542223018653627366167592064917101712317148806448218900892882042976 cert118 = true := by
  decide +kernel
/-- The coverage subtree at node 48; `checked48` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert48 : Certificate 304 249 1790 := .split ⟨90, of_decide_eq_true rfl⟩ cert49 cert118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked48 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627366167592064917101712317148806448218900892882042976 cert48 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627366167592064917101712317148806448218900892882042976 24444431716013833035221348260912537932617620723991235007633685393490515636445420749099892736 253764699707047811100542223018653627366167592064917101712318386746487504281167781167200 ⟨90, of_decide_eq_true rfl⟩ cert49 cert118 (by decide +kernel) checked49 checked118
/-- The coverage subtree at node 119; `checked119` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert119 : Certificate 304 249 1790 := (.reject ⟨132, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked119 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040611639721984 253764699707047811100542223018653627366167592064917101712317148806448218900755443089504 cert119 = true := by
  decide +kernel
/-- The coverage subtree at node 47; `checked47` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert47 : Certificate 304 249 1790 := .split ⟨37, of_decide_eq_true rfl⟩ cert48 cert119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked47 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627366167592064917101712317148806448218900755443089504 cert47 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764699707047811100542223018653627366167592064917101712317148806448218900755443089504 24444431716013833035221348260912537932617620723991235007633685392252575597160040611639721984 253764699707047811100542223018653627366167592064917101712317148806448218900892882042976 ⟨37, of_decide_eq_true rfl⟩ cert48 cert119 (by decide +kernel) checked48 checked119
/-- The coverage subtree at node 126; `checked126` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert126 : Certificate 304 249 1790 := (.reject ⟨734, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked126 : Certificate.checkMask projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405384729208246563703357440 253764462564849053076973995545276329573332308611544649457730974722682185059402600743136 cert126 = true := by
  decide +kernel
/-- The coverage subtree at node 128; `checked128` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert128 : Certificate 304 249 1790 := (.reject ⟨74, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked128 : Certificate.checkMask projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405384729208246563703619584 253764462564849053076973995545276329573332308611544649457730974722682185059402601005280 cert128 = true := by
  decide +kernel
/-- The coverage subtree at node 132; `checked132` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert132 : Certificate 304 249 1790 := (.reject ⟨1307, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked132 : Certificate.checkMask projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405384729208246563704143872 253764462564849053076973995947010840641002880771696978379428995320896954448069968068832 cert132 = true := by
  decide +kernel
/-- The coverage subtree at node 134; `checked134` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert134 : Certificate 304 249 1790 := (.reject ⟨432, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked134 : Certificate.checkMask projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405686960663150220997820416 253764581135948432088758109683699489537420522520161275995366571423231523647457425686752 cert134 = true := by
  decide +kernel
/-- The coverage subtree at node 145; `checked145` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert145 : Certificate 304 249 1790 := (.reject ⟨1308, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked145 : Certificate.checkMask projection candidates clauses 24444431716369546333358383613253747998564309976916480400526533204982091526687253265749114880 253764462564849053077215949394458828288810682920016602550168036376963597367321456345328 cert145 = true := by
  decide +kernel
/-- The coverage subtree at node 161; `checked161` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert161 : Certificate 304 249 1790 := (.reject ⟨1309, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked161 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764521879346792499420801597259965147533041743816490461618294100012937644708418617840 cert161 = true := by
  decide +kernel
/-- The coverage subtree at node 166; `checked166` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert166 : Certificate 304 249 1790 := (.reject ⟨1314, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked166 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815232691678753029675332884651473371136 253764462593797102996898738062309470673657597755461878564603885507789553641265329930736 cert166 = true := by
  decide +kernel
/-- The coverage subtree at node 193; `checked193` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert193 : Certificate 304 249 1790 := (.split ⟨187, of_decide_eq_true rfl⟩
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨150, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨256, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨264, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨938, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨66, of_decide_eq_true rfl⟩)
(.accept ⟨71, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨126, of_decide_eq_true rfl⟩)
(.accept ⟨130, of_decide_eq_true rfl⟩)))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨332, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨67, of_decide_eq_true rfl⟩)
(.accept ⟨72, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨127, of_decide_eq_true rfl⟩)
(.accept ⟨131, of_decide_eq_true rfl⟩)))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩))))
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨937, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨276, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.reject ⟨1158, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1350, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1351, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1352, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨538, of_decide_eq_true rfl⟩)
(.split ⟨226, of_decide_eq_true rfl⟩
(.reject ⟨1353, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1355, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨1356, of_decide_eq_true rfl⟩)
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1357, of_decide_eq_true rfl⟩)
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨156, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨284, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨128, of_decide_eq_true rfl⟩)
(.accept ⟨132, of_decide_eq_true rfl⟩))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨332, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨129, of_decide_eq_true rfl⟩)
(.accept ⟨133, of_decide_eq_true rfl⟩))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩)))
(.reject ⟨915, of_decide_eq_true rfl⟩))
(.reject ⟨1196, of_decide_eq_true rfl⟩))
(.reject ⟨1359, of_decide_eq_true rfl⟩))
(.reject ⟨819, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨797, of_decide_eq_true rfl⟩))
(.reject ⟨767, of_decide_eq_true rfl⟩))
(.reject ⟨1358, of_decide_eq_true rfl⟩)))
(.reject ⟨1036, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨279, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1349, of_decide_eq_true rfl⟩)))
(.reject ⟨914, of_decide_eq_true rfl⟩))))))))
(.reject ⟨518, of_decide_eq_true rfl⟩))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1156, of_decide_eq_true rfl⟩)))
(.reject ⟨166, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨802, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨803, of_decide_eq_true rfl⟩)
(.split ⟨186, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨938, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨76, of_decide_eq_true rfl⟩)
(.accept ⟨81, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨134, of_decide_eq_true rfl⟩)
(.accept ⟨138, of_decide_eq_true rfl⟩)))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨332, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.accept ⟨77, of_decide_eq_true rfl⟩)
(.accept ⟨135, of_decide_eq_true rfl⟩))
(.split ⟨299, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨244, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨163, of_decide_eq_true rfl⟩
(.split ⟨168, of_decide_eq_true rfl⟩
(.split ⟨220, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.accept ⟨82, of_decide_eq_true rfl⟩)
(.accept ⟨139, of_decide_eq_true rfl⟩))
(.reject ⟨1346, of_decide_eq_true rfl⟩))
(.reject ⟨535, of_decide_eq_true rfl⟩))
(.reject ⟨1103, of_decide_eq_true rfl⟩))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨834, of_decide_eq_true rfl⟩))
(.reject ⟨1027, of_decide_eq_true rfl⟩))
(.reject ⟨437, of_decide_eq_true rfl⟩))
(.reject ⟨537, of_decide_eq_true rfl⟩))
(.reject ⟨1211, of_decide_eq_true rfl⟩))
(.reject ⟨632, of_decide_eq_true rfl⟩))
(.reject ⟨1321, of_decide_eq_true rfl⟩)))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩))))
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨937, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨276, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.reject ⟨1158, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1350, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1351, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1352, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨538, of_decide_eq_true rfl⟩)
(.split ⟨226, of_decide_eq_true rfl⟩
(.reject ⟨1353, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1355, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨1356, of_decide_eq_true rfl⟩)
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1357, of_decide_eq_true rfl⟩)
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨156, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨284, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨136, of_decide_eq_true rfl⟩)
(.accept ⟨140, of_decide_eq_true rfl⟩))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨332, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨137, of_decide_eq_true rfl⟩)
(.accept ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩)))
(.reject ⟨915, of_decide_eq_true rfl⟩))
(.reject ⟨1196, of_decide_eq_true rfl⟩))
(.reject ⟨1359, of_decide_eq_true rfl⟩))
(.reject ⟨819, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨797, of_decide_eq_true rfl⟩))
(.reject ⟨767, of_decide_eq_true rfl⟩))
(.reject ⟨1358, of_decide_eq_true rfl⟩)))
(.reject ⟨1036, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨279, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1349, of_decide_eq_true rfl⟩)))
(.reject ⟨914, of_decide_eq_true rfl⟩))))))))
(.reject ⟨518, of_decide_eq_true rfl⟩))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1156, of_decide_eq_true rfl⟩)))
(.reject ⟨916, of_decide_eq_true rfl⟩)))))
(.reject ⟨1287, of_decide_eq_true rfl⟩))
(.reject ⟨1401, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨604, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1146, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨1147, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨207, of_decide_eq_true rfl⟩
(.reject ⟨1148, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1149, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨68, of_decide_eq_true rfl⟩)
(.accept ⟨73, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨69, of_decide_eq_true rfl⟩)
(.accept ⟨74, of_decide_eq_true rfl⟩))))
(.reject ⟨166, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨802, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨803, of_decide_eq_true rfl⟩)
(.split ⟨186, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨78, of_decide_eq_true rfl⟩)
(.accept ⟨83, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨79, of_decide_eq_true rfl⟩)
(.accept ⟨84, of_decide_eq_true rfl⟩))))
(.reject ⟨916, of_decide_eq_true rfl⟩)))))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.reject ⟨1152, of_decide_eq_true rfl⟩))
(.reject ⟨1150, of_decide_eq_true rfl⟩))))))
(.reject ⟨267, of_decide_eq_true rfl⟩))))
(.reject ⟨352, of_decide_eq_true rfl⟩))
(.reject ⟨1243, of_decide_eq_true rfl⟩))
(.reject ⟨762, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨747, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨757, of_decide_eq_true rfl⟩)
(.split ⟨285, of_decide_eq_true rfl⟩
(.reject ⟨758, of_decide_eq_true rfl⟩)
(.split ⟨299, of_decide_eq_true rfl⟩
(.reject ⟨759, of_decide_eq_true rfl⟩)
(.split ⟨289, of_decide_eq_true rfl⟩
(.reject ⟨761, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨264, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨938, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨174, of_decide_eq_true rfl⟩)
(.accept ⟨192, of_decide_eq_true rfl⟩)))
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨937, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨276, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1350, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1351, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1352, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨538, of_decide_eq_true rfl⟩)
(.split ⟨226, of_decide_eq_true rfl⟩
(.reject ⟨1353, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1355, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨1356, of_decide_eq_true rfl⟩)
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1357, of_decide_eq_true rfl⟩)
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨156, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨284, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨176, of_decide_eq_true rfl⟩)
(.accept ⟨194, of_decide_eq_true rfl⟩))
(.reject ⟨915, of_decide_eq_true rfl⟩))
(.reject ⟨1196, of_decide_eq_true rfl⟩))
(.reject ⟨1359, of_decide_eq_true rfl⟩))
(.reject ⟨819, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨797, of_decide_eq_true rfl⟩))
(.reject ⟨767, of_decide_eq_true rfl⟩))
(.reject ⟨1358, of_decide_eq_true rfl⟩)))
(.reject ⟨1036, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨279, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1349, of_decide_eq_true rfl⟩))
(.reject ⟨914, of_decide_eq_true rfl⟩))))))))
(.reject ⟨518, of_decide_eq_true rfl⟩))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1156, of_decide_eq_true rfl⟩)))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨332, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨938, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨175, of_decide_eq_true rfl⟩)
(.accept ⟨193, of_decide_eq_true rfl⟩)))
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨937, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨276, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1350, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1351, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1352, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨538, of_decide_eq_true rfl⟩)
(.split ⟨226, of_decide_eq_true rfl⟩
(.reject ⟨1353, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1355, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨1356, of_decide_eq_true rfl⟩)
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1357, of_decide_eq_true rfl⟩)
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨156, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨284, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨177, of_decide_eq_true rfl⟩)
(.accept ⟨195, of_decide_eq_true rfl⟩))
(.reject ⟨915, of_decide_eq_true rfl⟩))
(.reject ⟨1196, of_decide_eq_true rfl⟩))
(.reject ⟨1359, of_decide_eq_true rfl⟩))
(.reject ⟨819, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨797, of_decide_eq_true rfl⟩))
(.reject ⟨767, of_decide_eq_true rfl⟩))
(.reject ⟨1358, of_decide_eq_true rfl⟩)))
(.reject ⟨1036, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨279, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1349, of_decide_eq_true rfl⟩))
(.reject ⟨914, of_decide_eq_true rfl⟩))))))))
(.reject ⟨518, of_decide_eq_true rfl⟩))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1156, of_decide_eq_true rfl⟩)))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩)))
(.reject ⟨1287, of_decide_eq_true rfl⟩))
(.reject ⟨1401, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨604, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1146, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨1147, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨754, of_decide_eq_true rfl⟩)
(.split ⟨207, of_decide_eq_true rfl⟩
(.reject ⟨1148, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1149, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨1151, of_decide_eq_true rfl⟩)
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨178, of_decide_eq_true rfl⟩)
(.accept ⟨196, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨179, of_decide_eq_true rfl⟩)
(.accept ⟨197, of_decide_eq_true rfl⟩))))
(.reject ⟨1420, of_decide_eq_true rfl⟩)))
(.reject ⟨1150, of_decide_eq_true rfl⟩)))))))
(.reject ⟨267, of_decide_eq_true rfl⟩))))
(.reject ⟨1422, of_decide_eq_true rfl⟩))
(.reject ⟨1321, of_decide_eq_true rfl⟩))))))
(.reject ⟨756, of_decide_eq_true rfl⟩)))
(.reject ⟨1312, of_decide_eq_true rfl⟩))
(.reject ⟨1153, of_decide_eq_true rfl⟩))
(.reject ⟨948, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked193 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097655272330299179783394966159804634505050076669495015695508975329357927105008 cert193 = true := by
  decide +kernel
/-- The coverage subtree at node 194; `checked194` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert194 : Certificate 304 249 1790 := (.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨372, of_decide_eq_true rfl⟩)
(.split ⟨150, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨204, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨260, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨385, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨769, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨240, of_decide_eq_true rfl⟩
(.split ⟨177, of_decide_eq_true rfl⟩
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨237, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨250, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨175, of_decide_eq_true rfl⟩
(.split ⟨176, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.split ⟨258, of_decide_eq_true rfl⟩
(.split ⟨262, of_decide_eq_true rfl⟩
(.split ⟨283, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨256, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨264, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨938, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨86, of_decide_eq_true rfl⟩)
(.accept ⟨91, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨142, of_decide_eq_true rfl⟩)
(.accept ⟨146, of_decide_eq_true rfl⟩)))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨87, of_decide_eq_true rfl⟩)
(.accept ⟨92, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨143, of_decide_eq_true rfl⟩)
(.accept ⟨147, of_decide_eq_true rfl⟩)))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩))))
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨937, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨276, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.reject ⟨1158, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1350, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1351, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1352, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨538, of_decide_eq_true rfl⟩)
(.split ⟨226, of_decide_eq_true rfl⟩
(.reject ⟨1353, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1355, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨1356, of_decide_eq_true rfl⟩)
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1357, of_decide_eq_true rfl⟩)
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨156, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨284, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨144, of_decide_eq_true rfl⟩)
(.accept ⟨148, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨145, of_decide_eq_true rfl⟩)
(.accept ⟨149, of_decide_eq_true rfl⟩))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩)))
(.reject ⟨915, of_decide_eq_true rfl⟩))
(.reject ⟨1196, of_decide_eq_true rfl⟩))
(.reject ⟨1359, of_decide_eq_true rfl⟩))
(.reject ⟨819, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨797, of_decide_eq_true rfl⟩))
(.reject ⟨767, of_decide_eq_true rfl⟩))
(.reject ⟨1358, of_decide_eq_true rfl⟩)))
(.reject ⟨1036, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨279, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1349, of_decide_eq_true rfl⟩)))
(.reject ⟨914, of_decide_eq_true rfl⟩)))
(.reject ⟨1154, of_decide_eq_true rfl⟩)))))))
(.reject ⟨518, of_decide_eq_true rfl⟩))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1156, of_decide_eq_true rfl⟩)))
(.reject ⟨166, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨802, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨803, of_decide_eq_true rfl⟩)
(.split ⟨186, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨938, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨96, of_decide_eq_true rfl⟩)
(.accept ⟨101, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨150, of_decide_eq_true rfl⟩)
(.accept ⟨154, of_decide_eq_true rfl⟩)))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨97, of_decide_eq_true rfl⟩)
(.accept ⟨102, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨151, of_decide_eq_true rfl⟩)
(.accept ⟨155, of_decide_eq_true rfl⟩)))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩))))
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨937, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨276, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.reject ⟨1158, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1350, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1351, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1352, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨538, of_decide_eq_true rfl⟩)
(.split ⟨226, of_decide_eq_true rfl⟩
(.reject ⟨1353, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1355, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨1356, of_decide_eq_true rfl⟩)
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1357, of_decide_eq_true rfl⟩)
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨156, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨284, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨152, of_decide_eq_true rfl⟩)
(.accept ⟨156, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨153, of_decide_eq_true rfl⟩)
(.accept ⟨157, of_decide_eq_true rfl⟩))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩)))
(.reject ⟨915, of_decide_eq_true rfl⟩))
(.reject ⟨1196, of_decide_eq_true rfl⟩))
(.reject ⟨1359, of_decide_eq_true rfl⟩))
(.reject ⟨819, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨797, of_decide_eq_true rfl⟩))
(.reject ⟨767, of_decide_eq_true rfl⟩))
(.reject ⟨1358, of_decide_eq_true rfl⟩)))
(.reject ⟨1036, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨279, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1349, of_decide_eq_true rfl⟩)))
(.reject ⟨914, of_decide_eq_true rfl⟩)))
(.reject ⟨1154, of_decide_eq_true rfl⟩)))))))
(.reject ⟨518, of_decide_eq_true rfl⟩))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1156, of_decide_eq_true rfl⟩)))
(.reject ⟨916, of_decide_eq_true rfl⟩)))))
(.reject ⟨1287, of_decide_eq_true rfl⟩))
(.reject ⟨1401, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨604, of_decide_eq_true rfl⟩))
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨1145, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1146, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨1147, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨207, of_decide_eq_true rfl⟩
(.reject ⟨1148, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1149, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨88, of_decide_eq_true rfl⟩)
(.accept ⟨93, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨89, of_decide_eq_true rfl⟩)
(.accept ⟨94, of_decide_eq_true rfl⟩))))
(.reject ⟨166, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨802, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨803, of_decide_eq_true rfl⟩)
(.split ⟨186, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨98, of_decide_eq_true rfl⟩)
(.accept ⟨103, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨99, of_decide_eq_true rfl⟩)
(.accept ⟨104, of_decide_eq_true rfl⟩))))
(.reject ⟨916, of_decide_eq_true rfl⟩)))))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.reject ⟨1152, of_decide_eq_true rfl⟩))
(.reject ⟨1150, of_decide_eq_true rfl⟩))))))
(.reject ⟨267, of_decide_eq_true rfl⟩)))))
(.reject ⟨352, of_decide_eq_true rfl⟩))
(.reject ⟨1243, of_decide_eq_true rfl⟩))
(.reject ⟨762, of_decide_eq_true rfl⟩))
(.reject ⟨747, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨757, of_decide_eq_true rfl⟩)
(.split ⟨285, of_decide_eq_true rfl⟩
(.reject ⟨758, of_decide_eq_true rfl⟩)
(.split ⟨299, of_decide_eq_true rfl⟩
(.reject ⟨759, of_decide_eq_true rfl⟩)
(.split ⟨289, of_decide_eq_true rfl⟩
(.reject ⟨761, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨264, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨938, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨180, of_decide_eq_true rfl⟩)
(.accept ⟨200, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨181, of_decide_eq_true rfl⟩)
(.accept ⟨201, of_decide_eq_true rfl⟩))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩))))
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨937, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨276, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1350, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1351, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1352, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨538, of_decide_eq_true rfl⟩)
(.split ⟨226, of_decide_eq_true rfl⟩
(.reject ⟨1353, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1355, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨1356, of_decide_eq_true rfl⟩)
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1357, of_decide_eq_true rfl⟩)
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨156, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨284, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨182, of_decide_eq_true rfl⟩)
(.accept ⟨202, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨183, of_decide_eq_true rfl⟩)
(.accept ⟨203, of_decide_eq_true rfl⟩))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩)))
(.reject ⟨915, of_decide_eq_true rfl⟩))
(.reject ⟨1196, of_decide_eq_true rfl⟩))
(.reject ⟨1359, of_decide_eq_true rfl⟩))
(.reject ⟨819, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨797, of_decide_eq_true rfl⟩))
(.reject ⟨767, of_decide_eq_true rfl⟩))
(.reject ⟨1358, of_decide_eq_true rfl⟩)))
(.reject ⟨1036, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨279, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1349, of_decide_eq_true rfl⟩))
(.reject ⟨914, of_decide_eq_true rfl⟩)))
(.reject ⟨1154, of_decide_eq_true rfl⟩)))))))
(.reject ⟨518, of_decide_eq_true rfl⟩))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1156, of_decide_eq_true rfl⟩)))
(.reject ⟨1287, of_decide_eq_true rfl⟩))
(.reject ⟨1401, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨604, of_decide_eq_true rfl⟩))
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨1145, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1146, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨1147, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨754, of_decide_eq_true rfl⟩)
(.split ⟨207, of_decide_eq_true rfl⟩
(.reject ⟨1148, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1149, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨1151, of_decide_eq_true rfl⟩)
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨184, of_decide_eq_true rfl⟩)
(.accept ⟨204, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨185, of_decide_eq_true rfl⟩)
(.accept ⟨205, of_decide_eq_true rfl⟩))))
(.reject ⟨1420, of_decide_eq_true rfl⟩)))
(.reject ⟨1150, of_decide_eq_true rfl⟩)))))))
(.reject ⟨267, of_decide_eq_true rfl⟩)))))
(.reject ⟨1422, of_decide_eq_true rfl⟩))
(.reject ⟨1321, of_decide_eq_true rfl⟩))))))
(.reject ⟨756, of_decide_eq_true rfl⟩)))
(.reject ⟨1386, of_decide_eq_true rfl⟩))
(.reject ⟨1254, of_decide_eq_true rfl⟩))
(.reject ⟨1246, of_decide_eq_true rfl⟩))
(.reject ⟨1227, of_decide_eq_true rfl⟩))
(.reject ⟨1188, of_decide_eq_true rfl⟩))
(.reject ⟨859, of_decide_eq_true rfl⟩))
(.reject ⟨857, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨1226, of_decide_eq_true rfl⟩))
(.reject ⟨1185, of_decide_eq_true rfl⟩))
(.reject ⟨1181, of_decide_eq_true rfl⟩))
(.reject ⟨742, of_decide_eq_true rfl⟩))
(.reject ⟨741, of_decide_eq_true rfl⟩))
(.reject ⟨647, of_decide_eq_true rfl⟩))
(.reject ⟨1164, of_decide_eq_true rfl⟩))
(.reject ⟨1082, of_decide_eq_true rfl⟩))
(.reject ⟨667, of_decide_eq_true rfl⟩))
(.reject ⟨977, of_decide_eq_true rfl⟩))
(.reject ⟨975, of_decide_eq_true rfl⟩))
(.reject ⟨863, of_decide_eq_true rfl⟩))
(.reject ⟨862, of_decide_eq_true rfl⟩))
(.reject ⟨380, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨344, of_decide_eq_true rfl⟩))
(.reject ⟨661, of_decide_eq_true rfl⟩))
(.reject ⟨533, of_decide_eq_true rfl⟩))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨131, of_decide_eq_true rfl⟩))))
(.reject ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨375, of_decide_eq_true rfl⟩)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked194 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489589278572614027563499520 2045256625924097655272330299179783394966159804634505050076669495015693147792087923104498160 cert194 = true := by
  decide +kernel
/-- The coverage subtree at node 192; `checked192` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert192 : Certificate 304 249 1790 := .split ⟨71, of_decide_eq_true rfl⟩ cert193 cert194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked192 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097655272330299179783394966159804634505050076669495015693147792087923104498160 cert192 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097655272330299179783394966159804634505050076669495015693147792087923104498160 24444431716428831883047889506956120900209964227892323815315768428489589278572614027563499520 2045256625924097655272330299179783394966159804634505050076669495015695508975329357927105008 ⟨71, of_decide_eq_true rfl⟩ cert193 cert194 (by decide +kernel) checked193 checked194
/-- The coverage subtree at node 195; `checked195` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert195 : Certificate 304 249 1790 := (.reject ⟨973, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked195 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956171117023847321338434501631154089820915736232928305016995840 2045256625924097655272330299179733178152276711188394363761283833684364328948532210828394992 cert195 = true := by
  decide +kernel
/-- The coverage subtree at node 191; `checked191` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert191 : Certificate 304 249 1790 := .split ⟨195, of_decide_eq_true rfl⟩ cert192 cert195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked191 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097655272330299179733178152276711188394363761283833684364328948532210828394992 cert191 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097655272330299179733178152276711188394363761283833684364328948532210828394992 24444431716428831883047889506956171117023847321338434501631154089820915736232928305016995840 2045256625924097655272330299179783394966159804634505050076669495015693147792087923104498160 ⟨195, of_decide_eq_true rfl⟩ cert192 cert195 (by decide +kernel) checked192 checked195
/-- The coverage subtree at node 196; `checked196` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert196 : Certificate 304 249 1790 := (.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨50, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨299, of_decide_eq_true rfl⟩
(.reject ⟨52, of_decide_eq_true rfl⟩)
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨57, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨58, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.reject ⟨758, of_decide_eq_true rfl⟩)
(.split ⟨289, of_decide_eq_true rfl⟩
(.reject ⟨761, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨937, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨276, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨237, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1350, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1351, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1352, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨538, of_decide_eq_true rfl⟩)
(.split ⟨226, of_decide_eq_true rfl⟩
(.reject ⟨1353, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1355, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨1356, of_decide_eq_true rfl⟩)
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1357, of_decide_eq_true rfl⟩)
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨156, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨284, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨264, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨187, of_decide_eq_true rfl⟩
(.split ⟨150, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨198, of_decide_eq_true rfl⟩)
(.accept ⟨199, of_decide_eq_true rfl⟩))
(.reject ⟨1312, of_decide_eq_true rfl⟩))
(.reject ⟨948, of_decide_eq_true rfl⟩))
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨372, of_decide_eq_true rfl⟩)
(.split ⟨150, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨204, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨260, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨385, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨769, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨240, of_decide_eq_true rfl⟩
(.split ⟨177, of_decide_eq_true rfl⟩
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨195, of_decide_eq_true rfl⟩
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨250, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨175, of_decide_eq_true rfl⟩
(.split ⟨176, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.split ⟨258, of_decide_eq_true rfl⟩
(.split ⟨262, of_decide_eq_true rfl⟩
(.split ⟨283, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨206, of_decide_eq_true rfl⟩)
(.accept ⟨207, of_decide_eq_true rfl⟩))
(.reject ⟨1386, of_decide_eq_true rfl⟩))
(.reject ⟨1254, of_decide_eq_true rfl⟩))
(.reject ⟨1246, of_decide_eq_true rfl⟩))
(.reject ⟨1227, of_decide_eq_true rfl⟩))
(.reject ⟨1188, of_decide_eq_true rfl⟩))
(.reject ⟨859, of_decide_eq_true rfl⟩))
(.reject ⟨857, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨1226, of_decide_eq_true rfl⟩))
(.reject ⟨1185, of_decide_eq_true rfl⟩))
(.reject ⟨1082, of_decide_eq_true rfl⟩))
(.reject ⟨667, of_decide_eq_true rfl⟩))
(.reject ⟨977, of_decide_eq_true rfl⟩))
(.reject ⟨975, of_decide_eq_true rfl⟩))
(.reject ⟨964, of_decide_eq_true rfl⟩))
(.reject ⟨863, of_decide_eq_true rfl⟩))
(.reject ⟨862, of_decide_eq_true rfl⟩))
(.reject ⟨380, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨344, of_decide_eq_true rfl⟩))
(.reject ⟨661, of_decide_eq_true rfl⟩))
(.reject ⟨647, of_decide_eq_true rfl⟩))
(.reject ⟨533, of_decide_eq_true rfl⟩))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨55, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨131, of_decide_eq_true rfl⟩))))
(.reject ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨375, of_decide_eq_true rfl⟩))))))
(.reject ⟨1422, of_decide_eq_true rfl⟩))
(.reject ⟨1287, of_decide_eq_true rfl⟩))
(.reject ⟨1401, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨915, of_decide_eq_true rfl⟩))
(.reject ⟨1196, of_decide_eq_true rfl⟩))
(.reject ⟨1359, of_decide_eq_true rfl⟩))
(.reject ⟨819, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨767, of_decide_eq_true rfl⟩))
(.reject ⟨1358, of_decide_eq_true rfl⟩)))
(.reject ⟨1036, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨279, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1349, of_decide_eq_true rfl⟩))
(.reject ⟨1182, of_decide_eq_true rfl⟩))
(.reject ⟨914, of_decide_eq_true rfl⟩)))
(.reject ⟨604, of_decide_eq_true rfl⟩))
(.reject ⟨1147, of_decide_eq_true rfl⟩)))))))
(.reject ⟨850, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨803, of_decide_eq_true rfl⟩))))
(.reject ⟨756, of_decide_eq_true rfl⟩))
(.reject ⟨755, of_decide_eq_true rfl⟩))
(.reject ⟨128, of_decide_eq_true rfl⟩))
(.reject ⟨753, of_decide_eq_true rfl⟩))
(.reject ⟨742, of_decide_eq_true rfl⟩))
(.reject ⟨739, of_decide_eq_true rfl⟩))
(.reject ⟨748, of_decide_eq_true rfl⟩))
(.reject ⟨518, of_decide_eq_true rfl⟩))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.reject ⟨60, of_decide_eq_true rfl⟩)))))
(.reject ⟨54, of_decide_eq_true rfl⟩))
(.reject ⟨53, of_decide_eq_true rfl⟩)))
(.reject ⟨51, of_decide_eq_true rfl⟩)))
(.reject ⟨46, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked196 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740909056 2045256625924097655272330299179733178152276711188394363761283833684364328948532210828378608 cert196 = true := by
  decide +kernel
/-- The coverage subtree at node 190; `checked190` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert190 : Certificate 304 249 1790 := .split ⟨14, of_decide_eq_true rfl⟩ cert191 cert196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked190 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097655272330299179733178152276711188394363761283833684364328948532210828378608 cert190 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097655272330299179733178152276711188394363761283833684364328948532210828378608 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740909056 2045256625924097655272330299179733178152276711188394363761283833684364328948532210828394992 ⟨14, of_decide_eq_true rfl⟩ cert191 cert196 (by decide +kernel) checked191 checked196
/-- The coverage subtree at node 197; `checked197` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert197 : Certificate 304 249 1790 := (.reject ⟨1214, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked197 : Certificate.checkMask projection candidates clauses 24444431716428831939586995579864419446875484251665716321795253128509393577280771034104725504 2045256625924097598733224226271434631486756687415001857281799133664557669057133769464545776 cert197 = true := by
  decide +kernel
/-- The coverage subtree at node 189; `checked189` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert189 : Certificate 304 249 1790 := .split ⟨245, of_decide_eq_true rfl⟩ cert190 cert197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked189 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598733224226271434631486756687415001857281799133664557669057133769464545776 cert189 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598733224226271434631486756687415001857281799133664557669057133769464545776 24444431716428831939586995579864419446875484251665716321795253128509393577280771034104725504 2045256625924097655272330299179733178152276711188394363761283833684364328948532210828378608 ⟨245, of_decide_eq_true rfl⟩ cert190 cert197 (by decide +kernel) checked190 checked197
/-- The coverage subtree at node 198; `checked198` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert198 : Certificate 304 249 1790 := (.reject ⟨623, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked198 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815481921927962701401502348475275935744 2045256625924097598733224226271434631486756687415001857115645634191443184944157886929502704 cert198 = true := by
  decide +kernel
/-- The coverage subtree at node 188; `checked188` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert188 : Certificate 304 249 1790 := .split ⟨117, of_decide_eq_true rfl⟩ cert189 cert198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked188 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598733224226271434631486756687415001857115645634191443184944157886929502704 cert188 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598733224226271434631486756687415001857115645634191443184944157886929502704 24444431716428831883047889506956120900209964227892323815481921927962701401502348475275935744 2045256625924097598733224226271434631486756687415001857281799133664557669057133769464545776 ⟨117, of_decide_eq_true rfl⟩ cert189 cert198 (by decide +kernel) checked189 checked198
/-- The coverage subtree at node 199; `checked199` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert199 : Certificate 304 249 1790 := (.reject ⟨896, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked199 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120912469928554819434682182544645692060386339285570209710080 2045256625924097598733224226271434619226792360487890990248869416988969715994244909460685296 cert199 = true := by
  decide +kernel
/-- The coverage subtree at node 187; `checked187` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert187 : Certificate 304 249 1790 := .split ⟨183, of_decide_eq_true rfl⟩ cert188 cert199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked187 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598733224226271434619226792360487890990248869416988969715994244909460685296 cert187 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598733224226271434619226792360487890990248869416988969715994244909460685296 24444431716428831883047889506956120912469928554819434682182544645692060386339285570209710080 2045256625924097598733224226271434631486756687415001857115645634191443184944157886929502704 ⟨183, of_decide_eq_true rfl⟩ cert188 cert199 (by decide +kernel) checked188 checked199
/-- The coverage subtree at node 200; `checked200` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert200 : Certificate 304 249 1790 := (.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨148, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨149, of_decide_eq_true rfl⟩)
(.split ⟨171, of_decide_eq_true rfl⟩
(.reject ⟨150, of_decide_eq_true rfl⟩)
(.split ⟨187, of_decide_eq_true rfl⟩
(.reject ⟨151, of_decide_eq_true rfl⟩)
(.split ⟨197, of_decide_eq_true rfl⟩
(.reject ⟨152, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.reject ⟨153, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨372, of_decide_eq_true rfl⟩)
(.split ⟨150, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨204, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨385, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨739, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨769, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨186, of_decide_eq_true rfl⟩
(.split ⟨195, of_decide_eq_true rfl⟩
(.split ⟨179, of_decide_eq_true rfl⟩
(.reject ⟨980, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨865, of_decide_eq_true rfl⟩)
(.split ⟨260, of_decide_eq_true rfl⟩
(.reject ⟨866, of_decide_eq_true rfl⟩)
(.split ⟨196, of_decide_eq_true rfl⟩
(.reject ⟨981, of_decide_eq_true rfl⟩)
(.split ⟨258, of_decide_eq_true rfl⟩
(.reject ⟨987, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨1164, of_decide_eq_true rfl⟩)
(.split ⟨293, of_decide_eq_true rfl⟩
(.reject ⟨775, of_decide_eq_true rfl⟩)
(.split ⟨241, of_decide_eq_true rfl⟩
(.reject ⟨1165, of_decide_eq_true rfl⟩)
(.split ⟨237, of_decide_eq_true rfl⟩
(.reject ⟨1179, of_decide_eq_true rfl⟩)
(.split ⟨175, of_decide_eq_true rfl⟩
(.reject ⟨1188, of_decide_eq_true rfl⟩)
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨857, of_decide_eq_true rfl⟩)
(.split ⟨250, of_decide_eq_true rfl⟩
(.reject ⟨0, of_decide_eq_true rfl⟩)
(.split ⟨177, of_decide_eq_true rfl⟩
(.reject ⟨1226, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨256, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨264, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨183, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨938, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨240, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨106, of_decide_eq_true rfl⟩)
(.accept ⟨111, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨158, of_decide_eq_true rfl⟩)
(.accept ⟨162, of_decide_eq_true rfl⟩)))
(.reject ⟨1185, of_decide_eq_true rfl⟩))
(.reject ⟨822, of_decide_eq_true rfl⟩))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨380, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨332, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨107, of_decide_eq_true rfl⟩)
(.accept ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨159, of_decide_eq_true rfl⟩)
(.accept ⟨163, of_decide_eq_true rfl⟩)))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩))))
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨937, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨220, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨276, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.reject ⟨1158, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1350, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1351, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1352, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨538, of_decide_eq_true rfl⟩)
(.split ⟨226, of_decide_eq_true rfl⟩
(.reject ⟨1353, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1355, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨1356, of_decide_eq_true rfl⟩)
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1357, of_decide_eq_true rfl⟩)
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨156, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨284, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨240, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨160, of_decide_eq_true rfl⟩)
(.accept ⟨164, of_decide_eq_true rfl⟩))
(.reject ⟨1185, of_decide_eq_true rfl⟩))
(.reject ⟨380, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨161, of_decide_eq_true rfl⟩)
(.accept ⟨165, of_decide_eq_true rfl⟩))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩)))
(.reject ⟨915, of_decide_eq_true rfl⟩))
(.reject ⟨1196, of_decide_eq_true rfl⟩))
(.reject ⟨1359, of_decide_eq_true rfl⟩))
(.reject ⟨819, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨797, of_decide_eq_true rfl⟩))
(.reject ⟨767, of_decide_eq_true rfl⟩))
(.reject ⟨1358, of_decide_eq_true rfl⟩)))
(.reject ⟨1036, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨279, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1349, of_decide_eq_true rfl⟩)))
(.reject ⟨914, of_decide_eq_true rfl⟩)))
(.reject ⟨822, of_decide_eq_true rfl⟩))
(.reject ⟨535, of_decide_eq_true rfl⟩))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨170, of_decide_eq_true rfl⟩))
(.reject ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨1154, of_decide_eq_true rfl⟩)))))))
(.reject ⟨518, of_decide_eq_true rfl⟩))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1156, of_decide_eq_true rfl⟩)))
(.reject ⟨1213, of_decide_eq_true rfl⟩))
(.reject ⟨895, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨802, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨938, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨183, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨240, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.accept ⟨116, of_decide_eq_true rfl⟩)
(.accept ⟨166, of_decide_eq_true rfl⟩))
(.reject ⟨1185, of_decide_eq_true rfl⟩))
(.reject ⟨822, of_decide_eq_true rfl⟩))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨380, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨332, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.accept ⟨117, of_decide_eq_true rfl⟩)
(.accept ⟨167, of_decide_eq_true rfl⟩))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩)))
(.reject ⟨1212, of_decide_eq_true rfl⟩))
(.reject ⟨894, of_decide_eq_true rfl⟩))
(.split ⟨299, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨244, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨163, of_decide_eq_true rfl⟩
(.split ⟨168, of_decide_eq_true rfl⟩
(.split ⟨220, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨208, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨240, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.accept ⟨121, of_decide_eq_true rfl⟩)
(.accept ⟨170, of_decide_eq_true rfl⟩))
(.reject ⟨1185, of_decide_eq_true rfl⟩))
(.reject ⟨822, of_decide_eq_true rfl⟩))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨380, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨332, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.accept ⟨122, of_decide_eq_true rfl⟩)
(.accept ⟨171, of_decide_eq_true rfl⟩))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩)))
(.reject ⟨169, of_decide_eq_true rfl⟩))
(.reject ⟨1346, of_decide_eq_true rfl⟩))
(.reject ⟨1215, of_decide_eq_true rfl⟩))
(.reject ⟨535, of_decide_eq_true rfl⟩))
(.reject ⟨1103, of_decide_eq_true rfl⟩))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨834, of_decide_eq_true rfl⟩))
(.reject ⟨1027, of_decide_eq_true rfl⟩))
(.reject ⟨437, of_decide_eq_true rfl⟩))
(.reject ⟨537, of_decide_eq_true rfl⟩))
(.reject ⟨1211, of_decide_eq_true rfl⟩))
(.reject ⟨632, of_decide_eq_true rfl⟩))
(.reject ⟨1321, of_decide_eq_true rfl⟩))))
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨937, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨220, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨183, of_decide_eq_true rfl⟩
(.split ⟨276, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.reject ⟨1158, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1350, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1351, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1352, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨538, of_decide_eq_true rfl⟩)
(.split ⟨226, of_decide_eq_true rfl⟩
(.reject ⟨1353, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1355, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨1356, of_decide_eq_true rfl⟩)
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1357, of_decide_eq_true rfl⟩)
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨156, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨284, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨240, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨168, of_decide_eq_true rfl⟩)
(.accept ⟨172, of_decide_eq_true rfl⟩))
(.reject ⟨1185, of_decide_eq_true rfl⟩))
(.reject ⟨380, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨169, of_decide_eq_true rfl⟩)
(.accept ⟨173, of_decide_eq_true rfl⟩))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩)))
(.reject ⟨915, of_decide_eq_true rfl⟩))
(.reject ⟨1196, of_decide_eq_true rfl⟩))
(.reject ⟨1359, of_decide_eq_true rfl⟩))
(.reject ⟨819, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨797, of_decide_eq_true rfl⟩))
(.reject ⟨767, of_decide_eq_true rfl⟩))
(.reject ⟨1358, of_decide_eq_true rfl⟩)))
(.reject ⟨1036, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨279, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1349, of_decide_eq_true rfl⟩)))
(.reject ⟨914, of_decide_eq_true rfl⟩)))
(.reject ⟨900, of_decide_eq_true rfl⟩))
(.reject ⟨822, of_decide_eq_true rfl⟩))
(.reject ⟨535, of_decide_eq_true rfl⟩))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨170, of_decide_eq_true rfl⟩))
(.reject ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨1154, of_decide_eq_true rfl⟩)))))))
(.reject ⟨518, of_decide_eq_true rfl⟩))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1156, of_decide_eq_true rfl⟩)))))
(.reject ⟨1287, of_decide_eq_true rfl⟩))
(.reject ⟨1401, of_decide_eq_true rfl⟩))
(.reject ⟨626, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨604, of_decide_eq_true rfl⟩))
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨1145, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1146, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨1147, of_decide_eq_true rfl⟩)
(.split ⟨207, of_decide_eq_true rfl⟩
(.reject ⟨1148, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1149, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨183, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨108, of_decide_eq_true rfl⟩)
(.accept ⟨113, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨109, of_decide_eq_true rfl⟩)
(.accept ⟨114, of_decide_eq_true rfl⟩))))
(.reject ⟨1213, of_decide_eq_true rfl⟩))
(.reject ⟨623, of_decide_eq_true rfl⟩))
(.reject ⟨895, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨802, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨183, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.accept ⟨118, of_decide_eq_true rfl⟩)
(.accept ⟨119, of_decide_eq_true rfl⟩))
(.reject ⟨1212, of_decide_eq_true rfl⟩))
(.reject ⟨623, of_decide_eq_true rfl⟩))
(.reject ⟨894, of_decide_eq_true rfl⟩))
(.split ⟨299, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨244, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨163, of_decide_eq_true rfl⟩
(.split ⟨168, of_decide_eq_true rfl⟩
(.split ⟨220, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨208, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.accept ⟨123, of_decide_eq_true rfl⟩)
(.accept ⟨124, of_decide_eq_true rfl⟩))
(.reject ⟨169, of_decide_eq_true rfl⟩))
(.reject ⟨1346, of_decide_eq_true rfl⟩))
(.reject ⟨1215, of_decide_eq_true rfl⟩))
(.reject ⟨535, of_decide_eq_true rfl⟩))
(.reject ⟨1103, of_decide_eq_true rfl⟩))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨834, of_decide_eq_true rfl⟩))
(.reject ⟨1027, of_decide_eq_true rfl⟩))
(.reject ⟨437, of_decide_eq_true rfl⟩))
(.reject ⟨537, of_decide_eq_true rfl⟩))
(.reject ⟨1211, of_decide_eq_true rfl⟩))
(.reject ⟨632, of_decide_eq_true rfl⟩))
(.reject ⟨1321, of_decide_eq_true rfl⟩)))))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.reject ⟨1152, of_decide_eq_true rfl⟩))
(.reject ⟨1150, of_decide_eq_true rfl⟩)))))
(.reject ⟨267, of_decide_eq_true rfl⟩)))))
(.reject ⟨352, of_decide_eq_true rfl⟩))
(.reject ⟨1243, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨747, of_decide_eq_true rfl⟩))
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨155, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨757, of_decide_eq_true rfl⟩)
(.split ⟨285, of_decide_eq_true rfl⟩
(.reject ⟨758, of_decide_eq_true rfl⟩)
(.split ⟨299, of_decide_eq_true rfl⟩
(.reject ⟨759, of_decide_eq_true rfl⟩)
(.split ⟨289, of_decide_eq_true rfl⟩
(.reject ⟨761, of_decide_eq_true rfl⟩)
(.split ⟨183, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨264, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨938, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨186, of_decide_eq_true rfl⟩)
(.accept ⟨187, of_decide_eq_true rfl⟩)))
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨937, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨220, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨276, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1350, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1351, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1352, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨538, of_decide_eq_true rfl⟩)
(.split ⟨226, of_decide_eq_true rfl⟩
(.reject ⟨1353, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1355, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨1356, of_decide_eq_true rfl⟩)
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1357, of_decide_eq_true rfl⟩)
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨156, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨284, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨188, of_decide_eq_true rfl⟩)
(.accept ⟨189, of_decide_eq_true rfl⟩))
(.reject ⟨915, of_decide_eq_true rfl⟩))
(.reject ⟨1196, of_decide_eq_true rfl⟩))
(.reject ⟨1359, of_decide_eq_true rfl⟩))
(.reject ⟨819, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨797, of_decide_eq_true rfl⟩))
(.reject ⟨767, of_decide_eq_true rfl⟩))
(.reject ⟨1358, of_decide_eq_true rfl⟩)))
(.reject ⟨1036, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨279, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1349, of_decide_eq_true rfl⟩))
(.reject ⟨914, of_decide_eq_true rfl⟩)))
(.reject ⟨822, of_decide_eq_true rfl⟩))
(.reject ⟨535, of_decide_eq_true rfl⟩))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨170, of_decide_eq_true rfl⟩))
(.reject ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨1154, of_decide_eq_true rfl⟩)))))))
(.reject ⟨518, of_decide_eq_true rfl⟩))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1156, of_decide_eq_true rfl⟩)))
(.reject ⟨1287, of_decide_eq_true rfl⟩))
(.reject ⟨1401, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨604, of_decide_eq_true rfl⟩))
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨1145, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1146, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨1147, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨754, of_decide_eq_true rfl⟩)
(.split ⟨207, of_decide_eq_true rfl⟩
(.reject ⟨1148, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1149, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.accept ⟨190, of_decide_eq_true rfl⟩)
(.accept ⟨191, of_decide_eq_true rfl⟩))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1150, of_decide_eq_true rfl⟩))))))
(.reject ⟨267, of_decide_eq_true rfl⟩)))))
(.reject ⟨1422, of_decide_eq_true rfl⟩))
(.reject ⟨1321, of_decide_eq_true rfl⟩))
(.reject ⟨1213, of_decide_eq_true rfl⟩))
(.reject ⟨623, of_decide_eq_true rfl⟩))
(.reject ⟨895, of_decide_eq_true rfl⟩))))))
(.reject ⟨756, of_decide_eq_true rfl⟩)))))))))))))))))
(.reject ⟨964, of_decide_eq_true rfl⟩))
(.reject ⟨916, of_decide_eq_true rfl⟩))
(.reject ⟨131, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨156, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨48, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked200 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389381388833914880 2045256625924097598733224226271434619226792360487890990248869416988969715994236113367663088 cert200 = true := by
  decide +kernel
/-- The coverage subtree at node 186; `checked186` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert186 : Certificate 304 249 1790 := .split ⟨43, of_decide_eq_true rfl⟩ cert187 cert200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked186 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598733224226271434619226792360487890990248869416988969715994236113367663088 cert186 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598733224226271434619226792360487890990248869416988969715994236113367663088 24444431716428831883047889506956120900209964227892323815315768428489586917389381388833914880 2045256625924097598733224226271434619226792360487890990248869416988969715994244909460685296 ⟨43, of_decide_eq_true rfl⟩ cert187 cert200 (by decide +kernel) checked187 checked200
/-- The coverage subtree at node 201; `checked201` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert201 : Certificate 304 249 1790 := (.reject ⟨1183, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked201 : Certificate.checkMask projection candidates clauses 24444431716428831883489601273150716982605788603078053444272639402708491656919774143064047616 2045256625924097598291512460076838536830967985302161361291998442770064976463834563044508144 cert201 = true := by
  decide +kernel
/-- The coverage subtree at node 185; `checked185` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert185 : Certificate 304 249 1790 := .split ⟨238, of_decide_eq_true rfl⟩ cert186 cert201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked185 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291512460076838536830967985302161361291998442770064976463834563044508144 cert185 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291512460076838536830967985302161361291998442770064976463834563044508144 24444431716428831883489601273150716982605788603078053444272639402708491656919774143064047616 2045256625924097598733224226271434619226792360487890990248869416988969715994236113367663088 ⟨238, of_decide_eq_true rfl⟩ cert186 cert201 (by decide +kernel) checked186 checked201
/-- The coverage subtree at node 202; `checked202` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert202 : Certificate 304 249 1790 := (.reject ⟨1128, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked202 : Certificate.checkMask projection candidates clauses 24444431716428831883048105186529458105328321564013019972361157525644967241969221421622886400 2045256625924097598291296780503501331712610649181465204246609345614684651883985734162514416 cert202 = true := by
  decide +kernel
/-- The coverage subtree at node 184; `checked184` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert184 : Certificate 304 249 1790 := .split ⟨227, of_decide_eq_true rfl⟩ cert185 cert202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked184 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291296780503501331712610649181465204246609345614684651883985734162514416 cert184 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291296780503501331712610649181465204246609345614684651883985734162514416 24444431716428831883048105186529458105328321564013019972361157525644967241969221421622886400 2045256625924097598291512460076838536830967985302161361291998442770064976463834563044508144 ⟨227, of_decide_eq_true rfl⟩ cert185 cert202 (by decide +kernel) checked185 checked202
/-- The coverage subtree at node 203; `checked203` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert203 : Certificate 304 249 1790 := (.reject ⟨1113, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked203 : Certificate.checkMask projection candidates clauses 24444431716428831883047902986929454475529861561399867325131105247061798187675613144546017280 2045256625924097598291283300530167756392713315673921694431272527042473381597745182357389808 cert203 = true := by
  decide +kernel
/-- The coverage subtree at node 183; `checked183` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert183 : Certificate 304 249 1790 := .split ⟨223, of_decide_eq_true rfl⟩ cert184 cert203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked183 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291283300530167756392713315673921694431272527042473381597745182357389808 cert183 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291283300530167756392713315673921694431272527042473381597745182357389808 24444431716428831883047902986929454475529861561399867325131105247061798187675613144546017280 2045256625924097598291296780503501331712610649181465204246609345614684651883985734162514416 ⟨223, of_decide_eq_true rfl⟩ cert184 cert203 (by decide +kernel) checked184 checked203
/-- The coverage subtree at node 204; `checked204` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert204 : Certificate 304 249 1790 := (.reject ⟨847, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked204 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900211460805568950659904009001758288391201500267664900096 2045256625924097598291283300530167756391216737997294849843031953773771907785617507433382384 cert204 = true := by
  decide +kernel
/-- The coverage subtree at node 182; `checked182` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert182 : Certificate 304 249 1790 := .split ⟨170, of_decide_eq_true rfl⟩ cert183 cert204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked182 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291283300530167756391216737997294849843031953773771907785617507433382384 cert182 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291283300530167756391216737997294849843031953773771907785617507433382384 24444431716428831883047889506956120900211460805568950659904009001758288391201500267664900096 2045256625924097598291283300530167756392713315673921694431272527042473381597745182357389808 ⟨170, of_decide_eq_true rfl⟩ cert183 cert204 (by decide +kernel) checked183 checked204
/-- The coverage subtree at node 205; `checked205` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert205 : Certificate 304 249 1790 := (.reject ⟨843, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked205 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900210151300101902170889298500148174601615888552106393600 2045256625924097598291283300530167756391029665787716494269501882115184223559101548067881456 cert205 = true := by
  decide +kernel
/-- The coverage subtree at node 181; `checked181` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert181 : Certificate 304 249 1790 := .split ⟨167, of_decide_eq_true rfl⟩ cert182 cert205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked181 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291283300530167756391029665787716494269501882115184223559101548067881456 cert181 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291283300530167756391029665787716494269501882115184223559101548067881456 24444431716428831883047889506956120900210151300101902170889298500148174601615888552106393600 2045256625924097598291283300530167756391216737997294849843031953773771907785617507433382384 ⟨167, of_decide_eq_true rfl⟩ cert182 cert205 (by decide +kernel) checked182 checked205
/-- The coverage subtree at node 206; `checked206` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert206 : Certificate 304 249 1790 := (.reject ⟨841, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked206 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900210057763997112993102533464318880759502630572423643136 2045256625924097598291283300530167756390936129682927316482736846285890381445843568385130992 cert206 = true := by
  decide +kernel
/-- The coverage subtree at node 180; `checked180` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert180 : Certificate 304 249 1790 := .split ⟨166, of_decide_eq_true rfl⟩ cert181 cert206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked180 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291283300530167756390936129682927316482736846285890381445843568385130992 cert180 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291283300530167756390936129682927316482736846285890381445843568385130992 24444431716428831883047889506956120900210057763997112993102533464318880759502630572423643136 2045256625924097598291283300530167756391029665787716494269501882115184223559101548067881456 ⟨166, of_decide_eq_true rfl⟩ cert181 cert206 (by decide +kernel) checked181 checked206
/-- The coverage subtree at node 207; `checked207` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert207 : Certificate 304 249 1790 := (.reject ⟨833, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked207 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209970073898873138927441243228917782521451216471064576 2045256625924097598291283300530167756390930283676377992871064031546559516313764944654959088 cert207 = true := by
  decide +kernel
/-- The coverage subtree at node 179; `checked179` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert179 : Certificate 304 249 1790 := .split ⟨162, of_decide_eq_true rfl⟩ cert180 cert207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked179 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291283300530167756390930283676377992871064031546559516313764944654959088 cert179 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291283300530167756390930283676377992871064031546559516313764944654959088 24444431716428831883047889506956120900209970073898873138927441243228917782521451216471064576 2045256625924097598291283300530167756390936129682927316482736846285890381445843568385130992 ⟨162, of_decide_eq_true rfl⟩ cert180 cert207 (by decide +kernel) checked180 checked207
/-- The coverage subtree at node 208; `checked208` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert208 : Certificate 304 249 1790 := (.reject ⟨839, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked208 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900210010995944718404209150946404233838446001582582267904 2045256625924097598291283300530167756390883515623983403977681513631912595257135954813583856 cert208 = true := by
  decide +kernel
/-- The coverage subtree at node 178; `checked178` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert178 : Certificate 304 249 1790 := .split ⟨165, of_decide_eq_true rfl⟩ cert179 cert208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked178 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291283300530167756390883515623983403977681513631912595257135954813583856 cert178 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291283300530167756390883515623983403977681513631912595257135954813583856 24444431716428831883047889506956120900210010995944718404209150946404233838446001582582267904 2045256625924097598291283300530167756390930283676377992871064031546559516313764944654959088 ⟨165, of_decide_eq_true rfl⟩ cert179 cert208 (by decide +kernel) checked179 checked208
/-- The coverage subtree at node 209; `checked209` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert209 : Certificate 304 249 1790 := (.reject ⟨828, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked209 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209965689393961146218686632174419633672392248673435648 2045256625924097598291283300530167756390882054122346073074763309947079878974116298881040880 cert209 = true := by
  decide +kernel
/-- The coverage subtree at node 177; `checked177` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert177 : Certificate 304 249 1790 := .split ⟨160, of_decide_eq_true rfl⟩ cert178 cert209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked177 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291283300530167756390882054122346073074763309947079878974116298881040880 cert177 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291283300530167756390882054122346073074763309947079878974116298881040880 24444431716428831883047889506956120900209965689393961146218686632174419633672392248673435648 2045256625924097598291283300530167756390883515623983403977681513631912595257135954813583856 ⟨160, of_decide_eq_true rfl⟩ cert178 cert209 (by decide +kernel) checked178 checked209
/-- The coverage subtree at node 210; `checked210` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert210 : Certificate 304 249 1790 := (.reject ⟨827, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked210 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964958643142480767227530332003275530882420707164160 2045256625924097598291283300530167756390881323371527407623304208104663520832606470914769392 cert210 = true := by
  decide +kernel
/-- The coverage subtree at node 176; `checked176` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert176 : Certificate 304 249 1790 := .split ⟨159, of_decide_eq_true rfl⟩ cert177 cert210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked176 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291283300530167756390881323371527407623304208104663520832606470914769392 cert176 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291283300530167756390881323371527407623304208104663520832606470914769392 24444431716428831883047889506956120900209964958643142480767227530332003275530882420707164160 2045256625924097598291283300530167756390882054122346073074763309947079878974116298881040880 ⟨159, of_decide_eq_true rfl⟩ cert177 cert210 (by decide +kernel) checked177 checked210
/-- The coverage subtree at node 211; `checked211` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert211 : Certificate 304 249 1790 := (.reject ⟨836, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked211 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209987611918521109762459687446910377917687087661580288 2045256625924097598291283300530167756390857939345330113176612949147340060304291975994081776 cert211 = true := by
  decide +kernel
/-- The coverage subtree at node 175; `checked175` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert175 : Certificate 304 249 1790 := .split ⟨164, of_decide_eq_true rfl⟩ cert176 cert211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked175 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291283300530167756390857939345330113176612949147340060304291975994081776 cert175 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291283300530167756390857939345330113176612949147340060304291975994081776 24444431716428831883047889506956120900209987611918521109762459687446910377917687087661580288 2045256625924097598291283300530167756390881323371527407623304208104663520832606470914769392 ⟨164, of_decide_eq_true rfl⟩ cert176 cert211 (by decide +kernel) checked176 checked211
/-- The coverage subtree at node 212; `checked212` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert212 : Certificate 304 249 1790 := (.reject ⟨434, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked212 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428490795843208987221915598848 2045256625924097598291283300530167756390857939345330113176612949146131134484677346819375600 cert212 = true := by
  decide +kernel
/-- The coverage subtree at node 174; `checked174` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert174 : Certificate 304 249 1790 := .split ⟨80, of_decide_eq_true rfl⟩ cert175 cert212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked174 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291283300530167756390857939345330113176612949146131134484677346819375600 cert174 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291283300530167756390857939345330113176612949146131134484677346819375600 24444431716428831883047889506956120900209964227892323815315768428490795843208987221915598848 2045256625924097598291283300530167756390857939345330113176612949147340060304291975994081776 ⟨80, of_decide_eq_true rfl⟩ cert175 cert212 (by decide +kernel) checked175 checked212
/-- The coverage subtree at node 213; `checked213` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert213 : Certificate 304 249 1790 := (.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨580, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨582, of_decide_eq_true rfl⟩)
(.split ⟨288, of_decide_eq_true rfl⟩
(.reject ⟨583, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.reject ⟨584, of_decide_eq_true rfl⟩)
(.split ⟨298, of_decide_eq_true rfl⟩
(.reject ⟨585, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨587, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨195, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨604, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨207, of_decide_eq_true rfl⟩
(.reject ⟨1033, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1146, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨1147, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨256, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨183, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨187, of_decide_eq_true rfl⟩
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨150, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨70, of_decide_eq_true rfl⟩)
(.accept ⟨75, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨802, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨803, of_decide_eq_true rfl⟩)
(.split ⟨186, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨80, of_decide_eq_true rfl⟩)
(.accept ⟨85, of_decide_eq_true rfl⟩))
(.reject ⟨916, of_decide_eq_true rfl⟩)))))
(.reject ⟨1312, of_decide_eq_true rfl⟩))
(.reject ⟨1153, of_decide_eq_true rfl⟩))
(.reject ⟨948, of_decide_eq_true rfl⟩))
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨372, of_decide_eq_true rfl⟩)
(.split ⟨150, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨204, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨260, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨385, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨769, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨240, of_decide_eq_true rfl⟩
(.split ⟨177, of_decide_eq_true rfl⟩
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.split ⟨223, of_decide_eq_true rfl⟩
(.split ⟨238, of_decide_eq_true rfl⟩
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨1145, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨237, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨250, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨175, of_decide_eq_true rfl⟩
(.split ⟨176, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.split ⟨258, of_decide_eq_true rfl⟩
(.split ⟨262, of_decide_eq_true rfl⟩
(.split ⟨283, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨90, of_decide_eq_true rfl⟩)
(.accept ⟨95, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨802, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨803, of_decide_eq_true rfl⟩)
(.split ⟨186, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨100, of_decide_eq_true rfl⟩)
(.accept ⟨105, of_decide_eq_true rfl⟩))
(.reject ⟨916, of_decide_eq_true rfl⟩)))))
(.reject ⟨1386, of_decide_eq_true rfl⟩))
(.reject ⟨1254, of_decide_eq_true rfl⟩))
(.reject ⟨1246, of_decide_eq_true rfl⟩))
(.reject ⟨1227, of_decide_eq_true rfl⟩))
(.reject ⟨1188, of_decide_eq_true rfl⟩))
(.reject ⟨859, of_decide_eq_true rfl⟩))
(.reject ⟨857, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨1226, of_decide_eq_true rfl⟩))
(.reject ⟨1185, of_decide_eq_true rfl⟩))
(.reject ⟨1181, of_decide_eq_true rfl⟩))
(.reject ⟨741, of_decide_eq_true rfl⟩))
(.reject ⟨647, of_decide_eq_true rfl⟩))
(.reject ⟨1164, of_decide_eq_true rfl⟩)))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨1111, of_decide_eq_true rfl⟩))
(.reject ⟨1082, of_decide_eq_true rfl⟩))
(.reject ⟨667, of_decide_eq_true rfl⟩))
(.reject ⟨977, of_decide_eq_true rfl⟩))
(.reject ⟨975, of_decide_eq_true rfl⟩))
(.reject ⟨863, of_decide_eq_true rfl⟩))
(.reject ⟨862, of_decide_eq_true rfl⟩))
(.reject ⟨380, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨344, of_decide_eq_true rfl⟩))
(.reject ⟨661, of_decide_eq_true rfl⟩))
(.reject ⟨533, of_decide_eq_true rfl⟩))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨131, of_decide_eq_true rfl⟩))))
(.reject ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨375, of_decide_eq_true rfl⟩))))))
(.reject ⟨1214, of_decide_eq_true rfl⟩))
(.reject ⟨623, of_decide_eq_true rfl⟩))
(.reject ⟨896, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨145, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨76, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨114, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨113, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨115, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨148, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨149, of_decide_eq_true rfl⟩)
(.split ⟨171, of_decide_eq_true rfl⟩
(.reject ⟨150, of_decide_eq_true rfl⟩)
(.split ⟨187, of_decide_eq_true rfl⟩
(.reject ⟨151, of_decide_eq_true rfl⟩)
(.split ⟨197, of_decide_eq_true rfl⟩
(.reject ⟨152, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.reject ⟨153, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨372, of_decide_eq_true rfl⟩)
(.split ⟨150, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨204, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨385, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨576, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨769, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨186, of_decide_eq_true rfl⟩
(.split ⟨179, of_decide_eq_true rfl⟩
(.reject ⟨980, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨865, of_decide_eq_true rfl⟩)
(.split ⟨260, of_decide_eq_true rfl⟩
(.reject ⟨866, of_decide_eq_true rfl⟩)
(.split ⟨196, of_decide_eq_true rfl⟩
(.reject ⟨981, of_decide_eq_true rfl⟩)
(.split ⟨258, of_decide_eq_true rfl⟩
(.reject ⟨987, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨1145, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨1164, of_decide_eq_true rfl⟩)
(.split ⟨293, of_decide_eq_true rfl⟩
(.reject ⟨775, of_decide_eq_true rfl⟩)
(.split ⟨241, of_decide_eq_true rfl⟩
(.reject ⟨1165, of_decide_eq_true rfl⟩)
(.split ⟨237, of_decide_eq_true rfl⟩
(.reject ⟨1179, of_decide_eq_true rfl⟩)
(.split ⟨175, of_decide_eq_true rfl⟩
(.reject ⟨1188, of_decide_eq_true rfl⟩)
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨857, of_decide_eq_true rfl⟩)
(.split ⟨250, of_decide_eq_true rfl⟩
(.reject ⟨0, of_decide_eq_true rfl⟩)
(.split ⟨177, of_decide_eq_true rfl⟩
(.reject ⟨1226, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨183, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.accept ⟨110, of_decide_eq_true rfl⟩)
(.accept ⟨120, of_decide_eq_true rfl⟩))
(.reject ⟨1212, of_decide_eq_true rfl⟩))
(.reject ⟨623, of_decide_eq_true rfl⟩))
(.reject ⟨894, of_decide_eq_true rfl⟩))
(.split ⟨299, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨244, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨163, of_decide_eq_true rfl⟩
(.split ⟨164, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨160, of_decide_eq_true rfl⟩
(.split ⟨165, of_decide_eq_true rfl⟩
(.split ⟨162, of_decide_eq_true rfl⟩
(.split ⟨166, of_decide_eq_true rfl⟩
(.split ⟨167, of_decide_eq_true rfl⟩
(.split ⟨168, of_decide_eq_true rfl⟩
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨220, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨21, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨208, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.accept ⟨115, of_decide_eq_true rfl⟩)
(.accept ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨169, of_decide_eq_true rfl⟩))
(.reject ⟨1346, of_decide_eq_true rfl⟩))
(.reject ⟨1235, of_decide_eq_true rfl⟩))
(.reject ⟨1306, of_decide_eq_true rfl⟩))
(.reject ⟨1215, of_decide_eq_true rfl⟩))
(.reject ⟨535, of_decide_eq_true rfl⟩))
(.reject ⟨1103, of_decide_eq_true rfl⟩))
(.reject ⟨849, of_decide_eq_true rfl⟩))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩))
(.reject ⟨833, of_decide_eq_true rfl⟩))
(.reject ⟨839, of_decide_eq_true rfl⟩))
(.reject ⟨828, of_decide_eq_true rfl⟩))
(.reject ⟨827, of_decide_eq_true rfl⟩))
(.reject ⟨837, of_decide_eq_true rfl⟩))
(.reject ⟨834, of_decide_eq_true rfl⟩))
(.reject ⟨1027, of_decide_eq_true rfl⟩))
(.reject ⟨437, of_decide_eq_true rfl⟩))
(.reject ⟨537, of_decide_eq_true rfl⟩))
(.reject ⟨1211, of_decide_eq_true rfl⟩))
(.reject ⟨632, of_decide_eq_true rfl⟩))
(.reject ⟨593, of_decide_eq_true rfl⟩)))))))))))))))))
(.reject ⟨916, of_decide_eq_true rfl⟩))
(.reject ⟨131, of_decide_eq_true rfl⟩))))))))))))))))))))))
(.reject ⟨352, of_decide_eq_true rfl⟩))
(.reject ⟨1243, of_decide_eq_true rfl⟩))
(.reject ⟨1150, of_decide_eq_true rfl⟩))))))
(.reject ⟨762, of_decide_eq_true rfl⟩))
(.reject ⟨758, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨746, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩)))
(.reject ⟨272, of_decide_eq_true rfl⟩)))
(.reject ⟨596, of_decide_eq_true rfl⟩)))
(.reject ⟨589, of_decide_eq_true rfl⟩))
(.reject ⟨51, of_decide_eq_true rfl⟩)))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked213 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315808993308794220730220487243464704 2045256625924097598291283300530167756390857939345330113176572384326923831143829452316803568 cert213 = true := by
  decide +kernel
/-- The coverage subtree at node 173; `checked173` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert173 : Certificate 304 249 1790 := .split ⟨105, of_decide_eq_true rfl⟩ cert174 cert213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked173 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291283300530167756390857939345330113176572384326923831143829452316803568 cert173 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 2045256625924097598291283300530167756390857939345330113176572384326923831143829452316803568 24444431716428831883047889506956120900209964227892323815315808993308794220730220487243464704 2045256625924097598291283300530167756390857939345330113176612949146131134484677346819375600 ⟨105, of_decide_eq_true rfl⟩ cert174 cert213 (by decide +kernel) checked174 checked213
/-- The coverage subtree at node 214; `checked214` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert214 : Certificate 304 249 1790 := (.reject ⟨1427, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked214 : Certificate.checkMask projection candidates clauses 26481467692763317969316335195365499061261432621558260065951908877843968217152709298924290048 8220649589611512022837612120789595339389545679393862540431934972542531380492746133406192 cert214 = true := by
  decide +kernel
/-- The coverage subtree at node 172; `checked172` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert172 : Certificate 304 249 1790 := .split ⟨300, of_decide_eq_true rfl⟩ cert173 cert214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked172 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 8220649589611512022837612120789595339389545679393862540431934972542531380492746133406192 cert172 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 8220649589611512022837612120789595339389545679393862540431934972542531380492746133406192 26481467692763317969316335195365499061261432621558260065951908877843968217152709298924290048 2045256625924097598291283300530167756390857939345330113176572384326923831143829452316803568 ⟨300, of_decide_eq_true rfl⟩ cert173 cert214 (by decide +kernel) checked173 checked214
/-- The coverage subtree at node 215; `checked215` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert215 : Certificate 304 249 1790 := (.reject ⟨1402, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked215 : Certificate.checkMask projection candidates clauses 24452388888211388469322375622926470033651571526305081378794815852119877469341573126749421568 263477807054925748351496150440461897782247266636299061384511342251979428292212124877296 cert215 = true := by
  decide +kernel
/-- The coverage subtree at node 171; `checked171` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert171 : Certificate 304 249 1790 := .split ⟨292, of_decide_eq_true rfl⟩ cert172 cert215
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked171 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 263477807054925748351496150440461897782247266636299061384511342251979428292212124877296 cert171 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 263477807054925748351496150440461897782247266636299061384511342251979428292212124877296 24452388888211388469322375622926470033651571526305081378794815852119877469341573126749421568 8220649589611512022837612120789595339389545679393862540431934972542531380492746133406192 ⟨292, of_decide_eq_true rfl⟩ cert172 cert215 (by decide +kernel) checked172 checked215
/-- The coverage subtree at node 216; `checked216` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert216 : Certificate 304 249 1790 := (.reject ⟨1384, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked216 : Certificate.checkMask projection candidates clauses 24444439487104400785964173184803748194285590797519680023873853435739225873006513413574885376 255707131486022832067818302813167822155677639280090503299504092613023811151391290884592 cert216 = true := by
  decide +kernel
/-- The coverage subtree at node 170; `checked170` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert170 : Certificate 304 249 1790 := .split ⟨282, of_decide_eq_true rfl⟩ cert171 cert216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked170 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 255707131486022832067818302813167822155677639280090503299504092613023811151391290884592 cert170 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 255707131486022832067818302813167822155677639280090503299504092613023811151391290884592 24444439487104400785964173184803748194285590797519680023873853435739225873006513413574885376 263477807054925748351496150440461897782247266636299061384511342251979428292212124877296 ⟨282, of_decide_eq_true rfl⟩ cert171 cert216 (by decide +kernel) checked171 checked216
/-- The coverage subtree at node 217; `checked217` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert217 : Certificate 304 249 1790 := (.reject ⟨636, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked217 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323817974224420059418663196986713301581824 255707131486022832067818302813167822155677639280087844843512522781278003537270730195440 cert217 = true := by
  decide +kernel
/-- The coverage subtree at node 169; `checked169` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert169 : Certificate 304 249 1790 := .split ⟨121, of_decide_eq_true rfl⟩ cert170 cert217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked169 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 255707131486022832067818302813167822155677639280087844843512522781278003537270730195440 cert169 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 255707131486022832067818302813167822155677639280087844843512522781278003537270730195440 24444431716428831883047889506956120900209964227892323817974224420059418663196986713301581824 255707131486022832067818302813167822155677639280090503299504092613023811151391290884592 ⟨121, of_decide_eq_true rfl⟩ cert170 cert217 (by decide +kernel) checked170 checked217
/-- The coverage subtree at node 218; `checked218` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert218 : Certificate 304 249 1790 := (.reject ⟨1376, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked218 : Certificate.checkMask projection candidates clauses 24444433659097724108776960426418027723728870870299162867455289680301996656293657797949390848 253764462593797102996898840906344303249035232441035705322260710371539099252065521697264 cert218 = true := by
  decide +kernel
/-- The coverage subtree at node 168; `checked168` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert168 : Certificate 304 249 1790 := .split ⟨280, of_decide_eq_true rfl⟩ cert169 cert218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked168 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 253764462593797102996898840906344303249035232441035705322260710371539099252065521697264 cert168 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 253764462593797102996898840906344303249035232441035705322260710371539099252065521697264 24444433659097724108776960426418027723728870870299162867455289680301996656293657797949390848 255707131486022832067818302813167822155677639280087844843512522781278003537270730195440 ⟨280, of_decide_eq_true rfl⟩ cert169 cert218 (by decide +kernel) checked169 checked218
/-- The coverage subtree at node 219; `checked219` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert219 : Certificate 304 249 1790 := (.reject ⟨1317, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked219 : Certificate.checkMask projection candidates clauses 24444431716428831883047889507058964935042539605527009389225602835051007908991471334200180736 253764462593797102996898738062309470673657597755461795487854148950547497153324062409200 cert219 = true := by
  decide +kernel
/-- The coverage subtree at node 167; `checked167` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert167 : Certificate 304 249 1790 := .split ⟨206, of_decide_eq_true rfl⟩ cert168 cert219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked167 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 253764462593797102996898738062309470673657597755461795487854148950547497153324062409200 cert167 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 253764462593797102996898738062309470673657597755461795487854148950547497153324062409200 24444431716428831883047889507058964935042539605527009389225602835051007908991471334200180736 253764462593797102996898840906344303249035232441035705322260710371539099252065521697264 ⟨206, of_decide_eq_true rfl⟩ cert168 cert219 (by decide +kernel) checked168 checked219
/-- The coverage subtree at node 165; `checked165` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert165 : Certificate 304 249 1790 := .split ⟨116, of_decide_eq_true rfl⟩ cert166 cert167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked165 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815232691678753029675332884651473371136 253764462593797102996898738062309470673657597755461795487854148950547497153324062409200 cert165 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815232691678753029675332884651473371136 253764462593797102996898738062309470673657597755461795487854148950547497153324062409200 24444431716428831883047889506956120900209964227892323815315768428489586917389372592740892672 253764462593797102996898738062309470673657597755461878564603885507789553641265329930736 ⟨116, of_decide_eq_true rfl⟩ cert166 cert167 (by decide +kernel) checked166 checked167
/-- The coverage subtree at node 220; `checked220` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert220 : Certificate 304 249 1790 := (.reject ⟨1290, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked220 : Certificate.checkMask projection candidates clauses 24444431716428831883047892876949454294039938561269209692686525883396082492904444789424652288 253764462593797102993528744728915640699324220869584341653649505897729925593186111128048 cert220 = true := by
  decide +kernel
/-- The coverage subtree at node 164; `checked164` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert164 : Certificate 304 249 1790 := .split ⟨221, of_decide_eq_true rfl⟩ cert165 cert220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked164 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815232691678753029675332884651473371136 253764462593797102993528744728915640699324220869584341653649505897729925593186111128048 cert164 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815232691678753029675332884651473371136 253764462593797102993528744728915640699324220869584341653649505897729925593186111128048 24444431716428831883047892876949454294039938561269209692686525883396082492904444789424652288 253764462593797102996898738062309470673657597755461795487854148950547497153324062409200 ⟨221, of_decide_eq_true rfl⟩ cert165 cert220 (by decide +kernel) checked165 checked220
/-- The coverage subtree at node 221; `checked221` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert221 : Certificate 304 249 1790 := (.reject ⟨77, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked221 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815232691678753029675332884651474419712 253764462593797102993528744728915640699324220869584341653649505897729925593186110079472 cert221 = true := by
  decide +kernel
/-- The coverage subtree at node 163; `checked163` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert163 : Certificate 304 249 1790 := .split ⟨20, of_decide_eq_true rfl⟩ cert164 cert221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked163 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815232691678753029675332884651473371136 253764462593797102993528744728915640699324220869584341653649505897729925593186110079472 cert163 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815232691678753029675332884651473371136 253764462593797102993528744728915640699324220869584341653649505897729925593186110079472 24444431716428831883047889506956120900209964227892323815232691678753029675332884651474419712 253764462593797102993528744728915640699324220869584341653649505897729925593186111128048 ⟨20, of_decide_eq_true rfl⟩ cert164 cert221 (by decide +kernel) checked164 checked221
/-- The coverage subtree at node 222; `checked222` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert222 : Certificate 304 249 1790 := (.reject ⟨1288, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked222 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815232691678753029675332884651540480000 253764462593797102993528744728915640699324220869584341653649505897729925593186042970608 cert222 = true := by
  decide +kernel
/-- The coverage subtree at node 162; `checked162` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert162 : Certificate 304 249 1790 := .split ⟨26, of_decide_eq_true rfl⟩ cert163 cert222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked162 : Certificate.checkMask projection candidates clauses 24444431716428831883047889506956120900209964227892323815232691678753029675332884651473371136 253764462593797102993528744728915640699324220869584341653649505897729925593186042970608 cert162 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716428831883047889506956120900209964227892323815232691678753029675332884651473371136 253764462593797102993528744728915640699324220869584341653649505897729925593186042970608 24444431716428831883047889506956120900209964227892323815232691678753029675332884651540480000 253764462593797102993528744728915640699324220869584341653649505897729925593186110079472 ⟨26, of_decide_eq_true rfl⟩ cert163 cert222 (by decide +kernel) checked163 checked222
/-- The coverage subtree at node 160; `checked160` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert160 : Certificate 304 249 1790 := .split ⟨265, of_decide_eq_true rfl⟩ cert161 cert162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked160 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462593797102993528744728915640699324220869584341653649505897729925593186042970608 cert160 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462593797102993528744728915640699324220869584341653649505897729925593186042970608 24444431716428831883047889506956120900209964227892323815232691678753029675332884651473371136 253764521879346792499420801597259965147533041743816490461618294100012937644708418617840 ⟨265, of_decide_eq_true rfl⟩ cert161 cert162 (by decide +kernel) checked161 checked162
/-- The coverage subtree at node 223; `checked223` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert223 : Certificate 304 249 1790 := (.reject ⟨1236, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked223 : Certificate.checkMask projection candidates clauses 24444431716369575281380692943948108448631768191048412900580050120105837256716835107380133888 253764462564849080684199695873022894447152243906266845487239364887865529591207760560624 cert223 = true := by
  decide +kernel
/-- The coverage subtree at node 159; `checked159` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert159 : Certificate 304 249 1790 := .split ⟨254, of_decide_eq_true rfl⟩ cert160 cert223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked159 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849080684199695873022894447152243906266845487239364887865529591207760560624 cert159 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849080684199695873022894447152243906266845487239364887865529591207760560624 24444431716369575281380692943948108448631768191048412900580050120105837256716835107380133888 253764462593797102993528744728915640699324220869584341653649505897729925593186042970608 ⟨254, of_decide_eq_true rfl⟩ cert160 cert223 (by decide +kernel) checked160 checked223
/-- The coverage subtree at node 224; `checked224` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert224 : Certificate 304 249 1790 := (.reject ⟨1160, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked224 : Certificate.checkMask projection candidates clauses 24444431716369546333385990600286414811035255042520557684893688145853508938541483225992921088 253764462564849053077214308710767744708128794798165035682803476206319308941110865363440 cert224 = true := by
  decide +kernel
/-- The coverage subtree at node 158; `checked158` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert158 : Certificate 304 249 1790 := .split ⟨234, of_decide_eq_true rfl⟩ cert159 cert224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked158 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214308710767744708128794798165035682803476206319308941110865363440 cert158 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214308710767744708128794798165035682803476206319308941110865363440 24444431716369546333385990600286414811035255042520557684893688145853508938541483225992921088 253764462564849080684199695873022894447152243906266845487239364887865529591207760560624 ⟨234, of_decide_eq_true rfl⟩ cert159 cert224 (by decide +kernel) checked159 checked224
/-- The coverage subtree at node 225; `checked225` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert225 : Certificate 304 249 1790 := (.reject ⟨1004, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked225 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614900859493929775009346991545176224872567349595314615921933025280 253764462564849053077214307103829700449138519256202943341640873684116315158318030062064 cert225 = true := by
  decide +kernel
/-- The coverage subtree at node 157; `checked157` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert157 : Certificate 304 249 1790 := .split ⟨200, of_decide_eq_true rfl⟩ cert158 cert225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked157 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214307103829700449138519256202943341640873684116315158318030062064 cert157 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214307103829700449138519256202943341640873684116315158318030062064 24444431716369546333358383614900859493929775009346991545176224872567349595314615921933025280 253764462564849053077214308710767744708128794798165035682803476206319308941110865363440 ⟨200, of_decide_eq_true rfl⟩ cert158 cert225 (by decide +kernel) checked158 checked225
/-- The coverage subtree at node 226; `checked226` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert226 : Certificate 304 249 1790 := (.reject ⟨998, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked226 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614902466431974033999622533507268566035169871798308398714768326656 253764462564849053077214303889953611931157968172278758659315668639710327592732359459312 cert226 = true := by
  decide +kernel
/-- The coverage subtree at node 156; `checked156` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert156 : Certificate 304 249 1790 := .split ⟨201, of_decide_eq_true rfl⟩ cert157 cert226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked156 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214303889953611931157968172278758659315668639710327592732359459312 cert156 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214303889953611931157968172278758659315668639710327592732359459312 24444431716369546333358383614902466431974033999622533507268566035169871798308398714768326656 253764462564849053077214307103829700449138519256202943341640873684116315158318030062064 ⟨201, of_decide_eq_true rfl⟩ cert157 cert226 (by decide +kernel) checked157 checked226
/-- The coverage subtree at node 227; `checked227` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert227 : Certificate 304 249 1790 := (.reject ⟨881, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked227 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252558950507100803227299800577764265445759558311373464928256 253764462564849053077214303889950546940076236394562041965261368021343090114487992254960 cert227 = true := by
  decide +kernel
/-- The coverage subtree at node 155; `checked155` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert155 : Certificate 304 249 1790 := .split ⟨181, of_decide_eq_true rfl⟩ cert156 cert227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked155 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214303889950546940076236394562041965261368021343090114487992254960 cert155 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214303889950546940076236394562041965261368021343090114487992254960 24444431716369546333358383614899252558950507100803227299800577764265445759558311373464928256 253764462564849053077214303889953611931157968172278758659315668639710327592732359459312 ⟨181, of_decide_eq_true rfl⟩ cert156 cert227 (by decide +kernel) checked156 checked227
/-- The coverage subtree at node 228; `checked228` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert228 : Certificate 304 249 1790 := (.reject ⟨652, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked228 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252555885516019071449753225067170434059124008136844981829632 253764462564849053077214303889950546940076236394391900781800898789611402810772108149232 cert228 = true := by
  decide +kernel
/-- The coverage subtree at node 154; `checked154` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert154 : Certificate 304 249 1790 := .split ⟨127, of_decide_eq_true rfl⟩ cert155 cert228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked154 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214303889950546940076236394391900781800898789611402810772108149232 cert154 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214303889950546940076236394391900781800898789611402810772108149232 24444431716369546333358383614899252555885516019071449753225067170434059124008136844981829632 253764462564849053077214303889950546940076236394562041965261368021343090114487992254960 ⟨127, of_decide_eq_true rfl⟩ cert155 cert228 (by decide +kernel) checked155 checked228
/-- The coverage subtree at node 229; `checked229` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert229 : Certificate 304 249 1790 := (.reject ⟨648, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked229 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252555885516019071449668154475440199443258164484987039776768 253764462564849053077214303889950546940076236394306830190070664173745559158914166096368 cert229 = true := by
  decide +kernel
/-- The coverage subtree at node 153; `checked153` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert153 : Certificate 304 249 1790 := .split ⟨126, of_decide_eq_true rfl⟩ cert154 cert229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked153 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214303889950546940076236394306830190070664173745559158914166096368 cert153 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214303889950546940076236394306830190070664173745559158914166096368 24444431716369546333358383614899252555885516019071449668154475440199443258164484987039776768 253764462564849053077214303889950546940076236394391900781800898789611402810772108149232 ⟨126, of_decide_eq_true rfl⟩ cert154 cert229 (by decide +kernel) checked154 checked229
/-- The coverage subtree at node 230; `checked230` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert230 : Certificate 304 249 1790 := (.reject ⟨605, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked230 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252555885516019071449583084208228518485819047616285118300160 253764462564849053077214303889950546940076236394306829865552110515318832375758145520112 cert230 = true := by
  decide +kernel
/-- The coverage subtree at node 152; `checked152` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert152 : Certificate 304 249 1790 := .split ⟨108, of_decide_eq_true rfl⟩ cert153 cert230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked152 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214303889950546940076236394306829865552110515318832375758145520112 cert152 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214303889950546940076236394306829865552110515318832375758145520112 24444431716369546333358383614899252555885516019071449583084208228518485819047616285118300160 253764462564849053077214303889950546940076236394306830190070664173745559158914166096368 ⟨108, of_decide_eq_true rfl⟩ cert153 cert230 (by decide +kernel) checked153 checked230
/-- The coverage subtree at node 231; `checked231` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert231 : Certificate 304 249 1790 := (.reject ⟨608, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked231 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252555885516019071449583084532747072144245774399441138876416 253764462564849053077214303889950546940076236394306829216515003198465378809446104367600 cert231 = true := by
  decide +kernel
/-- The coverage subtree at node 151; `checked151` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert151 : Certificate 304 249 1790 := .split ⟨109, of_decide_eq_true rfl⟩ cert152 cert231
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked151 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214303889950546940076236394306829216515003198465378809446104367600 cert151 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214303889950546940076236394306829216515003198465378809446104367600 24444431716369546333358383614899252555885516019071449583084532747072144245774399441138876416 253764462564849053077214303889950546940076236394306829865552110515318832375758145520112 ⟨109, of_decide_eq_true rfl⟩ cert152 cert231 (by decide +kernel) checked152 checked231
/-- The coverage subtree at node 232; `checked232` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert232 : Certificate 304 249 1790 := (.reject ⟨29, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked232 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097724160 253764462564849053077214303889950546940076236394306829216515003198465378809446104367344 cert232 = true := by
  decide +kernel
/-- The coverage subtree at node 150; `checked150` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert150 : Certificate 304 249 1790 := .split ⟨8, of_decide_eq_true rfl⟩ cert151 cert232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked150 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214303889950546940076236394306829216515003198465378809446104367344 cert150 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214303889950546940076236394306829216515003198465378809446104367344 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097724160 253764462564849053077214303889950546940076236394306829216515003198465378809446104367600 ⟨8, of_decide_eq_true rfl⟩ cert151 cert232 (by decide +kernel) checked151 checked232
/-- The coverage subtree at node 233; `checked233` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert233 : Certificate 304 249 1790 := (.reject ⟨215, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked233 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320973866586079232 253764462564849053077214303889950546940076236394306829216515003198465378668708616012016 cert233 = true := by
  decide +kernel
/-- The coverage subtree at node 149; `checked149` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert149 : Certificate 304 249 1790 := .split ⟨47, of_decide_eq_true rfl⟩ cert150 cert233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked149 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214303889950546940076236394306829216515003198465378668708616012016 cert149 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214303889950546940076236394306829216515003198465378668708616012016 24444431716369546333358383614899252555885516019071449583083883709964827392320973866586079232 253764462564849053077214303889950546940076236394306829216515003198465378809446104367344 ⟨47, of_decide_eq_true rfl⟩ cert150 cert233 (by decide +kernel) checked150 checked233
/-- The coverage subtree at node 234; `checked234` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert234 : Certificate 304 249 1790 := (.reject ⟨135, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked234 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320834228609351680 253764462564849053077214303889950546940076236394306829216515003198465378667609104384240 cert234 = true := by
  decide +kernel
/-- The coverage subtree at node 148; `checked148` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert148 : Certificate 304 249 1790 := .split ⟨40, of_decide_eq_true rfl⟩ cert149 cert234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked148 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214303889950546940076236394306829216515003198465378667609104384240 cert148 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214303889950546940076236394306829216515003198465378667609104384240 24444431716369546333358383614899252555885516019071449583083883709964827392320834228609351680 253764462564849053077214303889950546940076236394306829216515003198465378668708616012016 ⟨40, of_decide_eq_true rfl⟩ cert149 cert234 (by decide +kernel) checked149 checked234
/-- The coverage subtree at node 235; `checked235` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert235 : Certificate 304 249 1790 := (.reject ⟨934, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked235 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252604925373326779893050550988578774721268120485038972993536 253764462564849053077214303889901507082768527950839362111646193304589579015699229114608 cert235 = true := by
  decide +kernel
/-- The coverage subtree at node 147; `checked147` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert147 : Certificate 304 249 1790 := .split ⟨185, of_decide_eq_true rfl⟩ cert148 cert235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked147 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214303889901507082768527950839362111646193304589579015699229114608 cert147 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214303889901507082768527950839362111646193304589579015699229114608 24444431716369546333358383614899252604925373326779893050550988578774721268120485038972993536 253764462564849053077214303889950546940076236394306829216515003198465378667609104384240 ⟨185, of_decide_eq_true rfl⟩ cert148 cert235 (by decide +kernel) checked148 checked235
/-- The coverage subtree at node 236; `checked236` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert236 : Certificate 304 249 1790 := (.reject ⟨643, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked236 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252555885516019071449588400795693104490883936061370219102208 253764462564849053077214303889901507082768527950834045199663053641097963787458107736304 cert236 = true := by
  decide +kernel
/-- The coverage subtree at node 146; `checked146` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert146 : Certificate 304 249 1790 := .split ⟨122, of_decide_eq_true rfl⟩ cert147 cert236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked146 : Certificate.checkMask projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214303889901507082768527950834045199663053641097963787458107736304 cert146 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077214303889901507082768527950834045199663053641097963787458107736304 24444431716369546333358383614899252555885516019071449588400795693104490883936061370219102208 253764462564849053077214303889901507082768527950839362111646193304589579015699229114608 ⟨122, of_decide_eq_true rfl⟩ cert147 cert236 (by decide +kernel) checked147 checked236
/-- The coverage subtree at node 144; `checked144` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert144 : Certificate 304 249 1790 := .split ⟨210, of_decide_eq_true rfl⟩ cert145 cert146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked144 : Certificate.checkMask projection candidates clauses 24444431716369546333358383613253747998564309976916480400526533204982091526687253265749114880 253764462564849053077214303889901507082768527950834045199663053641097963787458107736304 cert144 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716369546333358383613253747998564309976916480400526533204982091526687253265749114880 253764462564849053077214303889901507082768527950834045199663053641097963787458107736304 24444431716369546333358383614899252555885516019071449583083883709964827392320833129097723904 253764462564849053077215949394458828288810682920016602550168036376963597367321456345328 ⟨210, of_decide_eq_true rfl⟩ cert145 cert146 (by decide +kernel) checked145 checked146
/-- The coverage subtree at node 237; `checked237` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert237 : Certificate 304 249 1790 := (.reject ⟨1054, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked237 : Certificate.checkMask projection candidates clauses 24444431716369546333358383823878331335678683372752535767867397842772282327785475774371069952 253764462564849053077003679306564392709372691895466704335025263450296865564949485781232 cert237 = true := by
  decide +kernel
/-- The coverage subtree at node 143; `checked143` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert143 : Certificate 304 249 1790 := .split ⟨217, of_decide_eq_true rfl⟩ cert144 cert237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked143 : Certificate.checkMask projection candidates clauses 24444431716369546333358383613253747998564309976916480400526533204982091526687253265749114880 253764462564849053077003679306564392709372691895466704335025263450296865564949485781232 cert143 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716369546333358383613253747998564309976916480400526533204982091526687253265749114880 253764462564849053077003679306564392709372691895466704335025263450296865564949485781232 24444431716369546333358383823878331335678683372752535767867397842772282327785475774371069952 253764462564849053077214303889901507082768527950834045199663053641097963787458107736304 ⟨217, of_decide_eq_true rfl⟩ cert144 cert237 (by decide +kernel) checked144 checked237
/-- The coverage subtree at node 238; `checked238` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert238 : Certificate 304 249 1790 := (.reject ⟨1037, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked238 : Certificate.checkMask projection candidates clauses 24444431716369546333358383639581820915703606651395987321444141284705865376824531079326859264 253764462564849053076977351233647253412698212388545786726945539676446728287135908036848 cert238 = true := by
  decide +kernel
/-- The coverage subtree at node 142; `checked142` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert142 : Certificate 304 249 1790 := .split ⟨214, of_decide_eq_true rfl⟩ cert143 cert238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked142 : Certificate.checkMask projection candidates clauses 24444431716369546333358383613253747998564309976916480400526533204982091526687253265749114880 253764462564849053076977351233647253412698212388545786726945539676446728287135908036848 cert142 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716369546333358383613253747998564309976916480400526533204982091526687253265749114880 253764462564849053076977351233647253412698212388545786726945539676446728287135908036848 24444431716369546333358383639581820915703606651395987321444141284705865376824531079326859264 253764462564849053077003679306564392709372691895466704335025263450296865564949485781232 ⟨214, of_decide_eq_true rfl⟩ cert143 cert238 (by decide +kernel) checked143 checked238
/-- The coverage subtree at node 239; `checked239` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert239 : Certificate 304 249 1790 := (.reject ⟨1030, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked239 : Certificate.checkMask projection candidates clauses 24444431716369546333358383616544757113206722061226418765641234214947563257954412992446332928 253764462564849053076974060224532611000613902450180672025935574204715461127409210818800 cert239 = true := by
  decide +kernel
/-- The coverage subtree at node 141; `checked141` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert141 : Certificate 304 249 1790 := .split ⟨211, of_decide_eq_true rfl⟩ cert142 cert239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked141 : Certificate.checkMask projection candidates clauses 24444431716369546333358383613253747998564309976916480400526533204982091526687253265749114880 253764462564849053076974060224532611000613902450180672025935574204715461127409210818800 cert141 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716369546333358383613253747998564309976916480400526533204982091526687253265749114880 253764462564849053076974060224532611000613902450180672025935574204715461127409210818800 24444431716369546333358383616544757113206722061226418765641234214947563257954412992446332928 253764462564849053076977351233647253412698212388545786726945539676446728287135908036848 ⟨211, of_decide_eq_true rfl⟩ cert142 cert239 (by decide +kernel) checked142 checked239
/-- The coverage subtree at node 240; `checked240` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert240 : Certificate 304 249 1790 := (.reject ⟨1018, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked240 : Certificate.checkMask projection candidates clauses 24444431716369546333358383613305170015980597665733823187481450408262802022488302636478758912 253764462564849053076974008802515194712925085107393717108732293494219660078038481174768 cert240 = true := by
  decide +kernel
/-- The coverage subtree at node 140; `checked140` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert140 : Certificate 304 249 1790 := .split ⟨205, of_decide_eq_true rfl⟩ cert141 cert240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked140 : Certificate.checkMask projection candidates clauses 24444431716369546333358383613253747998564309976916480400526533204982091526687253265749114880 253764462564849053076974008802515194712925085107393717108732293494219660078038481174768 cert140 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716369546333358383613253747998564309976916480400526533204982091526687253265749114880 253764462564849053076974008802515194712925085107393717108732293494219660078038481174768 24444431716369546333358383613305170015980597665733823187481450408262802022488302636478758912 253764462564849053076974060224532611000613902450180672025935574204715461127409210818800 ⟨205, of_decide_eq_true rfl⟩ cert141 cert240 (by decide +kernel) checked141 checked240
/-- The coverage subtree at node 241; `checked241` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert241 : Certificate 304 249 1790 := (.reject ⟨1014, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked241 : Certificate.checkMask projection candidates clauses 24444431716369546333358383613266603502918381899120816097265262505802269150637515608431525888 253764462564849053076973995947010840641002880771696978379431473316595709815695798763760 cert241 = true := by
  decide +kernel
/-- The coverage subtree at node 139; `checked139` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert139 : Certificate 304 249 1790 := .split ⟨203, of_decide_eq_true rfl⟩ cert140 cert241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked139 : Certificate.checkMask projection candidates clauses 24444431716369546333358383613253747998564309976916480400526533204982091526687253265749114880 253764462564849053076973995947010840641002880771696978379431473316595709815695798763760 cert139 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716369546333358383613253747998564309976916480400526533204982091526687253265749114880 253764462564849053076973995947010840641002880771696978379431473316595709815695798763760 24444431716369546333358383613266603502918381899120816097265262505802269150637515608431525888 253764462564849053076974008802515194712925085107393717108732293494219660078038481174768 ⟨203, of_decide_eq_true rfl⟩ cert140 cert241 (by decide +kernel) checked140 checked241
/-- The coverage subtree at node 242; `checked242` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert242 : Certificate 304 249 1790 := (.reject ⟨520, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked242 : Certificate.checkMask projection candidates clauses 24444431716369546333358383613253747998564309976916480400526533207457971605258013815547363328 253764462564849053076973995947010840641002880771696978379428997436517139055146000515312 cert242 = true := by
  decide +kernel
/-- The coverage subtree at node 138; `checked138` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert138 : Certificate 304 249 1790 := .split ⟨91, of_decide_eq_true rfl⟩ cert139 cert242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked138 : Certificate.checkMask projection candidates clauses 24444431716369546333358383613253747998564309976916480400526533204982091526687253265749114880 253764462564849053076973995947010840641002880771696978379428997436517139055146000515312 cert138 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716369546333358383613253747998564309976916480400526533204982091526687253265749114880 253764462564849053076973995947010840641002880771696978379428997436517139055146000515312 24444431716369546333358383613253747998564309976916480400526533207457971605258013815547363328 253764462564849053076973995947010840641002880771696978379431473316595709815695798763760 ⟨91, of_decide_eq_true rfl⟩ cert139 cert242 (by decide +kernel) checked139 checked242
/-- The coverage subtree at node 243; `checked243` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert243 : Certificate 304 249 1790 := (.reject ⟨436, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked243 : Certificate.checkMask projection candidates clauses 24444431716369546333358383613253747998564309976916480400526533204984509378326482524098527232 253764462564849053076973995947010840641002880771696978379428995018665499825887651102960 cert243 = true := by
  decide +kernel
/-- The coverage subtree at node 137; `checked137` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert137 : Certificate 304 249 1790 := .split ⟨81, of_decide_eq_true rfl⟩ cert138 cert243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked137 : Certificate.checkMask projection candidates clauses 24444431716369546333358383613253747998564309976916480400526533204982091526687253265749114880 253764462564849053076973995947010840641002880771696978379428995018665499825887651102960 cert137 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716369546333358383613253747998564309976916480400526533204982091526687253265749114880 253764462564849053076973995947010840641002880771696978379428995018665499825887651102960 24444431716369546333358383613253747998564309976916480400526533204984509378326482524098527232 253764462564849053076973995947010840641002880771696978379428997436517139055146000515312 ⟨81, of_decide_eq_true rfl⟩ cert138 cert243 (by decide +kernel) checked138 checked243
/-- The coverage subtree at node 244; `checked244` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert244 : Certificate 304 249 1790 := (.reject ⟨9, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked244 : Certificate.checkMask projection candidates clauses 24444431716369546333358383613253747998564309976916480400526533204982091526687253265749114896 253764462564849053076973995947010840641002880771696978379428995018665499825887651102944 cert244 = true := by
  decide +kernel
/-- The coverage subtree at node 136; `checked136` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert136 : Certificate 304 249 1790 := .split ⟨4, of_decide_eq_true rfl⟩ cert137 cert244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked136 : Certificate.checkMask projection candidates clauses 24444431716369546333358383613253747998564309976916480400526533204982091526687253265749114880 253764462564849053076973995947010840641002880771696978379428995018665499825887651102944 cert136 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716369546333358383613253747998564309976916480400526533204982091526687253265749114880 253764462564849053076973995947010840641002880771696978379428995018665499825887651102944 24444431716369546333358383613253747998564309976916480400526533204982091526687253265749114896 253764462564849053076973995947010840641002880771696978379428995018665499825887651102960 ⟨4, of_decide_eq_true rfl⟩ cert137 cert244 (by decide +kernel) checked137 checked244
/-- The coverage subtree at node 245; `checked245` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert245 : Certificate 304 249 1790 := (.reject ⟨222, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked245 : Certificate.checkMask projection candidates clauses 24444431716369546333358383613253747998564309976916480400526533204982091526687534740725825536 253764462564849053076973995947010840641002880771696978379428995018665499544412674392288 cert245 = true := by
  decide +kernel
/-- The coverage subtree at node 135; `checked135` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert135 : Certificate 304 249 1790 := .split ⟨48, of_decide_eq_true rfl⟩ cert136 cert245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked135 : Certificate.checkMask projection candidates clauses 24444431716369546333358383613253747998564309976916480400526533204982091526687253265749114880 253764462564849053076973995947010840641002880771696978379428995018665499544412674392288 cert135 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716369546333358383613253747998564309976916480400526533204982091526687253265749114880 253764462564849053076973995947010840641002880771696978379428995018665499544412674392288 24444431716369546333358383613253747998564309976916480400526533204982091526687534740725825536 253764462564849053076973995947010840641002880771696978379428995018665499825887651102944 ⟨48, of_decide_eq_true rfl⟩ cert136 cert245 (by decide +kernel) checked136 checked245
/-- The coverage subtree at node 133; `checked133` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert133 : Certificate 304 249 1790 := .split ⟨266, of_decide_eq_true rfl⟩ cert134 cert135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked133 : Certificate.checkMask projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405686960663150220997820416 253764462564849053076973995947010840641002880771696978379428995018665499544412674392288 cert133 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405686960663150220997820416 253764462564849053076973995947010840641002880771696978379428995018665499544412674392288 24444431716369546333358383613253747998564309976916480400526533204982091526687253265749114880 253764581135948432088758109683699489537420522520161275995366571423231523647457425686752 ⟨266, of_decide_eq_true rfl⟩ cert134 cert135 (by decide +kernel) checked134 checked135
/-- The coverage subtree at node 131; `checked131` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert131 : Certificate 304 249 1790 := .split ⟨78, of_decide_eq_true rfl⟩ cert132 cert133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked131 : Certificate.checkMask projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405384729208246563704143872 253764462564849053076973995947010840641002880771696978379428995018665499544412674392288 cert131 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405384729208246563704143872 253764462564849053076973995947010840641002880771696978379428995018665499544412674392288 24444431716250975233979371829140011309915413559274731936228917267405686960663150220997820416 253764462564849053076973995947010840641002880771696978379428995320896954448069968068832 ⟨78, of_decide_eq_true rfl⟩ cert132 cert133 (by decide +kernel) checked132 checked133
/-- The coverage subtree at node 246; `checked246` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert246 : Certificate 304 249 1790 := (.reject ⟨988, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked246 : Certificate.checkMask projection candidates clauses 24444431716250975233979371829140413044426478306843617426752002558056015279956692261912969216 253764462564849053076973995545276329576255311886206455294138344388114751098714465566944 cert246 = true := by
  decide +kernel
/-- The coverage subtree at node 130; `checked130` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert130 : Certificate 304 249 1790 := .split ⟨198, of_decide_eq_true rfl⟩ cert131 cert246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked130 : Certificate.checkMask projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405384729208246563704143872 253764462564849053076973995545276329576255311886206455294138344388114751098714465566944 cert130 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405384729208246563704143872 253764462564849053076973995545276329576255311886206455294138344388114751098714465566944 24444431716250975233979371829140413044426478306843617426752002558056015279956692261912969216 253764462564849053076973995947010840641002880771696978379428995018665499544412674392288 ⟨198, of_decide_eq_true rfl⟩ cert131 cert246 (by decide +kernel) checked131 checked246
/-- The coverage subtree at node 247; `checked247` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert247 : Certificate 304 249 1790 := (.reject ⟨829, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked247 : Certificate.checkMask projection candidates clauses 24444431716250975233979371829140011309915416482278006598034753674775050161774285875569229824 253764462564849053076973995545276329573332308611544649457730974722682185059402600480992 cert247 = true := by
  decide +kernel
/-- The coverage subtree at node 129; `checked129` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert129 : Certificate 304 249 1790 := .split ⟨161, of_decide_eq_true rfl⟩ cert130 cert247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked129 : Certificate.checkMask projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405384729208246563704143872 253764462564849053076973995545276329573332308611544649457730974722682185059402600480992 cert129 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405384729208246563704143872 253764462564849053076973995545276329573332308611544649457730974722682185059402600480992 24444431716250975233979371829140011309915416482278006598034753674775050161774285875569229824 253764462564849053076973995545276329576255311886206455294138344388114751098714465566944 ⟨161, of_decide_eq_true rfl⟩ cert130 cert247 (by decide +kernel) checked130 checked247
/-- The coverage subtree at node 127; `checked127` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert127 : Certificate 304 249 1790 := .split ⟨19, of_decide_eq_true rfl⟩ cert128 cert129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked127 : Certificate.checkMask projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405384729208246563703619584 253764462564849053076973995545276329573332308611544649457730974722682185059402600480992 cert127 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405384729208246563703619584 253764462564849053076973995545276329573332308611544649457730974722682185059402600480992 24444431716250975233979371829140011309915413559274731936228917267405384729208246563704143872 253764462564849053076973995545276329573332308611544649457730974722682185059402601005280 ⟨19, of_decide_eq_true rfl⟩ cert128 cert129 (by decide +kernel) checked128 checked129
/-- The coverage subtree at node 125; `checked125` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert125 : Certificate 304 249 1790 := .split ⟨18, of_decide_eq_true rfl⟩ cert126 cert127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked125 : Certificate.checkMask projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405384729208246563703357440 253764462564849053076973995545276329573332308611544649457730974722682185059402600480992 cert125 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405384729208246563703357440 253764462564849053076973995545276329573332308611544649457730974722682185059402600480992 24444431716250975233979371829140011309915413559274731936228917267405384729208246563703619584 253764462564849053076973995545276329573332308611544649457730974722682185059402600743136 ⟨18, of_decide_eq_true rfl⟩ cert126 cert127 (by decide +kernel) checked126 checked127
/-- The coverage subtree at node 248; `checked248` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert248 : Certificate 304 249 1790 := (.reject ⟨716, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked248 : Certificate.checkMask projection candidates clauses 24444431716250975233979371829140011309915413559274775492371883147528708041157997830034423808 253764462564849053076973995545276329573332308567988506491850851399370235308136269414624 cert248 = true := by
  decide +kernel
/-- The coverage subtree at node 124; `checked124` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert124 : Certificate 304 249 1790 := .split ⟨135, of_decide_eq_true rfl⟩ cert125 cert248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked124 : Certificate.checkMask projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405384729208246563703357440 253764462564849053076973995545276329573332308567988506491850851399370235308136269414624 cert124 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405384729208246563703357440 253764462564849053076973995545276329573332308567988506491850851399370235308136269414624 24444431716250975233979371829140011309915413559274775492371883147528708041157997830034423808 253764462564849053076973995545276329573332308611544649457730974722682185059402600480992 ⟨135, of_decide_eq_true rfl⟩ cert125 cert248 (by decide +kernel) checked125 checked248
/-- The coverage subtree at node 249; `checked249` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert249 : Certificate 304 249 1790 := (.reject ⟨571, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked249 : Certificate.checkMask projection candidates clauses 24444431716250975233979371829140011309915413559274731936228927408610186555043458537329000448 253764462564849053076973995545276329573332308567988506481709646597544400096162643771616 cert249 = true := by
  decide +kernel
/-- The coverage subtree at node 123; `checked123` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert123 : Certificate 304 249 1790 := .split ⟨103, of_decide_eq_true rfl⟩ cert124 cert249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked123 : Certificate.checkMask projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405384729208246563703357440 253764462564849053076973995545276329573332308567988506481709646597544400096162643771616 cert123 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405384729208246563703357440 253764462564849053076973995545276329573332308567988506481709646597544400096162643771616 24444431716250975233979371829140011309915413559274731936228927408610186555043458537329000448 253764462564849053076973995545276329573332308567988506491850851399370235308136269414624 ⟨103, of_decide_eq_true rfl⟩ cert124 cert249 (by decide +kernel) checked124 checked249
/-- The coverage subtree at node 250; `checked250` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert250 : Certificate 304 249 1790 := (.reject ⟨544, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked250 : Certificate.checkMask projection candidates clauses 24444431716250975233979371829140011309915413559274731936228918535055984957437648060406562816 253764462564849053076973995545276329573332308567988506480441995997316170694665940566240 cert250 = true := by
  decide +kernel
/-- The coverage subtree at node 122; `checked122` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert122 : Certificate 304 249 1790 := .split ⟨100, of_decide_eq_true rfl⟩ cert123 cert250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked122 : Certificate.checkMask projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405384729208246563703357440 253764462564849053076973995545276329573332308567988506480441995997316170694665940566240 cert122 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405384729208246563703357440 253764462564849053076973995545276329573332308567988506480441995997316170694665940566240 24444431716250975233979371829140011309915413559274731936228918535055984957437648060406562816 253764462564849053076973995545276329573332308567988506481709646597544400096162643771616 ⟨100, of_decide_eq_true rfl⟩ cert123 cert250 (by decide +kernel) checked123 checked250
/-- The coverage subtree at node 251; `checked251` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert251 : Certificate 304 249 1790 := (.reject ⟨69, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked251 : Certificate.checkMask projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405384729208246563703422976 253764462564849053076973995545276329573332308567988506480441995997316170694665940500704 cert251 = true := by
  decide +kernel
/-- The coverage subtree at node 121; `checked121` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert121 : Certificate 304 249 1790 := .split ⟨16, of_decide_eq_true rfl⟩ cert122 cert251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked121 : Certificate.checkMask projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405384729208246563703357440 253764462564849053076973995545276329573332308567988506480441995997316170694665940500704 cert121 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405384729208246563703357440 253764462564849053076973995545276329573332308567988506480441995997316170694665940500704 24444431716250975233979371829140011309915413559274731936228917267405384729208246563703422976 253764462564849053076973995545276329573332308567988506480441995997316170694665940566240 ⟨16, of_decide_eq_true rfl⟩ cert122 cert251 (by decide +kernel) checked122 checked251
/-- The coverage subtree at node 252; `checked252` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert252 : Certificate 304 249 1790 := (.reject ⟨27, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked252 : Certificate.checkMask projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405384729208246563703357568 253764462564849053076973995545276329573332308567988506480441995997316170694665940500576 cert252 = true := by
  decide +kernel
/-- The coverage subtree at node 120; `checked120` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert120 : Certificate 304 249 1790 := .split ⟨7, of_decide_eq_true rfl⟩ cert121 cert252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked120 : Certificate.checkMask projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405384729208246563703357440 253764462564849053076973995545276329573332308567988506480441995997316170694665940500576 cert120 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716250975233979371829140011309915413559274731936228917267405384729208246563703357440 253764462564849053076973995545276329573332308567988506480441995997316170694665940500576 24444431716250975233979371829140011309915413559274731936228917267405384729208246563703357568 253764462564849053076973995545276329573332308567988506480441995997316170694665940500704 ⟨7, of_decide_eq_true rfl⟩ cert121 cert252 (by decide +kernel) checked121 checked252
/-- The coverage subtree at node 46; `checked46` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert46 : Certificate 304 249 1790 := .split ⟨267, of_decide_eq_true rfl⟩ cert47 cert120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked46 : Certificate.checkMask projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764462564849053076973995545276329573332308567988506480441995997316170694665940500576 cert46 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 253764462564849053076973995545276329573332308567988506480441995997316170694665940500576 24444431716250975233979371829140011309915413559274731936228917267405384729208246563703357440 253764699707047811100542223018653627366167592064917101712317148806448218900755443089504 ⟨267, of_decide_eq_true rfl⟩ cert47 cert120 (by decide +kernel) checked47 checked120
/-- The coverage subtree at node 44; `checked44` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert44 : Certificate 304 249 1790 := .split ⟨303, of_decide_eq_true rfl⟩ cert45 cert46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked44 : Certificate.checkMask projection candidates clauses 8148143905337944345073782753637512644205873574663745002544561797417525199053346824733589504 253764462564849053076973995545276329573332308567988506480441995997316170694665940500576 cert44 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8148143905337944345073782753637512644205873574663745002544561797417525199053346824733589504 253764462564849053076973995545276329573332308567988506480441995997316170694665940500576 24444431716013833035221348260912537932617620723991235007633685392252575597160040474200768512 16296541575138453539200642481270570564741320481636057993595604036831047714277388315407679584 ⟨303, of_decide_eq_true rfl⟩ cert45 cert46 (by decide +kernel) checked45 checked46
/-- The coverage subtree at node 42; `checked42` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert42 : Certificate 304 249 1790 := .split ⟨302, of_decide_eq_true rfl⟩ cert43 cert44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked42 : Certificate.checkMask projection candidates clauses 0 253764462564849053076973995545276329573332308567988506480441995997316170694665940500576 cert42 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 253764462564849053076973995545276329573332308567988506480441995997316170694665940500576 8148143905337944345073782753637512644205873574663745002544561797417525199053346824733589504 8148397669800509194126859727633057920535446906972312991051042239413522515224041490674090080 ⟨302, of_decide_eq_true rfl⟩ cert43 cert44 (by decide +kernel) checked43 checked44
/-- The coverage subtree at node 253; `checked253` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert253 : Certificate 304 249 1790 := (.reject ⟨1135, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked253 : Certificate.checkMask projection candidates clauses 862718293348820473429344482784628181556388621521298319395315527974912 253764462564849052214255702196455856143987825783360324924053374476017851299350412525664 cert253 = true := by
  decide +kernel
/-- The coverage subtree at node 41; `checked41` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert41 : Certificate 304 249 1790 := .split ⟨229, of_decide_eq_true rfl⟩ cert42 cert253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked41 : Certificate.checkMask projection candidates clauses 0 253764462564849052214255702196455856143987825783360324924053374476017851299350412525664 cert41 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 253764462564849052214255702196455856143987825783360324924053374476017851299350412525664 862718293348820473429344482784628181556388621521298319395315527974912 253764462564849053076973995545276329573332308567988506480441995997316170694665940500576 ⟨229, of_decide_eq_true rfl⟩ cert42 cert253 (by decide +kernel) checked42 checked253
/-- The coverage subtree at node 254; `checked254` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert254 : Certificate 304 249 1790 := (.reject ⟨1249, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked254 : Certificate.checkMask projection candidates clauses 3705346855594118253554271520278013051304639509300498049262642688253220148477952 253764458859502196620137448642184335865974774478720815623555325213375163046130264047712 cert254 = true := by
  decide +kernel
/-- The coverage subtree at node 40; `checked40` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert40 : Certificate 304 249 1790 := .split ⟨261, of_decide_eq_true rfl⟩ cert41 cert254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked40 : Certificate.checkMask projection candidates clauses 0 253764458859502196620137448642184335865974774478720815623555325213375163046130264047712 cert40 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 253764458859502196620137448642184335865974774478720815623555325213375163046130264047712 3705346855594118253554271520278013051304639509300498049262642688253220148477952 253764462564849052214255702196455856143987825783360324924053374476017851299350412525664 ⟨261, of_decide_eq_true rfl⟩ cert41 cert254 (by decide +kernel) checked41 checked254
/-- The coverage subtree at node 255; `checked255` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert255 : Certificate 304 249 1790 := (.reject ⟨612, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked255 : Certificate.checkMask projection candidates clauses 1298074214633706907132624082305024 253764458859502196620137448642184335865974774478720814325481110579668255913506181742688 cert255 = true := by
  decide +kernel
/-- The coverage subtree at node 39; `checked39` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert39 : Certificate 304 249 1790 := .split ⟨110, of_decide_eq_true rfl⟩ cert40 cert255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked39 : Certificate.checkMask projection candidates clauses 0 253764458859502196620137448642184335865974774478720814325481110579668255913506181742688 cert39 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 253764458859502196620137448642184335865974774478720814325481110579668255913506181742688 1298074214633706907132624082305024 253764458859502196620137448642184335865974774478720815623555325213375163046130264047712 ⟨110, of_decide_eq_true rfl⟩ cert40 cert255 (by decide +kernel) checked40 checked255
/-- The coverage subtree at node 256; `checked256` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert256 : Certificate 304 249 1790 := (.reject ⟨1396, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked256 : Certificate.checkMask projection candidates clauses 248661618204893321077691124073410420050228075398673858720231988446579748506266687766528 5102840654608875542446324568773915815746699080046955605249122133088507407239493976160 cert256 = true := by
  decide +kernel
/-- The coverage subtree at node 38; `checked38` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert38 : Certificate 304 249 1790 := .split ⟨287, of_decide_eq_true rfl⟩ cert39 cert256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked38 : Certificate.checkMask projection candidates clauses 0 5102840654608875542446324568773915815746699080046955605249122133088507407239493976160 cert38 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 5102840654608875542446324568773915815746699080046955605249122133088507407239493976160 248661618204893321077691124073410420050228075398673858720231988446579748506266687766528 253764458859502196620137448642184335865974774478720814325481110579668255913506181742688 ⟨287, of_decide_eq_true rfl⟩ cert39 cert256 (by decide +kernel) checked39 checked256
/-- The coverage subtree at node 257; `checked257` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert257 : Certificate 304 249 1790 := (.reject ⟨1382, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked257 : Certificate.checkMask projection candidates clauses 3885337784451458141838923813647037813284813678104279042503624819477808570410416996352 1217502870157417400607400755126878002461885401942676562745497313610698836829076979808 cert257 = true := by
  decide +kernel
/-- The coverage subtree at node 37; `checked37` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert37 : Certificate 304 249 1790 := .split ⟨281, of_decide_eq_true rfl⟩ cert38 cert257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked37 : Certificate.checkMask projection candidates clauses 0 1217502870157417400607400755126878002461885401942676562745497313610698836829076979808 cert37 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1217502870157417400607400755126878002461885401942676562745497313610698836829076979808 3885337784451458141838923813647037813284813678104279042503624819477808570410416996352 5102840654608875542446324568773915815746699080046955605249122133088507407239493976160 ⟨281, of_decide_eq_true rfl⟩ cert38 cert257 (by decide +kernel) checked38 checked257
/-- The coverage subtree at node 258; `checked258` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert258 : Certificate 304 249 1790 := (.reject ⟨125, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked258 : Certificate.checkMask projection candidates clauses 17179869184 1217502870157417400607400755126878002461885401942676562745497313610698836811897110624 cert258 = true := by
  decide +kernel
/-- The coverage subtree at node 36; `checked36` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert36 : Certificate 304 249 1790 := .split ⟨34, of_decide_eq_true rfl⟩ cert37 cert258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked36 : Certificate.checkMask projection candidates clauses 0 1217502870157417400607400755126878002461885401942676562745497313610698836811897110624 cert36 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1217502870157417400607400755126878002461885401942676562745497313610698836811897110624 17179869184 1217502870157417400607400755126878002461885401942676562745497313610698836829076979808 ⟨34, of_decide_eq_true rfl⟩ cert37 cert258 (by decide +kernel) checked37 checked258
/-- The coverage subtree at node 259; `checked259` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert259 : Certificate 304 249 1790 := (.reject ⟨1366, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked259 : Certificate.checkMask projection candidates clauses 971334446112864535459730953411759453321203419526069760625906204869452142602604249088 246168424044552865147669801715118549140681982416606802119591108741246694209292861536 cert259 = true := by
  decide +kernel
/-- The coverage subtree at node 35; `checked35` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert35 : Certificate 304 249 1790 := .split ⟨279, of_decide_eq_true rfl⟩ cert36 cert259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked35 : Certificate.checkMask projection candidates clauses 0 246168424044552865147669801715118549140681982416606802119591108741246694209292861536 cert35 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 246168424044552865147669801715118549140681982416606802119591108741246694209292861536 971334446112864535459730953411759453321203419526069760625906204869452142602604249088 1217502870157417400607400755126878002461885401942676562745497313610698836811897110624 ⟨279, of_decide_eq_true rfl⟩ cert36 cert259 (by decide +kernel) checked36 checked259
/-- The coverage subtree at node 260; `checked260` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert260 : Certificate 304 249 1790 := (.reject ⟨1362, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked260 : Certificate.checkMask projection candidates clauses 242833611528216133864932738352939863330300854881517440156476551217363035650651062272 3334812516336731282737063362178685810381127535089361963114557523883658558641799264 cert260 = true := by
  decide +kernel
/-- The coverage subtree at node 34; `checked34` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert34 : Certificate 304 249 1790 := .split ⟨277, of_decide_eq_true rfl⟩ cert35 cert260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked34 : Certificate.checkMask projection candidates clauses 0 3334812516336731282737063362178685810381127535089361963114557523883658558641799264 cert34 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 3334812516336731282737063362178685810381127535089361963114557523883658558641799264 242833611528216133864932738352939863330300854881517440156476551217363035650651062272 246168424044552865147669801715118549140681982416606802119591108741246694209292861536 ⟨277, of_decide_eq_true rfl⟩ cert35 cert260 (by decide +kernel) checked35 checked260
/-- The coverage subtree at node 261; `checked261` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert261 : Certificate 304 249 1790 := (.reject ⟨1340, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked261 : Certificate.checkMask projection candidates clauses 948568795032094272909893509191171341133987714380927500611236528192824358010355712 2386243721304637009827169852987514469247139820708434462503320995690834200631443552 cert261 = true := by
  decide +kernel
/-- The coverage subtree at node 33; `checked33` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert33 : Certificate 304 249 1790 := .split ⟨269, of_decide_eq_true rfl⟩ cert34 cert261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked33 : Certificate.checkMask projection candidates clauses 0 2386243721304637009827169852987514469247139820708434462503320995690834200631443552 cert33 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 2386243721304637009827169852987514469247139820708434462503320995690834200631443552 948568795032094272909893509191171341133987714380927500611236528192824358010355712 3334812516336731282737063362178685810381127535089361963114557523883658558641799264 ⟨269, of_decide_eq_true rfl⟩ cert34 cert261 (by decide +kernel) checked34 checked261
/-- The coverage subtree at node 262; `checked262` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert262 : Certificate 304 249 1790 := (.reject ⟨1337, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked262 : Certificate.checkMask projection candidates clauses 1897137590064188545819787018382342682267975428761855001222473056385648716020711424 489106131240448464007382834605171786979164391946579461280847939305185484610732128 cert262 = true := by
  decide +kernel
/-- The coverage subtree at node 32; `checked32` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert32 : Certificate 304 249 1790 := .split ⟨270, of_decide_eq_true rfl⟩ cert33 cert262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked32 : Certificate.checkMask projection candidates clauses 0 489106131240448464007382834605171786979164391946579461280847939305185484610732128 cert32 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 489106131240448464007382834605171786979164391946579461280847939305185484610732128 1897137590064188545819787018382342682267975428761855001222473056385648716020711424 2386243721304637009827169852987514469247139820708434462503320995690834200631443552 ⟨270, of_decide_eq_true rfl⟩ cert33 cert262 (by decide +kernel) checked33 checked262
/-- The coverage subtree at node 263; `checked263` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert263 : Certificate 304 249 1790 := (.reject ⟨522, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked263 : Certificate.checkMask projection candidates clauses 4951760157141521099596496896 489106131240448464007382834605171786979164391946579456329087782163664385014235232 cert263 = true := by
  decide +kernel
/-- The coverage subtree at node 31; `checked31` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert31 : Certificate 304 249 1790 := .split ⟨92, of_decide_eq_true rfl⟩ cert32 cert263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked31 : Certificate.checkMask projection candidates clauses 0 489106131240448464007382834605171786979164391946579456329087782163664385014235232 cert31 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 489106131240448464007382834605171786979164391946579456329087782163664385014235232 4951760157141521099596496896 489106131240448464007382834605171786979164391946579461280847939305185484610732128 ⟨92, of_decide_eq_true rfl⟩ cert32 cert263 (by decide +kernel) checked32 checked263
/-- The coverage subtree at node 264; `checked264` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert264 : Certificate 304 249 1790 := (.reject ⟨1267, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked264 : Certificate.checkMask projection candidates clauses 14821387422376473014217086081112052205218558037201992197050570753012880593911808 474284743818071990993165748524059734773945833909377464132037211410651504420323424 cert264 = true := by
  decide +kernel
/-- The coverage subtree at node 30; `checked30` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert30 : Certificate 304 249 1790 := .split ⟨263, of_decide_eq_true rfl⟩ cert31 cert264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked30 : Certificate.checkMask projection candidates clauses 0 474284743818071990993165748524059734773945833909377464132037211410651504420323424 cert30 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284743818071990993165748524059734773945833909377464132037211410651504420323424 14821387422376473014217086081112052205218558037201992197050570753012880593911808 489106131240448464007382834605171786979164391946579456329087782163664385014235232 ⟨263, of_decide_eq_true rfl⟩ cert31 cert264 (by decide +kernel) checked31 checked264
/-- The coverage subtree at node 265; `checked265` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert265 : Certificate 304 249 1790 := (.reject ⟨1222, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked265 : Certificate.checkMask projection candidates clauses 226156424291633194186662080095093570025917938800079226639565593765455331328 474284517661647699359971561861979639680375807991438664052810571845057738964992096 cert265 = true := by
  decide +kernel
/-- The coverage subtree at node 29; `checked29` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert29 : Certificate 304 249 1790 := .split ⟨247, of_decide_eq_true rfl⟩ cert30 cert265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked29 : Certificate.checkMask projection candidates clauses 0 474284517661647699359971561861979639680375807991438664052810571845057738964992096 cert29 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284517661647699359971561861979639680375807991438664052810571845057738964992096 226156424291633194186662080095093570025917938800079226639565593765455331328 474284743818071990993165748524059734773945833909377464132037211410651504420323424 ⟨247, of_decide_eq_true rfl⟩ cert30 cert265 (by decide +kernel) checked30 checked265
/-- The coverage subtree at node 266; `checked266` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert266 : Certificate 304 249 1790 := (.reject ⟨1218, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked266 : Certificate.checkMask projection candidates clauses 113078212145816597093331040047546785012958969400039613319782796882727665664 474284404583435553543374468530939592133590795032469264013197252062260856237326432 cert266 = true := by
  decide +kernel
/-- The coverage subtree at node 28; `checked28` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert28 : Certificate 304 249 1790 := .split ⟨246, of_decide_eq_true rfl⟩ cert29 cert266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked28 : Certificate.checkMask projection candidates clauses 0 474284404583435553543374468530939592133590795032469264013197252062260856237326432 cert28 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284404583435553543374468530939592133590795032469264013197252062260856237326432 113078212145816597093331040047546785012958969400039613319782796882727665664 474284517661647699359971561861979639680375807991438664052810571845057738964992096 ⟨246, of_decide_eq_true rfl⟩ cert29 cert266 (by decide +kernel) checked29 checked266
/-- The coverage subtree at node 267; `checked267` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert267 : Certificate 304 249 1790 := (.reject ⟨1189, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked267 : Certificate.checkMask projection candidates clauses 7067388259113537318333190002971674063309935587502475832486424805170479104 474284397516047294429837150197749589161916731722533676510721419575836051066847328 cert267 = true := by
  decide +kernel
/-- The coverage subtree at node 27; `checked27` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert27 : Certificate 304 249 1790 := .split ⟨242, of_decide_eq_true rfl⟩ cert28 cert267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked27 : Certificate.checkMask projection candidates clauses 0 474284397516047294429837150197749589161916731722533676510721419575836051066847328 cert27 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047294429837150197749589161916731722533676510721419575836051066847328 7067388259113537318333190002971674063309935587502475832486424805170479104 474284404583435553543374468530939592133590795032469264013197252062260856237326432 ⟨242, of_decide_eq_true rfl⟩ cert28 cert267 (by decide +kernel) checked28 checked267
/-- The coverage subtree at node 268; `checked268` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert268 : Certificate 304 249 1790 := (.reject ⟨884, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked268 : Certificate.checkMask projection candidates clauses 6129982163463555433433388108601236734474956488734408704 474284397516047294429837144067767425698361298289145567909484685100879562332438624 cert268 = true := by
  decide +kernel
/-- The coverage subtree at node 26; `checked26` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert26 : Certificate 304 249 1790 := .split ⟨182, of_decide_eq_true rfl⟩ cert27 cert268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked26 : Certificate.checkMask projection candidates clauses 0 474284397516047294429837144067767425698361298289145567909484685100879562332438624 cert26 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047294429837144067767425698361298289145567909484685100879562332438624 6129982163463555433433388108601236734474956488734408704 474284397516047294429837150197749589161916731722533676510721419575836051066847328 ⟨182, of_decide_eq_true rfl⟩ cert27 cert268 (by decide +kernel) checked27 checked268
/-- The coverage subtree at node 269; `checked269` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert269 : Certificate 304 249 1790 := (.reject ⟨297, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked269 : Certificate.checkMask projection candidates clauses 72057594037927936 474284397516047294429837144067767425698361298289145567909484685028821968294510688 cert269 = true := by
  decide +kernel
/-- The coverage subtree at node 25; `checked25` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert25 : Certificate 304 249 1790 := .split ⟨56, of_decide_eq_true rfl⟩ cert26 cert269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked25 : Certificate.checkMask projection candidates clauses 0 474284397516047294429837144067767425698361298289145567909484685028821968294510688 cert25 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047294429837144067767425698361298289145567909484685028821968294510688 72057594037927936 474284397516047294429837144067767425698361298289145567909484685100879562332438624 ⟨56, of_decide_eq_true rfl⟩ cert26 cert269 (by decide +kernel) checked26 checked269
/-- The coverage subtree at node 270; `checked270` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert270 : Certificate 304 249 1790 := (.reject ⟨18, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked270 : Certificate.checkMask projection candidates clauses 64 474284397516047294429837144067767425698361298289145567909484685028821968294510624 cert270 = true := by
  decide +kernel
/-- The coverage subtree at node 24; `checked24` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert24 : Certificate 304 249 1790 := .split ⟨6, of_decide_eq_true rfl⟩ cert25 cert270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked24 : Certificate.checkMask projection candidates clauses 0 474284397516047294429837144067767425698361298289145567909484685028821968294510624 cert24 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047294429837144067767425698361298289145567909484685028821968294510624 64 474284397516047294429837144067767425698361298289145567909484685028821968294510688 ⟨6, of_decide_eq_true rfl⟩ cert25 cert270 (by decide +kernel) checked25 checked270
/-- The coverage subtree at node 271; `checked271` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert271 : Certificate 304 249 1790 := (.reject ⟨15, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked271 : Certificate.checkMask projection candidates clauses 32 474284397516047294429837144067767425698361298289145567909484685028821968294510592 cert271 = true := by
  decide +kernel
/-- The coverage subtree at node 23; `checked23` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert23 : Certificate 304 249 1790 := .split ⟨5, of_decide_eq_true rfl⟩ cert24 cert271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked23 : Certificate.checkMask projection candidates clauses 0 474284397516047294429837144067767425698361298289145567909484685028821968294510592 cert23 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047294429837144067767425698361298289145567909484685028821968294510592 32 474284397516047294429837144067767425698361298289145567909484685028821968294510624 ⟨5, of_decide_eq_true rfl⟩ cert24 cert271 (by decide +kernel) checked24 checked271
/-- The coverage subtree at node 272; `checked272` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert272 : Certificate 304 249 1790 := (.reject ⟨1048, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked272 : Certificate.checkMask projection candidates clauses 105312291668557186697918027683670432318895095400549111254310977536 474284397516047189117545475510580727780333614618713249014389284479710713983533056 cert272 = true := by
  decide +kernel
/-- The coverage subtree at node 22; `checked22` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert22 : Certificate 304 249 1790 := .split ⟨216, of_decide_eq_true rfl⟩ cert23 cert272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked22 : Certificate.checkMask projection candidates clauses 0 474284397516047189117545475510580727780333614618713249014389284479710713983533056 cert22 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047189117545475510580727780333614618713249014389284479710713983533056 105312291668557186697918027683670432318895095400549111254310977536 474284397516047294429837144067767425698361298289145567909484685028821968294510592 ⟨216, of_decide_eq_true rfl⟩ cert23 cert272 (by decide +kernel) checked23 checked272
/-- The coverage subtree at node 273; `checked273` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert273 : Certificate 304 249 1790 := (.reject ⟨670, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked273 : Certificate.checkMask projection candidates clauses 1361129467683753853853498429727072845824 474284397516047189117545475510580727780332253489245565260535430981280986910687232 cert273 = true := by
  decide +kernel
/-- The coverage subtree at node 21; `checked21` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert21 : Certificate 304 249 1790 := .split ⟨130, of_decide_eq_true rfl⟩ cert22 cert273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked21 : Certificate.checkMask projection candidates clauses 0 474284397516047189117545475510580727780332253489245565260535430981280986910687232 cert21 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047189117545475510580727780332253489245565260535430981280986910687232 1361129467683753853853498429727072845824 474284397516047189117545475510580727780333614618713249014389284479710713983533056 ⟨130, of_decide_eq_true rfl⟩ cert22 cert273 (by decide +kernel) checked22 checked273
/-- The coverage subtree at node 274; `checked274` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert274 : Certificate 304 249 1790 := (.reject ⟨1042, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked274 : Certificate.checkMask projection candidates clauses 52656145834278593348959013841835216159447547700274555627155488768 474284397516047136461399641231987378821318411654029405812987730706725359755198464 cert274 = true := by
  decide +kernel
/-- The coverage subtree at node 20; `checked20` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert20 : Certificate 304 249 1790 := .split ⟨215, of_decide_eq_true rfl⟩ cert21 cert274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked20 : Certificate.checkMask projection candidates clauses 0 474284397516047136461399641231987378821318411654029405812987730706725359755198464 cert20 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047136461399641231987378821318411654029405812987730706725359755198464 52656145834278593348959013841835216159447547700274555627155488768 474284397516047189117545475510580727780332253489245565260535430981280986910687232 ⟨215, of_decide_eq_true rfl⟩ cert21 cert274 (by decide +kernel) checked21 checked274
/-- The coverage subtree at node 275; `checked275` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert275 : Certificate 304 249 1790 := (.reject ⟨1011, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked275 : Certificate.checkMask projection candidates clauses 6427752177035961102167848369364650410088811975131171341205504 474284397516047136454971889054951417719150563284664755402898918731594188413992960 cert275 = true := by
  decide +kernel
/-- The coverage subtree at node 19; `checked19` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert19 : Certificate 304 249 1790 := .split ⟨202, of_decide_eq_true rfl⟩ cert20 cert275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked19 : Certificate.checkMask projection candidates clauses 0 474284397516047136454971889054951417719150563284664755402898918731594188413992960 cert19 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047136454971889054951417719150563284664755402898918731594188413992960 6427752177035961102167848369364650410088811975131171341205504 474284397516047136461399641231987378821318411654029405812987730706725359755198464 ⟨202, of_decide_eq_true rfl⟩ cert20 cert275 (by decide +kernel) checked20 checked275
/-- The coverage subtree at node 276; `checked276` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert276 : Certificate 304 249 1790 := (.reject ⟨960, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked276 : Certificate.checkMask projection candidates clauses 25108406941546723055343157692830665664409421777856138051584 474284397516047136454946780648009870996095220126971924737234509309816332275941376 cert276 = true := by
  decide +kernel
/-- The coverage subtree at node 18; `checked18` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert18 : Certificate 304 249 1790 := .split ⟨194, of_decide_eq_true rfl⟩ cert19 cert276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked18 : Certificate.checkMask projection candidates clauses 0 474284397516047136454946780648009870996095220126971924737234509309816332275941376 cert18 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047136454946780648009870996095220126971924737234509309816332275941376 25108406941546723055343157692830665664409421777856138051584 474284397516047136454971889054951417719150563284664755402898918731594188413992960 ⟨194, of_decide_eq_true rfl⟩ cert19 cert276 (by decide +kernel) checked19 checked276
/-- The coverage subtree at node 277; `checked277` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert277 : Certificate 304 249 1790 := (.reject ⟨484, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked277 : Certificate.checkMask projection candidates clauses 38685626227668133590597632 474284397516047136454946780648009870996095220126971924698548883082148198685343744 cert277 = true := by
  decide +kernel
/-- The coverage subtree at node 17; `checked17` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert17 : Certificate 304 249 1790 := .split ⟨85, of_decide_eq_true rfl⟩ cert18 cert277
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked17 : Certificate.checkMask projection candidates clauses 0 474284397516047136454946780648009870996095220126971924698548883082148198685343744 cert17 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047136454946780648009870996095220126971924698548883082148198685343744 38685626227668133590597632 474284397516047136454946780648009870996095220126971924737234509309816332275941376 ⟨85, of_decide_eq_true rfl⟩ cert18 cert277 (by decide +kernel) checked18 checked277
/-- The coverage subtree at node 278; `checked278` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert278 : Certificate 304 249 1790 := (.reject ⟨924, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked278 : Certificate.checkMask projection candidates clauses 24519928653854221733733552434404946937899825954937634816 474284397516047136454946756128081217141873486393419490293601945182322243747708928 cert278 = true := by
  decide +kernel
/-- The coverage subtree at node 16; `checked16` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert16 : Certificate 304 249 1790 := .split ⟨184, of_decide_eq_true rfl⟩ cert17 cert278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked16 : Certificate.checkMask projection candidates clauses 0 474284397516047136454946756128081217141873486393419490293601945182322243747708928 cert16 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047136454946756128081217141873486393419490293601945182322243747708928 24519928653854221733733552434404946937899825954937634816 474284397516047136454946780648009870996095220126971924698548883082148198685343744 ⟨184, of_decide_eq_true rfl⟩ cert17 cert278 (by decide +kernel) checked17 checked278
/-- The coverage subtree at node 279; `checked279` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert279 : Certificate 304 249 1790 := (.reject ⟨509, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked279 : Certificate.checkMask projection candidates clauses 618970019642690137449562112 474284397516047136454946756128081217141873486393419489674631925539632106298146816 cert279 = true := by
  decide +kernel
/-- The coverage subtree at node 15; `checked15` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert15 : Certificate 304 249 1790 := .split ⟨89, of_decide_eq_true rfl⟩ cert16 cert279
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked15 : Certificate.checkMask projection candidates clauses 0 474284397516047136454946756128081217141873486393419489674631925539632106298146816 cert15 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047136454946756128081217141873486393419489674631925539632106298146816 618970019642690137449562112 474284397516047136454946756128081217141873486393419490293601945182322243747708928 ⟨89, of_decide_eq_true rfl⟩ cert16 cert279 (by decide +kernel) checked16 checked279
/-- The coverage subtree at node 280; `checked280` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert280 : Certificate 304 249 1790 := (.reject ⟨499, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked280 : Certificate.checkMask projection candidates clauses 309485009821345068724781056 474284397516047136454946756128081217141873486393419489365146915718287037573365760 cert280 = true := by
  decide +kernel
/-- The coverage subtree at node 14; `checked14` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert14 : Certificate 304 249 1790 := .split ⟨88, of_decide_eq_true rfl⟩ cert15 cert280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked14 : Certificate.checkMask projection candidates clauses 0 474284397516047136454946756128081217141873486393419489365146915718287037573365760 cert14 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047136454946756128081217141873486393419489365146915718287037573365760 309485009821345068724781056 474284397516047136454946756128081217141873486393419489674631925539632106298146816 ⟨88, of_decide_eq_true rfl⟩ cert15 cert280 (by decide +kernel) checked15 checked280
/-- The coverage subtree at node 281; `checked281` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert281 : Certificate 304 249 1790 := (.reject ⟨209, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked281 : Certificate.checkMask projection candidates clauses 35184372088832 474284397516047136454946756128081217141873486393419489365146915718251853201276928 cert281 = true := by
  decide +kernel
/-- The coverage subtree at node 13; `checked13` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert13 : Certificate 304 249 1790 := .split ⟨45, of_decide_eq_true rfl⟩ cert14 cert281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked13 : Certificate.checkMask projection candidates clauses 0 474284397516047136454946756128081217141873486393419489365146915718251853201276928 cert13 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047136454946756128081217141873486393419489365146915718251853201276928 35184372088832 474284397516047136454946756128081217141873486393419489365146915718287037573365760 ⟨45, of_decide_eq_true rfl⟩ cert14 cert281 (by decide +kernel) checked14 checked281
/-- The coverage subtree at node 282; `checked282` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert282 : Certificate 304 249 1790 := (.reject ⟨878, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked282 : Certificate.checkMask projection candidates clauses 1532495540865888858358347027150309183618739122183602176 474284397516047136454946754595585676275984628035072462214837732099512731017674752 cert282 = true := by
  decide +kernel
/-- The coverage subtree at node 12; `checked12` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert12 : Certificate 304 249 1790 := .split ⟨180, of_decide_eq_true rfl⟩ cert13 cert282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked12 : Certificate.checkMask projection candidates clauses 0 474284397516047136454946754595585676275984628035072462214837732099512731017674752 cert12 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047136454946754595585676275984628035072462214837732099512731017674752 1532495540865888858358347027150309183618739122183602176 474284397516047136454946756128081217141873486393419489365146915718251853201276928 ⟨180, of_decide_eq_true rfl⟩ cert13 cert282 (by decide +kernel) checked13 checked282
/-- The coverage subtree at node 283; `checked283` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert283 : Certificate 304 249 1790 := (.reject ⟨204, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked283 : Certificate.checkMask projection candidates clauses 17592186044416 474284397516047136454946754595585676275984628035072462214837732099495138831630336 cert283 = true := by
  decide +kernel
/-- The coverage subtree at node 11; `checked11` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert11 : Certificate 304 249 1790 := .split ⟨44, of_decide_eq_true rfl⟩ cert12 cert283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked11 : Certificate.checkMask projection candidates clauses 0 474284397516047136454946754595585676275984628035072462214837732099495138831630336 cert11 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047136454946754595585676275984628035072462214837732099495138831630336 17592186044416 474284397516047136454946754595585676275984628035072462214837732099512731017674752 ⟨44, of_decide_eq_true rfl⟩ cert12 cert283 (by decide +kernel) checked12 checked283
/-- The coverage subtree at node 284; `checked284` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert284 : Certificate 304 249 1790 := (.reject ⟨789, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked284 : Certificate.checkMask projection candidates clauses 5708990770823839524233143877797980545530986496 474284397516047136454946754595585670566993857211232937981693854301514593300643840 cert284 = true := by
  decide +kernel
/-- The coverage subtree at node 10; `checked10` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert10 : Certificate 304 249 1790 := .split ⟨152, of_decide_eq_true rfl⟩ cert11 cert284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked10 : Certificate.checkMask projection candidates clauses 0 474284397516047136454946754595585670566993857211232937981693854301514593300643840 cert10 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047136454946754595585670566993857211232937981693854301514593300643840 5708990770823839524233143877797980545530986496 474284397516047136454946754595585676275984628035072462214837732099495138831630336 ⟨152, of_decide_eq_true rfl⟩ cert11 cert284 (by decide +kernel) checked11 checked284
/-- The coverage subtree at node 285; `checked285` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert285 : Certificate 304 249 1790 := (.reject ⟨620, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked285 : Certificate.checkMask projection candidates clauses 20769187434139310514121985316880384 474284397516047136454946754595585670566993857190463750547554543787392607983763456 cert285 = true := by
  decide +kernel
/-- The coverage subtree at node 9; `checked9` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert9 : Certificate 304 249 1790 := .split ⟨114, of_decide_eq_true rfl⟩ cert10 cert285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked9 : Certificate.checkMask projection candidates clauses 0 474284397516047136454946754595585670566993857190463750547554543787392607983763456 cert9 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047136454946754595585670566993857190463750547554543787392607983763456 20769187434139310514121985316880384 474284397516047136454946754595585670566993857211232937981693854301514593300643840 ⟨114, of_decide_eq_true rfl⟩ cert10 cert285 (by decide +kernel) checked10 checked285
/-- The coverage subtree at node 286; `checked286` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert286 : Certificate 304 249 1790 := (.reject ⟨498, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked286 : Certificate.checkMask projection candidates clauses 154742504910672534362390528 474284397516047136454946754595585670566993857190463750392812038876720073621372928 cert286 = true := by
  decide +kernel
/-- The coverage subtree at node 8; `checked8` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert8 : Certificate 304 249 1790 := .split ⟨87, of_decide_eq_true rfl⟩ cert9 cert286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked8 : Certificate.checkMask projection candidates clauses 0 474284397516047136454946754595585670566993857190463750392812038876720073621372928 cert8 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047136454946754595585670566993857190463750392812038876720073621372928 154742504910672534362390528 474284397516047136454946754595585670566993857190463750547554543787392607983763456 ⟨87, of_decide_eq_true rfl⟩ cert9 cert286 (by decide +kernel) checked9 checked286
/-- The coverage subtree at node 287; `checked287` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert287 : Certificate 304 249 1790 := (.reject ⟨491, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked287 : Certificate.checkMask projection candidates clauses 77371252455336267181195264 474284397516047136454946754595585670566993857190463750315440786421383806440177664 cert287 = true := by
  decide +kernel
/-- The coverage subtree at node 7; `checked7` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert7 : Certificate 304 249 1790 := .split ⟨86, of_decide_eq_true rfl⟩ cert8 cert287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked7 : Certificate.checkMask projection candidates clauses 0 474284397516047136454946754595585670566993857190463750315440786421383806440177664 cert7 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047136454946754595585670566993857190463750315440786421383806440177664 77371252455336267181195264 474284397516047136454946754595585670566993857190463750392812038876720073621372928 ⟨86, of_decide_eq_true rfl⟩ cert8 cert287 (by decide +kernel) checked8 checked287
/-- The coverage subtree at node 288; `checked288` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert288 : Certificate 304 249 1790 := (.reject ⟨450, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked288 : Certificate.checkMask projection candidates clauses 9671406556917033397649408 474284397516047136454946754595585670566993857190463750305769379864466773042528256 cert288 = true := by
  decide +kernel
/-- The coverage subtree at node 6; `checked6` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert6 : Certificate 304 249 1790 := .split ⟨83, of_decide_eq_true rfl⟩ cert7 cert288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked6 : Certificate.checkMask projection candidates clauses 0 474284397516047136454946754595585670566993857190463750305769379864466773042528256 cert6 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047136454946754595585670566993857190463750305769379864466773042528256 9671406556917033397649408 474284397516047136454946754595585670566993857190463750315440786421383806440177664 ⟨83, of_decide_eq_true rfl⟩ cert7 cert288 (by decide +kernel) checked7 checked288
/-- The coverage subtree at node 289; `checked289` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert289 : Certificate 304 249 1790 := (.reject ⟨423, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked289 : Certificate.checkMask projection candidates clauses 151115727451828646838272 474284397516047136454946754595585670566993857190463750305618264137014944395689984 cert289 = true := by
  decide +kernel
/-- The coverage subtree at node 5; `checked5` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert5 : Certificate 304 249 1790 := .split ⟨77, of_decide_eq_true rfl⟩ cert6 cert289
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked5 : Certificate.checkMask projection candidates clauses 0 474284397516047136454946754595585670566993857190463750305618264137014944395689984 cert5 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047136454946754595585670566993857190463750305618264137014944395689984 151115727451828646838272 474284397516047136454946754595585670566993857190463750305769379864466773042528256 ⟨77, of_decide_eq_true rfl⟩ cert6 cert289 (by decide +kernel) checked6 checked289
/-- The coverage subtree at node 290; `checked290` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert290 : Certificate 304 249 1790 := (.reject ⟨291, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked290 : Certificate.checkMask projection candidates clauses 36028797018963968 474284397516047136454946754595585670566993857190463750305618264100986147376726016 cert290 = true := by
  decide +kernel
/-- The coverage subtree at node 4; `checked4` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert4 : Certificate 304 249 1790 := .split ⟨55, of_decide_eq_true rfl⟩ cert5 cert290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked4 : Certificate.checkMask projection candidates clauses 0 474284397516047136454946754595585670566993857190463750305618264100986147376726016 cert4 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047136454946754595585670566993857190463750305618264100986147376726016 36028797018963968 474284397516047136454946754595585670566993857190463750305618264137014944395689984 ⟨55, of_decide_eq_true rfl⟩ cert5 cert290 (by decide +kernel) checked5 checked290
/-- The coverage subtree at node 291; `checked291` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert291 : Certificate 304 249 1790 := (.reject ⟨278, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked291 : Certificate.checkMask projection candidates clauses 4503599627370496 474284397516047136454946754595585670566993857190463750305618264096482547749355520 cert291 = true := by
  decide +kernel
/-- The coverage subtree at node 3; `checked3` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert3 : Certificate 304 249 1790 := .split ⟨52, of_decide_eq_true rfl⟩ cert4 cert291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked3 : Certificate.checkMask projection candidates clauses 0 474284397516047136454946754595585670566993857190463750305618264096482547749355520 cert3 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047136454946754595585670566993857190463750305618264096482547749355520 4503599627370496 474284397516047136454946754595585670566993857190463750305618264100986147376726016 ⟨52, of_decide_eq_true rfl⟩ cert4 cert291 (by decide +kernel) checked4 checked291
/-- The coverage subtree at node 292; `checked292` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert292 : Certificate 304 249 1790 := (.reject ⟨214, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked292 : Certificate.checkMask projection candidates clauses 70368744177664 474284397516047136454946754595585670566993857190463750305618264096412179005177856 cert292 = true := by
  decide +kernel
/-- The coverage subtree at node 2; `checked2` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert2 : Certificate 304 249 1790 := .split ⟨46, of_decide_eq_true rfl⟩ cert3 cert292
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked2 : Certificate.checkMask projection candidates clauses 0 474284397516047136454946754595585670566993857190463750305618264096412179005177856 cert2 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 474284397516047136454946754595585670566993857190463750305618264096412179005177856 70368744177664 474284397516047136454946754595585670566993857190463750305618264096482547749355520 ⟨46, of_decide_eq_true rfl⟩ cert3 cert292 (by decide +kernel) checked3 checked292
/-- The coverage subtree at node 294; `checked294` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert294 : Certificate 304 249 1790 := (.reject ⟨1322, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked294 : Certificate.checkMask projection candidates clauses 474284397516047136454946754595585670566993857190463750305618264096412179005177856 137438953472 cert294 = true := by
  decide +kernel
/-- The coverage subtree at node 296; `checked296` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert296 : Certificate 304 249 1790 := (.reject ⟨132, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked296 : Certificate.checkMask projection candidates clauses 474284397516047136454946754595585670566993857190463750305618264096412316444131328 237142198758023568227473377297792835283496928595231875152809132048206089502588928 cert296 = true := by
  decide +kernel
/-- The coverage subtree at node 298; `checked298` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert298 : Certificate 304 249 1790 := (.reject ⟨1307, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked298 : Certificate.checkMask projection candidates clauses 711426596274070704682420131893378505850490785785695625458427396144618405946720256 302231454903657293676544 cert298 = true := by
  decide +kernel
/-- The coverage subtree at node 300; `checked300` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert300 : Certificate 304 249 1790 := (.reject ⟨432, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked300 : Certificate.checkMask projection candidates clauses 711426596274070704682420131893378505850490785785695625458729627599522063240396800 118571099379011784113736688648896417641748464297615937576404566024103044751294464 cert300 = true := by
  decide +kernel
/-- The coverage subtree at node 302; `checked302` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert302 : Certificate 304 249 1790 := (.reject ⟨1308, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked302 : Certificate.checkMask projection candidates clauses 829997695653082488796156820542274923492239250083311563035134193623625107991691264 1645504557321206042154969182557350504982735865633579863348609024 cert302 = true := by
  decide +kernel
/-- The coverage subtree at node 304; `checked304` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert304 : Certificate 304 249 1790 := (.reject ⟨1309, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked304 : Certificate.checkMask projection candidates clauses 829997695653082490441661377863480965647208432640662068017870059257204971340300288 59285549689505892056868344324448208820874232148807968788202283012051522375647232 cert304 = true := by
  decide +kernel
/-- The coverage subtree at node 306; `checked306` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert306 : Certificate 304 249 1790 := (.reject ⟨1323, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked306 : Certificate.checkMask projection candidates clauses 889283245342588382498529722187929174468082664789470036806072342269256493715947520 2787593149816327892691964784081045188247552 cert306 = true := by
  decide +kernel
/-- The coverage subtree at node 308; `checked308` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert308 : Certificate 304 249 1790 := (.reject ⟨746, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked308 : Certificate.checkMask projection candidates clauses 889283245342588382498529722187929174470870257939286364698764307053337538904195072 11150372599265311570767859136324180752990208 cert308 = true := by
  decide +kernel
/-- The coverage subtree at node 310; `checked310` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert310 : Certificate 304 249 1790 := (.reject ⟨747, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked310 : Certificate.checkMask projection candidates clauses 889283245342588382498529722187929174482020630538551676269532166189661719657185280 89202980794122492566142873090593446023921664 cert310 = true := by
  decide +kernel
/-- The coverage subtree at node 312; `checked312` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert312 : Certificate 304 249 1790 := (.reject ⟨752, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked312 : Certificate.checkMask projection candidates clauses 889283245342588382498529722187929174571223611332674168835675039280255165681106944 62165404551223330269422781018352605012557018849668464680057997111644937126566671941632 cert312 = true := by
  decide +kernel
/-- The coverage subtree at node 314; `checked314` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert314 : Certificate 304 249 1790 := (.reject ⟨757, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked314 : Certificate.checkMask projection candidates clauses 62166293834468672857805279548074792941731590073279797354226832786684217381732353048576 274877906944 cert314 = true := by
  decide +kernel
/-- The coverage subtree at node 316; `checked316` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert316 : Certificate 304 249 1790 := (.reject ⟨759, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked316 : Certificate.checkMask projection candidates clauses 62166293834468672857805279548074792941731590073279797354226832786684217382007230955520 1018517988167243043134222844204689080525734196832968125318070224677190649881668353091698688 cert316 = true := by
  decide +kernel
/-- The coverage subtree at node 318; `checked318` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert318 : Certificate 304 249 1790 := (.reject ⟨761, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked318 : Certificate.checkMask projection candidates clauses 1018580154461077511807080649484237155318675928423041405115424451509977334099050360322654208 994646472819573284310764496293641680200912301594695434880927953786318994025066751066112 cert318 = true := by
  decide +kernel
/-- The coverage subtree at node 320; `checked320` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert320 : Certificate 304 249 1790 := (.reject ⟨1324, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked320 : Certificate.checkMask projection candidates clauses 1019574800933897085091391413980530796998876840724636100550305379463763653093075427073720320 178405961588244985132285746181186892047843328 cert320 = true := by
  decide +kernel
/-- The coverage subtree at node 322; `checked322` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert322 : Certificate 304 249 1790 := (.reject ⟨1326, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked322 : Certificate.checkMask projection candidates clauses 1019574800933897085091391413980530796998876840903042062138550364596049399274262319121563648 11692013098647223345629478661730264157247460343808 cert322 = true := by
  decide +kernel
/-- The coverage subtree at node 324; `checked324` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert324 : Certificate 304 249 1790 := (.reject ⟨834, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked324 : Certificate.checkMask projection candidates clauses 1019574800933897085091391413980530796998888532916140709361895994074711129538419566581907456 822752278660603021077484591278675252491367932816789931674304512 cert324 = true := by
  decide +kernel
/-- The coverage subtree at node 326; `checked326` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert326 : Certificate 304 249 1790 := (.reject ⟨1027, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked326 : Certificate.checkMask projection candidates clauses 1019574800933897085091391414803283075659491553993625300640571246566079062355209498256211968 28269553036454149273332760011886696253239742350009903329945699220681916416 cert326 = true := by
  decide +kernel
/-- The coverage subtree at node 328; `checked328` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert328 : Certificate 304 249 1790 := (.reject ⟨1327, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked328 : Certificate.checkMask projection candidates clauses 1019574800933897113360944451257432348992251565880321553880313596575982392300908718938128384 3291009114642412084309938365114701009965471731267159726697218048 cert328 = true := by
  decide +kernel
/-- The coverage subtree at node 330; `checked330` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert330 : Certificate 304 249 1790 := (.reject ⟨1328, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked330 : Certificate.checkMask projection candidates clauses 1019574800933897113360944454548441463634663650190259918995014606541454123568068445635346432 26959946667150639794667015087019630673637144422540572481103610249216 cert330 = true := by
  decide +kernel
/-- The coverage subtree at node 344; `checked344` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert344 : Certificate 304 249 1790 := (.reject ⟨734, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked344 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 43564118345263920334360843774684811296768 cert344 = true := by
  decide +kernel
/-- The coverage subtree at node 346; `checked346` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert346 : Certificate 304 249 1790 := (.reject ⟨74, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked346 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245857792 43564118345263920334360843774684811558912 cert346 = true := by
  decide +kernel
/-- The coverage subtree at node 358; `checked358` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert358 : Certificate 304 249 1790 := (.reject ⟨1701, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked358 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549246382080 8148145848021658353998972656471726392724496762616726537441619327644207986660797993543860224 cert358 = true := by
  decide +kernel
/-- The coverage subtree at node 360; `checked360` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert360 : Certificate 304 249 1790 := (.reject ⟨1314, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked360 : Certificate.checkMask projection candidates clauses 9167718706271841458434754168132621258480331891869091941170250041103401863193896373979971584 1942683714008925189902834213748518623187952981534980134279963240029663939110077792256 cert360 = true := by
  decide +kernel
/-- The coverage subtree at node 362; `checked362` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert362 : Certificate 304 249 1790 := (.reject ⟨1749, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked362 : Certificate.checkMask projection candidates clauses 9167718706271841458434754168132621258480331891869091941253326790839959105250384315247493120 16296289753359602699072755410109239036930370337280471539986181125061733185714144818277449728 cert362 = true := by
  decide +kernel
/-- The coverage subtree at node 364; `checked364` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert364 : Certificate 304 249 1790 := (.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨161, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨164, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨160, of_decide_eq_true rfl⟩
(.split ⟨165, of_decide_eq_true rfl⟩
(.split ⟨162, of_decide_eq_true rfl⟩
(.split ⟨166, of_decide_eq_true rfl⟩
(.split ⟨167, of_decide_eq_true rfl⟩
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨182, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨223, of_decide_eq_true rfl⟩
(.split ⟨227, of_decide_eq_true rfl⟩
(.split ⟨238, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨221, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.split ⟨269, of_decide_eq_true rfl⟩
(.split ⟨281, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨187, of_decide_eq_true rfl⟩
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨150, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨195, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨264, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.accept ⟨208, of_decide_eq_true rfl⟩)
(.accept ⟨210, of_decide_eq_true rfl⟩))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨332, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.accept ⟨209, of_decide_eq_true rfl⟩)
(.accept ⟨211, of_decide_eq_true rfl⟩))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨960, of_decide_eq_true rfl⟩))
(.reject ⟨784, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩)))
(.reject ⟨1287, of_decide_eq_true rfl⟩))
(.reject ⟨1401, of_decide_eq_true rfl⟩))
(.reject ⟨1015, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨604, of_decide_eq_true rfl⟩))
(.reject ⟨422, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1146, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨1147, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨750, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨754, of_decide_eq_true rfl⟩)
(.split ⟨207, of_decide_eq_true rfl⟩
(.reject ⟨1148, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1149, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.accept ⟨212, of_decide_eq_true rfl⟩)
(.accept ⟨213, of_decide_eq_true rfl⟩))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨1150, of_decide_eq_true rfl⟩))))))))
(.reject ⟨960, of_decide_eq_true rfl⟩))
(.reject ⟨784, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩))))
(.reject ⟨973, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨156, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨937, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨276, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨237, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨284, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1350, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1351, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1352, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨538, of_decide_eq_true rfl⟩)
(.split ⟨226, of_decide_eq_true rfl⟩
(.reject ⟨1353, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1355, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨1356, of_decide_eq_true rfl⟩)
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1357, of_decide_eq_true rfl⟩)
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨264, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨222, of_decide_eq_true rfl⟩)
(.accept ⟨223, of_decide_eq_true rfl⟩))
(.reject ⟨1287, of_decide_eq_true rfl⟩))
(.reject ⟨1401, of_decide_eq_true rfl⟩))
(.reject ⟨1015, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩)))
(.reject ⟨1036, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1349, of_decide_eq_true rfl⟩))
(.reject ⟨915, of_decide_eq_true rfl⟩))
(.reject ⟨1196, of_decide_eq_true rfl⟩))
(.reject ⟨1182, of_decide_eq_true rfl⟩))
(.reject ⟨914, of_decide_eq_true rfl⟩)))
(.reject ⟨604, of_decide_eq_true rfl⟩))
(.reject ⟨1147, of_decide_eq_true rfl⟩))
(.reject ⟨1038, of_decide_eq_true rfl⟩)))))))
(.reject ⟨819, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨850, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨767, of_decide_eq_true rfl⟩))
(.reject ⟨755, of_decide_eq_true rfl⟩))
(.reject ⟨128, of_decide_eq_true rfl⟩))
(.reject ⟨753, of_decide_eq_true rfl⟩))
(.reject ⟨742, of_decide_eq_true rfl⟩))
(.reject ⟨739, of_decide_eq_true rfl⟩))
(.reject ⟨748, of_decide_eq_true rfl⟩))
(.reject ⟨281, of_decide_eq_true rfl⟩))
(.reject ⟨646, of_decide_eq_true rfl⟩))
(.reject ⟨419, of_decide_eq_true rfl⟩))
(.reject ⟨645, of_decide_eq_true rfl⟩))
(.reject ⟨518, of_decide_eq_true rfl⟩))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.reject ⟨60, of_decide_eq_true rfl⟩)))
(.reject ⟨53, of_decide_eq_true rfl⟩))
(.reject ⟨51, of_decide_eq_true rfl⟩))
(.reject ⟨46, of_decide_eq_true rfl⟩)))
(.reject ⟨1205, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩))
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨802, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨803, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨806, of_decide_eq_true rfl⟩)
(.split ⟨222, of_decide_eq_true rfl⟩
(.reject ⟨86, of_decide_eq_true rfl⟩)
(.split ⟨186, of_decide_eq_true rfl⟩
(.split ⟨195, of_decide_eq_true rfl⟩
(.split ⟨217, of_decide_eq_true rfl⟩
(.reject ⟨1334, of_decide_eq_true rfl⟩)
(.split ⟨216, of_decide_eq_true rfl⟩
(.reject ⟨229, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1055, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨1073, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨222, of_decide_eq_true rfl⟩)
(.split ⟨279, of_decide_eq_true rfl⟩
(.reject ⟨232, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨612, of_decide_eq_true rfl⟩)
(.split ⟨171, of_decide_eq_true rfl⟩
(.reject ⟨1075, of_decide_eq_true rfl⟩)
(.split ⟨255, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨1408, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨240, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨261, of_decide_eq_true rfl⟩
(.split ⟨229, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨1413, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨1414, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨750, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨754, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨264, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.accept ⟨215, of_decide_eq_true rfl⟩)
(.accept ⟨217, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.accept ⟨216, of_decide_eq_true rfl⟩)
(.accept ⟨218, of_decide_eq_true rfl⟩))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨960, of_decide_eq_true rfl⟩))
(.reject ⟨784, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩)))
(.reject ⟨1287, of_decide_eq_true rfl⟩))
(.reject ⟨1401, of_decide_eq_true rfl⟩))
(.reject ⟨1015, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨604, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1146, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨207, of_decide_eq_true rfl⟩
(.reject ⟨1148, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1149, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.accept ⟨219, of_decide_eq_true rfl⟩)
(.accept ⟨220, of_decide_eq_true rfl⟩))
(.reject ⟨89, of_decide_eq_true rfl⟩))
(.reject ⟨1440, of_decide_eq_true rfl⟩))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1150, of_decide_eq_true rfl⟩))
(.reject ⟨526, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))))
(.reject ⟨960, of_decide_eq_true rfl⟩))
(.reject ⟨784, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨1135, of_decide_eq_true rfl⟩))
(.reject ⟨1250, of_decide_eq_true rfl⟩))
(.reject ⟨1190, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.reject ⟨1185, of_decide_eq_true rfl⟩))
(.reject ⟨1069, of_decide_eq_true rfl⟩))
(.reject ⟨824, of_decide_eq_true rfl⟩))
(.reject ⟨619, of_decide_eq_true rfl⟩))
(.reject ⟨613, of_decide_eq_true rfl⟩))
(.reject ⟨1412, of_decide_eq_true rfl⟩))
(.reject ⟨475, of_decide_eq_true rfl⟩))
(.reject ⟨1410, of_decide_eq_true rfl⟩)))
(.reject ⟨17, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨344, of_decide_eq_true rfl⟩))
(.reject ⟨1051, of_decide_eq_true rfl⟩))
(.reject ⟨1004, of_decide_eq_true rfl⟩))
(.reject ⟨421, of_decide_eq_true rfl⟩))
(.reject ⟨1407, of_decide_eq_true rfl⟩))
(.reject ⟨1237, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨973, of_decide_eq_true rfl⟩))
(.reject ⟨916, of_decide_eq_true rfl⟩))))
(.reject ⟨60, of_decide_eq_true rfl⟩))))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨342, of_decide_eq_true rfl⟩)))
(.reject ⟨1312, of_decide_eq_true rfl⟩))
(.reject ⟨1153, of_decide_eq_true rfl⟩))
(.reject ⟨948, of_decide_eq_true rfl⟩))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨372, of_decide_eq_true rfl⟩)
(.split ⟨150, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨204, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨260, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨385, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨769, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨240, of_decide_eq_true rfl⟩
(.split ⟨177, of_decide_eq_true rfl⟩
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨195, of_decide_eq_true rfl⟩
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨237, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨250, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨175, of_decide_eq_true rfl⟩
(.split ⟨176, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.split ⟨258, of_decide_eq_true rfl⟩
(.split ⟨261, of_decide_eq_true rfl⟩
(.split ⟨229, of_decide_eq_true rfl⟩
(.split ⟨262, of_decide_eq_true rfl⟩
(.split ⟨283, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨264, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨938, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨225, of_decide_eq_true rfl⟩)
(.accept ⟨226, of_decide_eq_true rfl⟩)))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨937, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨276, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨284, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1350, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1351, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1352, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨538, of_decide_eq_true rfl⟩)
(.split ⟨226, of_decide_eq_true rfl⟩
(.reject ⟨1353, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1355, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨1356, of_decide_eq_true rfl⟩)
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1357, of_decide_eq_true rfl⟩)
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨156, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨227, of_decide_eq_true rfl⟩)
(.accept ⟨228, of_decide_eq_true rfl⟩))
(.reject ⟨819, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨797, of_decide_eq_true rfl⟩))
(.reject ⟨767, of_decide_eq_true rfl⟩))
(.reject ⟨1358, of_decide_eq_true rfl⟩)))
(.reject ⟨1036, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1349, of_decide_eq_true rfl⟩))
(.reject ⟨915, of_decide_eq_true rfl⟩))
(.reject ⟨1196, of_decide_eq_true rfl⟩))
(.reject ⟨914, of_decide_eq_true rfl⟩)))
(.reject ⟨960, of_decide_eq_true rfl⟩))
(.reject ⟨785, of_decide_eq_true rfl⟩))
(.reject ⟨1154, of_decide_eq_true rfl⟩))
(.reject ⟨1038, of_decide_eq_true rfl⟩)))))))
(.reject ⟨281, of_decide_eq_true rfl⟩))
(.reject ⟨646, of_decide_eq_true rfl⟩))
(.reject ⟨518, of_decide_eq_true rfl⟩))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1156, of_decide_eq_true rfl⟩)))
(.reject ⟨1205, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨802, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨803, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨806, of_decide_eq_true rfl⟩)
(.split ⟨222, of_decide_eq_true rfl⟩
(.reject ⟨86, of_decide_eq_true rfl⟩)
(.split ⟨186, of_decide_eq_true rfl⟩
(.split ⟨217, of_decide_eq_true rfl⟩
(.reject ⟨1334, of_decide_eq_true rfl⟩)
(.split ⟨216, of_decide_eq_true rfl⟩
(.reject ⟨229, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1055, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨1073, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨222, of_decide_eq_true rfl⟩)
(.split ⟨279, of_decide_eq_true rfl⟩
(.reject ⟨232, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨612, of_decide_eq_true rfl⟩)
(.split ⟨171, of_decide_eq_true rfl⟩
(.reject ⟨1075, of_decide_eq_true rfl⟩)
(.split ⟨255, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨1408, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨1413, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨1414, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨750, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨754, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨938, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨232, of_decide_eq_true rfl⟩)
(.accept ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨89, of_decide_eq_true rfl⟩))
(.reject ⟨1440, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨937, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨276, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨284, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1350, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1351, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1352, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨538, of_decide_eq_true rfl⟩)
(.split ⟨226, of_decide_eq_true rfl⟩
(.reject ⟨1353, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1355, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨1356, of_decide_eq_true rfl⟩)
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1357, of_decide_eq_true rfl⟩)
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨156, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨234, of_decide_eq_true rfl⟩)
(.accept ⟨235, of_decide_eq_true rfl⟩))
(.reject ⟨819, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨797, of_decide_eq_true rfl⟩))
(.reject ⟨767, of_decide_eq_true rfl⟩))
(.reject ⟨1358, of_decide_eq_true rfl⟩)))
(.reject ⟨1036, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1349, of_decide_eq_true rfl⟩))
(.reject ⟨915, of_decide_eq_true rfl⟩))
(.reject ⟨1196, of_decide_eq_true rfl⟩))
(.reject ⟨914, of_decide_eq_true rfl⟩)))
(.reject ⟨960, of_decide_eq_true rfl⟩))
(.reject ⟨785, of_decide_eq_true rfl⟩))
(.reject ⟨1154, of_decide_eq_true rfl⟩))
(.reject ⟨1038, of_decide_eq_true rfl⟩)))))))
(.reject ⟨281, of_decide_eq_true rfl⟩))
(.reject ⟨646, of_decide_eq_true rfl⟩))
(.reject ⟨518, of_decide_eq_true rfl⟩))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1156, of_decide_eq_true rfl⟩))))))))
(.reject ⟨475, of_decide_eq_true rfl⟩))
(.reject ⟨1410, of_decide_eq_true rfl⟩)))
(.reject ⟨1237, of_decide_eq_true rfl⟩))))))))
(.reject ⟨824, of_decide_eq_true rfl⟩))
(.reject ⟨619, of_decide_eq_true rfl⟩))
(.reject ⟨613, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))))
(.reject ⟨916, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1287, of_decide_eq_true rfl⟩))
(.reject ⟨1401, of_decide_eq_true rfl⟩))
(.reject ⟨1015, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨604, of_decide_eq_true rfl⟩))
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨1145, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1146, of_decide_eq_true rfl⟩)
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨1147, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨750, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨754, of_decide_eq_true rfl⟩)
(.split ⟨207, of_decide_eq_true rfl⟩
(.reject ⟨1148, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1149, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.accept ⟨229, of_decide_eq_true rfl⟩)
(.accept ⟨230, of_decide_eq_true rfl⟩))
(.reject ⟨1205, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨802, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨803, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨806, of_decide_eq_true rfl⟩)
(.split ⟨222, of_decide_eq_true rfl⟩
(.reject ⟨86, of_decide_eq_true rfl⟩)
(.split ⟨186, of_decide_eq_true rfl⟩
(.split ⟨217, of_decide_eq_true rfl⟩
(.reject ⟨1334, of_decide_eq_true rfl⟩)
(.split ⟨216, of_decide_eq_true rfl⟩
(.reject ⟨229, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1055, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨1073, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨222, of_decide_eq_true rfl⟩)
(.split ⟨279, of_decide_eq_true rfl⟩
(.reject ⟨232, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨612, of_decide_eq_true rfl⟩)
(.split ⟨171, of_decide_eq_true rfl⟩
(.reject ⟨1075, of_decide_eq_true rfl⟩)
(.split ⟨255, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨1408, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨1413, of_decide_eq_true rfl⟩)
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.accept ⟨236, of_decide_eq_true rfl⟩)
(.accept ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨89, of_decide_eq_true rfl⟩))
(.reject ⟨1440, of_decide_eq_true rfl⟩)))
(.reject ⟨475, of_decide_eq_true rfl⟩))
(.reject ⟨1410, of_decide_eq_true rfl⟩)))
(.reject ⟨1237, of_decide_eq_true rfl⟩))))
(.reject ⟨531, of_decide_eq_true rfl⟩))))))
(.reject ⟨824, of_decide_eq_true rfl⟩))
(.reject ⟨619, of_decide_eq_true rfl⟩))
(.reject ⟨613, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))))
(.reject ⟨916, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨1150, of_decide_eq_true rfl⟩))))))))
(.reject ⟨960, of_decide_eq_true rfl⟩))
(.reject ⟨784, of_decide_eq_true rfl⟩)))
(.reject ⟨275, of_decide_eq_true rfl⟩))))
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨156, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨937, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨276, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨284, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1350, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1351, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1352, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨538, of_decide_eq_true rfl⟩)
(.split ⟨226, of_decide_eq_true rfl⟩
(.reject ⟨1353, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1355, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨1356, of_decide_eq_true rfl⟩)
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1357, of_decide_eq_true rfl⟩)
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨264, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨239, of_decide_eq_true rfl⟩)
(.accept ⟨240, of_decide_eq_true rfl⟩))
(.reject ⟨1287, of_decide_eq_true rfl⟩))
(.reject ⟨1401, of_decide_eq_true rfl⟩))
(.reject ⟨1015, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩)))
(.reject ⟨1036, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1349, of_decide_eq_true rfl⟩))
(.reject ⟨1205, of_decide_eq_true rfl⟩))
(.reject ⟨915, of_decide_eq_true rfl⟩))
(.reject ⟨1196, of_decide_eq_true rfl⟩))
(.reject ⟨914, of_decide_eq_true rfl⟩)))
(.reject ⟨604, of_decide_eq_true rfl⟩))
(.reject ⟨1145, of_decide_eq_true rfl⟩))
(.reject ⟨1038, of_decide_eq_true rfl⟩))
(.reject ⟨960, of_decide_eq_true rfl⟩)))))))
(.reject ⟨819, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨850, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩))
(.reject ⟨803, of_decide_eq_true rfl⟩))
(.reject ⟨785, of_decide_eq_true rfl⟩))
(.reject ⟨767, of_decide_eq_true rfl⟩))
(.reject ⟨755, of_decide_eq_true rfl⟩))
(.reject ⟨128, of_decide_eq_true rfl⟩))
(.reject ⟨753, of_decide_eq_true rfl⟩))
(.reject ⟨748, of_decide_eq_true rfl⟩))
(.reject ⟨281, of_decide_eq_true rfl⟩))
(.reject ⟨646, of_decide_eq_true rfl⟩))
(.reject ⟨645, of_decide_eq_true rfl⟩))
(.reject ⟨518, of_decide_eq_true rfl⟩))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.reject ⟨60, of_decide_eq_true rfl⟩)))
(.reject ⟨54, of_decide_eq_true rfl⟩))
(.reject ⟨53, of_decide_eq_true rfl⟩))
(.reject ⟨51, of_decide_eq_true rfl⟩))
(.reject ⟨46, of_decide_eq_true rfl⟩)))
(.reject ⟨1386, of_decide_eq_true rfl⟩))
(.reject ⟨1254, of_decide_eq_true rfl⟩))
(.reject ⟨1135, of_decide_eq_true rfl⟩))
(.reject ⟨1248, of_decide_eq_true rfl⟩))
(.reject ⟨1246, of_decide_eq_true rfl⟩))
(.reject ⟨1227, of_decide_eq_true rfl⟩))
(.reject ⟨1188, of_decide_eq_true rfl⟩))
(.reject ⟨859, of_decide_eq_true rfl⟩))
(.reject ⟨857, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨1226, of_decide_eq_true rfl⟩))
(.reject ⟨1190, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.reject ⟨1185, of_decide_eq_true rfl⟩))
(.reject ⟨1181, of_decide_eq_true rfl⟩))
(.reject ⟨742, of_decide_eq_true rfl⟩))
(.reject ⟨741, of_decide_eq_true rfl⟩))
(.reject ⟨647, of_decide_eq_true rfl⟩))
(.reject ⟨1164, of_decide_eq_true rfl⟩))
(.reject ⟨1082, of_decide_eq_true rfl⟩))
(.reject ⟨670, of_decide_eq_true rfl⟩))
(.reject ⟨1043, of_decide_eq_true rfl⟩))
(.reject ⟨1004, of_decide_eq_true rfl⟩))
(.reject ⟨483, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨667, of_decide_eq_true rfl⟩))
(.reject ⟨977, of_decide_eq_true rfl⟩))
(.reject ⟨975, of_decide_eq_true rfl⟩))
(.reject ⟨964, of_decide_eq_true rfl⟩))
(.reject ⟨863, of_decide_eq_true rfl⟩))
(.reject ⟨862, of_decide_eq_true rfl⟩))
(.reject ⟨380, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨344, of_decide_eq_true rfl⟩))
(.reject ⟨661, of_decide_eq_true rfl⟩))
(.reject ⟨533, of_decide_eq_true rfl⟩))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨131, of_decide_eq_true rfl⟩)))
(.reject ⟨605, of_decide_eq_true rfl⟩))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.reject ⟨421, of_decide_eq_true rfl⟩)))
(.reject ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨375, of_decide_eq_true rfl⟩)))))
(.reject ⟨371, of_decide_eq_true rfl⟩)))
(.reject ⟨1382, of_decide_eq_true rfl⟩))
(.reject ⟨1338, of_decide_eq_true rfl⟩))
(.reject ⟨1335, of_decide_eq_true rfl⟩))
(.reject ⟨1290, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩))
(.reject ⟨1288, of_decide_eq_true rfl⟩))
(.reject ⟨1183, of_decide_eq_true rfl⟩))
(.reject ⟨1128, of_decide_eq_true rfl⟩))
(.reject ⟨1113, of_decide_eq_true rfl⟩))
(.reject ⟨1019, of_decide_eq_true rfl⟩))
(.reject ⟨1011, of_decide_eq_true rfl⟩))
(.reject ⟨988, of_decide_eq_true rfl⟩))
(.reject ⟨883, of_decide_eq_true rfl⟩))
(.reject ⟨509, of_decide_eq_true rfl⟩))
(.reject ⟨499, of_decide_eq_true rfl⟩))
(.reject ⟨209, of_decide_eq_true rfl⟩))
(.reject ⟨867, of_decide_eq_true rfl⟩))
(.reject ⟨847, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩))
(.reject ⟨833, of_decide_eq_true rfl⟩))
(.reject ⟨839, of_decide_eq_true rfl⟩))
(.reject ⟨828, of_decide_eq_true rfl⟩))
(.reject ⟨827, of_decide_eq_true rfl⟩))
(.reject ⟨836, of_decide_eq_true rfl⟩))
(.reject ⟨458, of_decide_eq_true rfl⟩))
(.reject ⟨829, of_decide_eq_true rfl⟩))
(.reject ⟨434, of_decide_eq_true rfl⟩))
(.reject ⟨20, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked364 : Certificate.checkMask projection candidates clauses 25464006516947730148582319675407646546892079041196581946342450385675009503357077964714672128 1942683714008925189902834213748518623187952981534897098095045890090948299063312842752 cert364 = true := by
  decide +kernel
/-- The coverage subtree at node 365; `checked365` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert365 : Certificate 304 249 1790 := (.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨580, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨582, of_decide_eq_true rfl⟩)
(.split ⟨288, of_decide_eq_true rfl⟩
(.reject ⟨583, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.reject ⟨584, of_decide_eq_true rfl⟩)
(.split ⟨298, of_decide_eq_true rfl⟩
(.reject ⟨585, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨604, of_decide_eq_true rfl⟩)
(.split ⟨207, of_decide_eq_true rfl⟩
(.reject ⟨1033, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1146, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨1147, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨750, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨754, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨195, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨587, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨161, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨221, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.accept ⟨214, of_decide_eq_true rfl⟩)
(.accept ⟨231, of_decide_eq_true rfl⟩))
(.reject ⟨1290, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨1150, of_decide_eq_true rfl⟩))
(.reject ⟨988, of_decide_eq_true rfl⟩))
(.reject ⟨829, of_decide_eq_true rfl⟩))
(.reject ⟨51, of_decide_eq_true rfl⟩)))
(.reject ⟨578, of_decide_eq_true rfl⟩))
(.reject ⟨367, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩))
(.reject ⟨417, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨802, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨803, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨806, of_decide_eq_true rfl⟩)
(.split ⟨222, of_decide_eq_true rfl⟩
(.reject ⟨86, of_decide_eq_true rfl⟩)
(.split ⟨186, of_decide_eq_true rfl⟩
(.split ⟨217, of_decide_eq_true rfl⟩
(.reject ⟨1334, of_decide_eq_true rfl⟩)
(.split ⟨216, of_decide_eq_true rfl⟩
(.reject ⟨229, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1055, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨1073, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨222, of_decide_eq_true rfl⟩)
(.split ⟨279, of_decide_eq_true rfl⟩
(.reject ⟨232, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨612, of_decide_eq_true rfl⟩)
(.split ⟨171, of_decide_eq_true rfl⟩
(.reject ⟨1075, of_decide_eq_true rfl⟩)
(.split ⟨255, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨1408, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨1413, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨187, of_decide_eq_true rfl⟩
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨150, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨588, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨195, of_decide_eq_true rfl⟩
(.split ⟨161, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.accept ⟨221, of_decide_eq_true rfl⟩)
(.reject ⟨1150, of_decide_eq_true rfl⟩))
(.reject ⟨988, of_decide_eq_true rfl⟩))
(.reject ⟨829, of_decide_eq_true rfl⟩))
(.reject ⟨367, of_decide_eq_true rfl⟩))
(.reject ⟨27, of_decide_eq_true rfl⟩))
(.reject ⟨452, of_decide_eq_true rfl⟩))
(.reject ⟨526, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.accept ⟨224, of_decide_eq_true rfl⟩))
(.reject ⟨51, of_decide_eq_true rfl⟩))
(.reject ⟨47, of_decide_eq_true rfl⟩)))
(.reject ⟨1312, of_decide_eq_true rfl⟩))
(.reject ⟨1153, of_decide_eq_true rfl⟩))
(.reject ⟨948, of_decide_eq_true rfl⟩))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨372, of_decide_eq_true rfl⟩)
(.split ⟨150, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨204, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨260, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨385, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨195, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨587, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨769, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨240, of_decide_eq_true rfl⟩
(.split ⟨161, of_decide_eq_true rfl⟩
(.split ⟨177, of_decide_eq_true rfl⟩
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨238, of_decide_eq_true rfl⟩
(.split ⟨223, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨1145, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.accept ⟨238, of_decide_eq_true rfl⟩)
(.reject ⟨1150, of_decide_eq_true rfl⟩)))
(.reject ⟨1082, of_decide_eq_true rfl⟩))
(.reject ⟨1071, of_decide_eq_true rfl⟩))
(.reject ⟨1067, of_decide_eq_true rfl⟩))
(.reject ⟨670, of_decide_eq_true rfl⟩))
(.reject ⟨1043, of_decide_eq_true rfl⟩))
(.reject ⟨1037, of_decide_eq_true rfl⟩))
(.reject ⟨1020, of_decide_eq_true rfl⟩))
(.reject ⟨1011, of_decide_eq_true rfl⟩))
(.reject ⟨988, of_decide_eq_true rfl⟩))
(.reject ⟨591, of_decide_eq_true rfl⟩))
(.reject ⟨509, of_decide_eq_true rfl⟩))
(.reject ⟨499, of_decide_eq_true rfl⟩))
(.reject ⟨209, of_decide_eq_true rfl⟩))
(.reject ⟨869, of_decide_eq_true rfl⟩))
(.reject ⟨483, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨667, of_decide_eq_true rfl⟩))
(.reject ⟨420, of_decide_eq_true rfl⟩))
(.reject ⟨977, of_decide_eq_true rfl⟩))
(.reject ⟨975, of_decide_eq_true rfl⟩))
(.reject ⟨863, of_decide_eq_true rfl⟩))
(.reject ⟨862, of_decide_eq_true rfl⟩))
(.reject ⟨829, of_decide_eq_true rfl⟩))
(.reject ⟨380, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨344, of_decide_eq_true rfl⟩))
(.reject ⟨661, of_decide_eq_true rfl⟩))
(.reject ⟨533, of_decide_eq_true rfl⟩))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨131, of_decide_eq_true rfl⟩)))
(.reject ⟨605, of_decide_eq_true rfl⟩))
(.reject ⟨526, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩)))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.reject ⟨367, of_decide_eq_true rfl⟩))
(.reject ⟨60, of_decide_eq_true rfl⟩))
(.reject ⟨27, of_decide_eq_true rfl⟩))
(.reject ⟨454, of_decide_eq_true rfl⟩)))
(.reject ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨375, of_decide_eq_true rfl⟩)))))
(.reject ⟨371, of_decide_eq_true rfl⟩))))
(.reject ⟨475, of_decide_eq_true rfl⟩))
(.reject ⟨1410, of_decide_eq_true rfl⟩)))
(.reject ⟨1237, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨916, of_decide_eq_true rfl⟩))))))))))))))
(.reject ⟨272, of_decide_eq_true rfl⟩))))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked365 : Certificate.checkMask projection candidates clauses 25464006516947730148582319675407646546892079041196581946342490950494216806697925859217244160 1942683714008925189902834213748518623187952981534897057530226682787607451168810270720 cert365 = true := by
  decide +kernel
/-- The coverage subtree at node 363; `checked363` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert363 : Certificate 304 249 1790 := .split ⟨105, of_decide_eq_true rfl⟩ cert364 cert365
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked363 : Certificate.checkMask projection candidates clauses 25464006516947730148582319675407646546892079041196581946342450385675009503357077964714672128 1942683714008925189902834213748518623187952981534897057530226682787607451168810270720 cert363 = true := by
  exact Certificate.checkMask_split projection candidates clauses 25464006516947730148582319675407646546892079041196581946342450385675009503357077964714672128 1942683714008925189902834213748518623187952981534897057530226682787607451168810270720 25464006516947730148582319675407646546892079041196581946342490950494216806697925859217244160 1942683714008925189902834213748518623187952981534897098095045890090948299063312842752 ⟨105, of_decide_eq_true rfl⟩ cert364 cert365 (by decide +kernel) checked364 checked365
/-- The coverage subtree at node 361; `checked361` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert361 : Certificate 304 249 1790 := .split ⟨303, of_decide_eq_true rfl⟩ cert362 cert363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked361 : Certificate.checkMask projection candidates clauses 9167718706271841458434754168132621258480331891869091941253326790839959105250384315247493120 1942683714008925189902834213748518623187952981534897057530226682787607451168810270720 cert361 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9167718706271841458434754168132621258480331891869091941253326790839959105250384315247493120 1942683714008925189902834213748518623187952981534897057530226682787607451168810270720 25464006516947730148582319675407646546892079041196581946342450385675009503357077964714672128 16296289753359602699072755410109239036930370337280471539986181125061733185714144818277449728 ⟨303, of_decide_eq_true rfl⟩ cert362 cert363 (by decide +kernel) checked362 checked363
/-- The coverage subtree at node 359; `checked359` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert359 : Certificate 304 249 1790 := .split ⟨116, of_decide_eq_true rfl⟩ cert360 cert361
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked359 : Certificate.checkMask projection candidates clauses 9167718706271841458434754168132621258480331891869091941170250041103401863193896373979971584 1942683714008925189902834213748518623187952981534897057530226682787607451168810270720 cert359 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9167718706271841458434754168132621258480331891869091941170250041103401863193896373979971584 1942683714008925189902834213748518623187952981534897057530226682787607451168810270720 9167718706271841458434754168132621258480331891869091941253326790839959105250384315247493120 1942683714008925189902834213748518623187952981534980134279963240029663939110077792256 ⟨116, of_decide_eq_true rfl⟩ cert360 cert361 (by decide +kernel) checked360 checked361
/-- The coverage subtree at node 357; `checked357` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert357 : Certificate 304 249 1790 := .split ⟨302, of_decide_eq_true rfl⟩ cert358 cert359
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked357 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549246382080 1942683714008925189902834213748518623187952981534897057530226682787607451168810270720 cert357 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549246382080 1942683714008925189902834213748518623187952981534897057530226682787607451168810270720 9167718706271841458434754168132621258480331891869091941170250041103401863193896373979971584 8148145848021658353998972656471726392724496762616726537441619327644207986660797993543860224 ⟨302, of_decide_eq_true rfl⟩ cert358 cert359 (by decide +kernel) checked358 checked359
/-- The coverage subtree at node 366; `checked366` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert366 : Certificate 304 249 1790 := (.reject ⟨1381, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked366 : Certificate.checkMask projection candidates clauses 1019576743602789339090042333957015437793364959612185990765209495498286403044834754454880256 14821783196118983372306924999716545546142482757536278414273048703165963601772544 cert366 = true := by
  decide +kernel
/-- The coverage subtree at node 356; `checked356` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert356 : Certificate 304 249 1790 := .split ⟨280, of_decide_eq_true rfl⟩ cert357 cert366
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked356 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549246382080 14821783196118983372306924999716545546142482757536278414273048703165963601772544 cert356 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549246382080 14821783196118983372306924999716545546142482757536278414273048703165963601772544 1019576743602789339090042333957015437793364959612185990765209495498286403044834754454880256 1942683714008925189902834213748518623187952981534897057530226682787607451168810270720 ⟨280, of_decide_eq_true rfl⟩ cert357 cert366 (by decide +kernel) checked357 checked366
/-- The coverage subtree at node 367; `checked367` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert367 : Certificate 304 249 1790 := (.reject ⟨1220, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked367 : Certificate.checkMask projection candidates clauses 1019574800933897339517395706128302800936538412298916964543627043765103303706143314701713408 14821557039694691739112738337636450452572456839597478335046409137572198146441216 cert367 = true := by
  decide +kernel
/-- The coverage subtree at node 355; `checked355` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert355 : Certificate 304 249 1790 := .split ⟨247, of_decide_eq_true rfl⟩ cert356 cert367
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked355 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549246382080 14821557039694691739112738337636450452572456839597478335046409137572198146441216 cert355 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549246382080 14821557039694691739112738337636450452572456839597478335046409137572198146441216 1019574800933897339517395706128302800936538412298916964543627043765103303706143314701713408 14821783196118983372306924999716545546142482757536278414273048703165963601772544 ⟨247, of_decide_eq_true rfl⟩ cert356 cert367 (by decide +kernel) checked356 checked367
/-- The coverage subtree at node 368; `checked368` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert368 : Certificate 304 249 1790 := (.reject ⟨1216, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked368 : Certificate.checkMask projection candidates clauses 1019574800933897226439183560311705707605498364752131951584657643725489983923346431974047744 14821443961482545922515645006596402905787443880628078295433089354775315418775552 cert368 = true := by
  decide +kernel
/-- The coverage subtree at node 354; `checked354` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert354 : Certificate 304 249 1790 := .split ⟨246, of_decide_eq_true rfl⟩ cert355 cert368
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked354 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549246382080 14821443961482545922515645006596402905787443880628078295433089354775315418775552 cert354 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549246382080 14821443961482545922515645006596402905787443880628078295433089354775315418775552 1019574800933897226439183560311705707605498364752131951584657643725489983923346431974047744 14821557039694691739112738337636450452572456839597478335046409137572198146441216 ⟨246, of_decide_eq_true rfl⟩ cert355 cert368 (by decide +kernel) checked355 checked368
/-- The coverage subtree at node 369; `checked369` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert369 : Certificate 304 249 1790 := (.reject ⟨1214, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked369 : Certificate.checkMask projection candidates clauses 1019574800933897169900077487403407160939978340978739445105172943705683324031947990610214912 14821387422376473014217098341076379132394937401143378275626429463376874054942720 cert369 = true := by
  decide +kernel
/-- The coverage subtree at node 353; `checked353` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert353 : Certificate 304 249 1790 := .split ⟨245, of_decide_eq_true rfl⟩ cert354 cert369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked353 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549246382080 14821387422376473014217098341076379132394937401143378275626429463376874054942720 cert353 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549246382080 14821387422376473014217098341076379132394937401143378275626429463376874054942720 1019574800933897169900077487403407160939978340978739445105172943705683324031947990610214912 14821443961482545922515645006596402905787443880628078295433089354775315418775552 ⟨245, of_decide_eq_true rfl⟩ cert354 cert369 (by decide +kernel) checked354 checked369
/-- The coverage subtree at node 370; `checked370` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert370 : Certificate 304 249 1790 := (.reject ⟨896, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked370 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108626534422644132457805492464460888350133090462526715199488 14821387422376473014217086081112052205284070534367161073152960513463896586125312 cert370 = true := by
  decide +kernel
/-- The coverage subtree at node 352; `checked352` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert352 : Certificate 304 249 1790 := .split ⟨183, of_decide_eq_true rfl⟩ cert353 cert370
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked352 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549246382080 14821387422376473014217086081112052205284070534367161073152960513463896586125312 cert352 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549246382080 14821387422376473014217086081112052205284070534367161073152960513463896586125312 1019574800933897113360971414495108626534422644132457805492464460888350133090462526715199488 14821387422376473014217098341076379132394937401143378275626429463376874054942720 ⟨183, of_decide_eq_true rfl⟩ cert353 cert370 (by decide +kernel) checked353 checked370
/-- The coverage subtree at node 371; `checked371` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert371 : Certificate 304 249 1790 := (.reject ⟨654, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked371 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205347108766871704155108395827853265130487808 14821387422376473014217086081112052205283900393183700603921228826160180702019584 cert371 = true := by
  decide +kernel
/-- The coverage subtree at node 351; `checked351` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert351 : Certificate 304 249 1790 := .split ⟨127, of_decide_eq_true rfl⟩ cert352 cert371
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked351 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549246382080 14821387422376473014217086081112052205283900393183700603921228826160180702019584 cert351 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549246382080 14821387422376473014217086081112052205283900393183700603921228826160180702019584 1019574800933897113360971414495108614274458317205347108766871704155108395827853265130487808 14821387422376473014217086081112052205284070534367161073152960513463896586125312 ⟨127, of_decide_eq_true rfl⟩ cert352 cert371 (by decide +kernel) checked352 checked371
/-- The coverage subtree at node 372; `checked372` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert372 : Certificate 304 249 1790 := (.reject ⟨628, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked372 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938791841743158991148253525431781425152 14821387422376473014217086081112052205283900227030201130806744713184298166976512 cert372 = true := by
  decide +kernel
/-- The coverage subtree at node 350; `checked350` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert350 : Certificate 304 249 1790 := .split ⟨117, of_decide_eq_true rfl⟩ cert351 cert372
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked350 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549246382080 14821387422376473014217086081112052205283900227030201130806744713184298166976512 cert350 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549246382080 14821387422376473014217086081112052205283900227030201130806744713184298166976512 1019574800933897113360971414495108614274458317205346938791841743158991148253525431781425152 14821387422376473014217086081112052205283900393183700603921228826160180702019584 ⟨117, of_decide_eq_true rfl⟩ cert351 cert372 (by decide +kernel) checked351 checked372
/-- The coverage subtree at node 373; `checked373` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert373 : Certificate 304 249 1790 := (.reject ⟨711, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked373 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205368716697171183747538320115425182411915264 14821387422376473014217086081112052205262122155547261069145088738308665001443328 cert373 = true := by
  decide +kernel
/-- The coverage subtree at node 349; `checked349` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert349 : Certificate 304 249 1790 := .split ⟨134, of_decide_eq_true rfl⟩ cert350 cert373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked349 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549246382080 14821387422376473014217086081112052205262122155547261069145088738308665001443328 cert349 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549246382080 14821387422376473014217086081112052205262122155547261069145088738308665001443328 1019574800933897113360971414495108614274458317205368716697171183747538320115425182411915264 14821387422376473014217086081112052205283900227030201130806744713184298166976512 ⟨134, of_decide_eq_true rfl⟩ cert350 cert373 (by decide +kernel) checked350 checked373
/-- The coverage subtree at node 374; `checked374` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert374 : Certificate 304 249 1790 := (.reject ⟨522, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked374 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688248637636821282070648842878976 14821387422376473014217086081112052205262122155547256117384931596787565404946432 cert374 = true := by
  decide +kernel
/-- The coverage subtree at node 348; `checked348` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert348 : Certificate 304 249 1790 := .split ⟨92, of_decide_eq_true rfl⟩ cert349 cert374
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked348 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549246382080 14821387422376473014217086081112052205262122155547256117384931596787565404946432 cert348 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549246382080 14821387422376473014217086081112052205262122155547256117384931596787565404946432 1019574800933897113360971414495108614274458317205346938625688248637636821282070648842878976 14821387422376473014217086081112052205262122155547261069145088738308665001443328 ⟨92, of_decide_eq_true rfl⟩ cert349 cert374 (by decide +kernel) checked349 checked374
/-- The coverage subtree at node 375; `checked375` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert375 : Certificate 304 249 1790 := (.reject ⟨75, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked375 : Certificate.checkMask projection candidates clauses 1019574800948718500783347887509325700355570369410565496662890235882927234893562429840293888 43564118345263920334360843774684811034624 cert375 = true := by
  decide +kernel
/-- The coverage subtree at node 347; `checked347` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert347 : Certificate 304 249 1790 := .split ⟨263, of_decide_eq_true rfl⟩ cert348 cert375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked347 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549246382080 43564118345263920334360843774684811034624 cert347 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549246382080 43564118345263920334360843774684811034624 1019574800948718500783347887509325700355570369410565496662890235882927234893562429840293888 14821387422376473014217086081112052205262122155547256117384931596787565404946432 ⟨263, of_decide_eq_true rfl⟩ cert348 cert375 (by decide +kernel) checked348 checked375
/-- The coverage subtree at node 345; `checked345` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert345 : Certificate 304 249 1790 := .split ⟨19, of_decide_eq_true rfl⟩ cert346 cert347
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked345 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245857792 43564118345263920334360843774684811034624 cert345 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245857792 43564118345263920334360843774684811034624 1019574800933897113360971414495108614274458317205346938625688243685876664140549549246382080 43564118345263920334360843774684811558912 ⟨19, of_decide_eq_true rfl⟩ cert346 cert347 (by decide +kernel) checked346 checked347
/-- The coverage subtree at node 343; `checked343` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert343 : Certificate 304 249 1790 := .split ⟨18, of_decide_eq_true rfl⟩ cert344 cert345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked343 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 43564118345263920334360843774684811034624 cert343 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 43564118345263920334360843774684811034624 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245857792 43564118345263920334360843774684811296768 ⟨18, of_decide_eq_true rfl⟩ cert344 cert345 (by decide +kernel) checked344 checked345
/-- The coverage subtree at node 376; `checked376` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert376 : Certificate 304 249 1790 := (.reject ⟨643, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked376 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346943942600226825540155755777790366973952 43558801433280780670869228546443689656320 cert376 = true := by
  decide +kernel
/-- The coverage subtree at node 342; `checked342` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert342 : Certificate 304 249 1790 := .split ⟨122, of_decide_eq_true rfl⟩ cert343 cert376
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked342 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 43558801433280780670869228546443689656320 cert342 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 43558801433280780670869228546443689656320 1019574800933897113360971414495108614274458317205346943942600226825540155755777790366973952 43564118345263920334360843774684811034624 ⟨122, of_decide_eq_true rfl⟩ cert343 cert376 (by decide +kernel) checked343 checked376
/-- The coverage subtree at node 377; `checked377` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert377 : Certificate 304 249 1790 := (.reject ⟨715, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked377 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205390494768654123809199976090300815576662016 2658467400657347557278795177358589952 cert377 = true := by
  decide +kernel
/-- The coverage subtree at node 341; `checked341` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert341 : Certificate 304 249 1790 := .split ⟨135, of_decide_eq_true rfl⟩ cert342 cert377
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked341 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 2658467400657347557278795177358589952 cert341 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 2658467400657347557278795177358589952 1019574800933897113360971414495108614274458317205390494768654123809199976090300815576662016 43558801433280780670869228546443689656320 ⟨135, of_decide_eq_true rfl⟩ cert342 cert377 (by decide +kernel) checked342 checked377
/-- The coverage subtree at node 378; `checked378` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert378 : Certificate 304 249 1790 := (.reject ⟨634, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked378 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346941284144235255708409948163669806284800 11409087515811471181056797900800 cert378 = true := by
  decide +kernel
/-- The coverage subtree at node 340; `checked340` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert340 : Certificate 304 249 1790 := .split ⟨121, of_decide_eq_true rfl⟩ cert341 cert378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked340 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 11409087515811471181056797900800 cert340 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 11409087515811471181056797900800 1019574800933897113360971414495108614274458317205346941284144235255708409948163669806284800 2658467400657347557278795177358589952 ⟨121, of_decide_eq_true rfl⟩ cert341 cert378 (by decide +kernel) checked341 checked378
/-- The coverage subtree at node 379; `checked379` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert379 : Certificate 304 249 1790 := (.reject ⟨571, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked379 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625698384890678489975761522871238656 1267882713985635969083172257792 cert379 = true := by
  decide +kernel
/-- The coverage subtree at node 339; `checked339` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert339 : Certificate 304 249 1790 := .split ⟨103, of_decide_eq_true rfl⟩ cert340 cert379
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked339 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 1267882713985635969083172257792 cert339 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 1267882713985635969083172257792 1019574800933897113360971414495108614274458317205346938625698384890678489975761522871238656 11409087515811471181056797900800 ⟨103, of_decide_eq_true rfl⟩ cert340 cert379 (by decide +kernel) checked340 checked379
/-- The coverage subtree at node 380; `checked380` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert380 : Certificate 304 249 1790 := (.reject ⟨73, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked380 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245661184 1267882713985635969083172192256 cert380 = true := by
  decide +kernel
/-- The coverage subtree at node 338; `checked338` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert338 : Certificate 304 249 1790 := .split ⟨16, of_decide_eq_true rfl⟩ cert339 cert380
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked338 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 1267882713985635969083172192256 cert338 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 1267882713985635969083172192256 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245661184 1267882713985635969083172257792 ⟨16, of_decide_eq_true rfl⟩ cert339 cert380 (by decide +kernel) checked339 checked380
/-- The coverage subtree at node 381; `checked381` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert381 : Certificate 304 249 1790 := (.reject ⟨548, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked381 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625689511336476892369951045948801024 232113757406567586468986880 cert381 = true := by
  decide +kernel
/-- The coverage subtree at node 337; `checked337` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert337 : Certificate 304 249 1790 := .split ⟨100, of_decide_eq_true rfl⟩ cert338 cert381
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked337 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 232113757406567586468986880 cert337 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 232113757406567586468986880 1019574800933897113360971414495108614274458317205346938625689511336476892369951045948801024 1267882713985635969083172192256 ⟨100, of_decide_eq_true rfl⟩ cert338 cert381 (by decide +kernel) checked338 checked381
/-- The coverage subtree at node 382; `checked382` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert382 : Certificate 304 249 1790 := (.reject ⟨498, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked382 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243840619169051222083607986176 77371252495895052106596352 cert382 = true := by
  decide +kernel
/-- The coverage subtree at node 336; `checked336` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert336 : Certificate 304 249 1790 := .split ⟨87, of_decide_eq_true rfl⟩ cert337 cert382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked336 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 77371252495895052106596352 cert336 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 77371252495895052106596352 1019574800933897113360971414495108614274458317205346938625688243840619169051222083607986176 232113757406567586468986880 ⟨87, of_decide_eq_true rfl⟩ cert337 cert382 (by decide +kernel) checked337 checked382
/-- The coverage subtree at node 383; `checked383` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert383 : Certificate 304 249 1790 := (.reject ⟨490, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked383 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243763247916595885816426790912 40558784925401088 cert383 = true := by
  decide +kernel
/-- The coverage subtree at node 335; `checked335` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert335 : Certificate 304 249 1790 := .split ⟨86, of_decide_eq_true rfl⟩ cert336 cert383
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked335 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 40558784925401088 cert335 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 40558784925401088 1019574800933897113360971414495108614274458317205346938625688243763247916595885816426790912 77371252495895052106596352 ⟨86, of_decide_eq_true rfl⟩ cert336 cert383 (by decide +kernel) checked336 checked383
/-- The coverage subtree at node 384; `checked384` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert384 : Certificate 304 249 1790 := (.reject ⟨287, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked384 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664176578346264559616 4529987906437120 cert384 = true := by
  decide +kernel
/-- The coverage subtree at node 334; `checked334` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert334 : Certificate 304 249 1790 := .split ⟨55, of_decide_eq_true rfl⟩ cert335 cert384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked334 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 4529987906437120 cert334 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 4529987906437120 1019574800933897113360971414495108614274458317205346938625688243685876664176578346264559616 40558784925401088 ⟨55, of_decide_eq_true rfl⟩ cert335 cert384 (by decide +kernel) checked335 checked384
/-- The coverage subtree at node 385; `checked385` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert385 : Certificate 304 249 1790 := (.reject ⟨276, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked385 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664145053148872966144 26388279066624 cert385 = true := by
  decide +kernel
/-- The coverage subtree at node 333; `checked333` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert333 : Certificate 304 249 1790 := .split ⟨52, of_decide_eq_true rfl⟩ cert334 cert385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked333 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 26388279066624 cert333 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 26388279066624 1019574800933897113360971414495108614274458317205346938625688243685876664145053148872966144 4529987906437120 ⟨52, of_decide_eq_true rfl⟩ cert334 cert385 (by decide +kernel) checked334 checked385
/-- The coverage subtree at node 386; `checked386` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert386 : Certificate 304 249 1790 := (.reject ⟨202, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked386 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140567141431640064 8796093022208 cert386 = true := by
  decide +kernel
/-- The coverage subtree at node 332; `checked332` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert332 : Certificate 304 249 1790 := .split ⟨44, of_decide_eq_true rfl⟩ cert333 cert386
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked332 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 8796093022208 cert332 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 8796093022208 1019574800933897113360971414495108614274458317205346938625688243685876664140567141431640064 26388279066624 ⟨44, of_decide_eq_true rfl⟩ cert333 cert386 (by decide +kernel) checked333 checked386
/-- The coverage subtree at node 387; `checked387` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert387 : Certificate 304 249 1790 := (.split ⟨215, of_decide_eq_true rfl⟩
(.reject ⟨146, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨148, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨149, of_decide_eq_true rfl⟩)
(.split ⟨171, of_decide_eq_true rfl⟩
(.reject ⟨150, of_decide_eq_true rfl⟩)
(.split ⟨187, of_decide_eq_true rfl⟩
(.reject ⟨151, of_decide_eq_true rfl⟩)
(.split ⟨197, of_decide_eq_true rfl⟩
(.reject ⟨152, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.reject ⟨153, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨42, of_decide_eq_true rfl⟩
(.reject ⟨187, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨188, of_decide_eq_true rfl⟩)
(.split ⟨185, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨184, of_decide_eq_true rfl⟩
(.reject ⟨226, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨372, of_decide_eq_true rfl⟩)
(.split ⟨150, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨204, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨385, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨739, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨740, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨744, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨754, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨769, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨927, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨931, of_decide_eq_true rfl⟩)
(.split ⟨254, of_decide_eq_true rfl⟩
(.reject ⟨610, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨611, of_decide_eq_true rfl⟩)
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨932, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨934, of_decide_eq_true rfl⟩)
(.split ⟨217, of_decide_eq_true rfl⟩
(.reject ⟨219, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨222, of_decide_eq_true rfl⟩)
(.split ⟨216, of_decide_eq_true rfl⟩
(.reject ⟨229, of_decide_eq_true rfl⟩)
(.split ⟨279, of_decide_eq_true rfl⟩
(.reject ⟨232, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨378, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨612, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.reject ⟨980, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨865, of_decide_eq_true rfl⟩)
(.split ⟨260, of_decide_eq_true rfl⟩
(.reject ⟨866, of_decide_eq_true rfl⟩)
(.split ⟨196, of_decide_eq_true rfl⟩
(.reject ⟨981, of_decide_eq_true rfl⟩)
(.split ⟨258, of_decide_eq_true rfl⟩
(.reject ⟨987, of_decide_eq_true rfl⟩)
(.split ⟨81, of_decide_eq_true rfl⟩
(.reject ⟨1041, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1055, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.reject ⟨1074, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨802, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨1164, of_decide_eq_true rfl⟩)
(.split ⟨293, of_decide_eq_true rfl⟩
(.reject ⟨775, of_decide_eq_true rfl⟩)
(.split ⟨241, of_decide_eq_true rfl⟩
(.reject ⟨1165, of_decide_eq_true rfl⟩)
(.split ⟨237, of_decide_eq_true rfl⟩
(.reject ⟨1179, of_decide_eq_true rfl⟩)
(.split ⟨175, of_decide_eq_true rfl⟩
(.reject ⟨1188, of_decide_eq_true rfl⟩)
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨857, of_decide_eq_true rfl⟩)
(.split ⟨250, of_decide_eq_true rfl⟩
(.reject ⟨0, of_decide_eq_true rfl⟩)
(.split ⟨177, of_decide_eq_true rfl⟩
(.reject ⟨1226, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨1236, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.reject ⟨134, of_decide_eq_true rfl⟩)
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨1408, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨1413, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨134, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨74, of_decide_eq_true rfl⟩)
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨222, of_decide_eq_true rfl⟩
(.reject ⟨87, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨161, of_decide_eq_true rfl⟩
(.split ⟨164, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨160, of_decide_eq_true rfl⟩
(.split ⟨165, of_decide_eq_true rfl⟩
(.split ⟨162, of_decide_eq_true rfl⟩
(.split ⟨166, of_decide_eq_true rfl⟩
(.split ⟨167, of_decide_eq_true rfl⟩
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨261, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨182, of_decide_eq_true rfl⟩
(.split ⟨183, of_decide_eq_true rfl⟩
(.split ⟨195, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨240, of_decide_eq_true rfl⟩
(.split ⟨238, of_decide_eq_true rfl⟩
(.split ⟨223, of_decide_eq_true rfl⟩
(.split ⟨227, of_decide_eq_true rfl⟩
(.split ⟨229, of_decide_eq_true rfl⟩
(.split ⟨186, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨255, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨221, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.split ⟨269, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨281, of_decide_eq_true rfl⟩
(.split ⟨302, of_decide_eq_true rfl⟩
(.reject ⟨1695, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨303, of_decide_eq_true rfl⟩
(.reject ⟨1743, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨288, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨264, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.accept ⟨241, of_decide_eq_true rfl⟩)
(.accept ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.accept ⟨242, of_decide_eq_true rfl⟩)
(.accept ⟨244, of_decide_eq_true rfl⟩))
(.reject ⟨89, of_decide_eq_true rfl⟩))
(.reject ⟨1440, of_decide_eq_true rfl⟩))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1221, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨960, of_decide_eq_true rfl⟩))
(.reject ⟨204, of_decide_eq_true rfl⟩))
(.reject ⟨784, of_decide_eq_true rfl⟩))
(.reject ⟨526, of_decide_eq_true rfl⟩))
(.reject ⟨530, of_decide_eq_true rfl⟩))
(.reject ⟨487, of_decide_eq_true rfl⟩))
(.reject ⟨267, of_decide_eq_true rfl⟩)))
(.reject ⟨1287, of_decide_eq_true rfl⟩))
(.reject ⟨1401, of_decide_eq_true rfl⟩))
(.reject ⟨1015, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨1398, of_decide_eq_true rfl⟩))
(.reject ⟨498, of_decide_eq_true rfl⟩))
(.reject ⟨483, of_decide_eq_true rfl⟩))
(.reject ⟨289, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨181, of_decide_eq_true rfl⟩))
(.reject ⟨604, of_decide_eq_true rfl⟩))
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨1145, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1146, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨207, of_decide_eq_true rfl⟩
(.reject ⟨1148, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1149, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.accept ⟨245, of_decide_eq_true rfl⟩)
(.accept ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨89, of_decide_eq_true rfl⟩))
(.reject ⟨1440, of_decide_eq_true rfl⟩))
(.reject ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨1221, of_decide_eq_true rfl⟩))
(.reject ⟨1150, of_decide_eq_true rfl⟩))))
(.reject ⟨960, of_decide_eq_true rfl⟩))
(.reject ⟨204, of_decide_eq_true rfl⟩))
(.reject ⟨784, of_decide_eq_true rfl⟩))
(.reject ⟨487, of_decide_eq_true rfl⟩)))
(.reject ⟨526, of_decide_eq_true rfl⟩))
(.reject ⟨530, of_decide_eq_true rfl⟩))
(.reject ⟨275, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1382, of_decide_eq_true rfl⟩))
(.reject ⟨636, of_decide_eq_true rfl⟩))
(.reject ⟨1378, of_decide_eq_true rfl⟩))
(.reject ⟨1338, of_decide_eq_true rfl⟩))
(.reject ⟨1335, of_decide_eq_true rfl⟩))
(.reject ⟨1290, of_decide_eq_true rfl⟩))
(.reject ⟨77, of_decide_eq_true rfl⟩))
(.reject ⟨1288, of_decide_eq_true rfl⟩))
(.reject ⟨1237, of_decide_eq_true rfl⟩))
(.reject ⟨1190, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.reject ⟨1185, of_decide_eq_true rfl⟩))
(.reject ⟨1167, of_decide_eq_true rfl⟩))
(.reject ⟨1135, of_decide_eq_true rfl⟩))
(.reject ⟨1128, of_decide_eq_true rfl⟩))
(.reject ⟨1071, of_decide_eq_true rfl⟩))
(.reject ⟨1060, of_decide_eq_true rfl⟩))
(.reject ⟨380, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨344, of_decide_eq_true rfl⟩))
(.reject ⟨1051, of_decide_eq_true rfl⟩))
(.reject ⟨1019, of_decide_eq_true rfl⟩))
(.reject ⟨1011, of_decide_eq_true rfl⟩))
(.reject ⟨1004, of_decide_eq_true rfl⟩))
(.reject ⟨988, of_decide_eq_true rfl⟩))
(.reject ⟨964, of_decide_eq_true rfl⟩))
(.reject ⟨901, of_decide_eq_true rfl⟩))
(.reject ⟨883, of_decide_eq_true rfl⟩))
(.reject ⟨509, of_decide_eq_true rfl⟩))
(.reject ⟨499, of_decide_eq_true rfl⟩))
(.reject ⟨209, of_decide_eq_true rfl⟩))
(.reject ⟨126, of_decide_eq_true rfl⟩))
(.reject ⟨867, of_decide_eq_true rfl⟩))
(.reject ⟨847, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩))
(.reject ⟨833, of_decide_eq_true rfl⟩))
(.reject ⟨839, of_decide_eq_true rfl⟩))
(.reject ⟨828, of_decide_eq_true rfl⟩))
(.reject ⟨827, of_decide_eq_true rfl⟩))
(.reject ⟨836, of_decide_eq_true rfl⟩))
(.reject ⟨829, of_decide_eq_true rfl⟩))
(.reject ⟨822, of_decide_eq_true rfl⟩))
(.reject ⟨522, of_decide_eq_true rfl⟩))
(.reject ⟨475, of_decide_eq_true rfl⟩))
(.reject ⟨174, of_decide_eq_true rfl⟩)))
(.reject ⟨75, of_decide_eq_true rfl⟩))))
(.reject ⟨654, of_decide_eq_true rfl⟩))
(.reject ⟨628, of_decide_eq_true rfl⟩))
(.reject ⟨707, of_decide_eq_true rfl⟩))
(.reject ⟨643, of_decide_eq_true rfl⟩))
(.reject ⟨716, of_decide_eq_true rfl⟩))
(.reject ⟨619, of_decide_eq_true rfl⟩))
(.reject ⟨613, of_decide_eq_true rfl⟩))
(.reject ⟨571, of_decide_eq_true rfl⟩))
(.reject ⟨544, of_decide_eq_true rfl⟩))
(.reject ⟨443, of_decide_eq_true rfl⟩))
(.reject ⟨434, of_decide_eq_true rfl⟩))
(.reject ⟨421, of_decide_eq_true rfl⟩))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.reject ⟨127, of_decide_eq_true rfl⟩))
(.reject ⟨69, of_decide_eq_true rfl⟩))
(.reject ⟨61, of_decide_eq_true rfl⟩))
(.reject ⟨20, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨76, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨114, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨113, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨115, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨175, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨580, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨582, of_decide_eq_true rfl⟩)
(.split ⟨288, of_decide_eq_true rfl⟩
(.reject ⟨583, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.reject ⟨584, of_decide_eq_true rfl⟩)
(.split ⟨298, of_decide_eq_true rfl⟩
(.reject ⟨585, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨604, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨1031, of_decide_eq_true rfl⟩)
(.split ⟨207, of_decide_eq_true rfl⟩
(.reject ⟨1033, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1146, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨195, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨587, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨74, of_decide_eq_true rfl⟩)
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨222, of_decide_eq_true rfl⟩
(.reject ⟨87, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨161, of_decide_eq_true rfl⟩
(.split ⟨183, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.accept ⟨247, of_decide_eq_true rfl⟩)
(.reject ⟨1150, of_decide_eq_true rfl⟩))
(.reject ⟨988, of_decide_eq_true rfl⟩))
(.reject ⟨901, of_decide_eq_true rfl⟩))
(.reject ⟨829, of_decide_eq_true rfl⟩))
(.reject ⟨522, of_decide_eq_true rfl⟩))
(.reject ⟨475, of_decide_eq_true rfl⟩))
(.reject ⟨174, of_decide_eq_true rfl⟩)))
(.reject ⟨75, of_decide_eq_true rfl⟩))))
(.reject ⟨716, of_decide_eq_true rfl⟩))
(.reject ⟨654, of_decide_eq_true rfl⟩))
(.reject ⟨639, of_decide_eq_true rfl⟩))
(.reject ⟨628, of_decide_eq_true rfl⟩))
(.reject ⟨698, of_decide_eq_true rfl⟩)))
(.reject ⟨571, of_decide_eq_true rfl⟩))
(.reject ⟨526, of_decide_eq_true rfl⟩))
(.reject ⟨530, of_decide_eq_true rfl⟩))
(.reject ⟨367, of_decide_eq_true rfl⟩))
(.reject ⟨27, of_decide_eq_true rfl⟩))
(.reject ⟨441, of_decide_eq_true rfl⟩))
(.reject ⟨73, of_decide_eq_true rfl⟩))
(.reject ⟨545, of_decide_eq_true rfl⟩))
(.split ⟨100, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨55, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.accept ⟨248, of_decide_eq_true rfl⟩)))
(.reject ⟨51, of_decide_eq_true rfl⟩))))))))))))))))))))
(.reject ⟨265, of_decide_eq_true rfl⟩))))))))))))))))))))))))))))))))))))))))))
(.reject ⟨131, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨485, of_decide_eq_true rfl⟩))))))))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked387 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140558345338617856 0 cert387 = true := by
  decide +kernel
/-- The coverage subtree at node 331; `checked331` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert331 : Certificate 304 249 1790 := .split ⟨43, of_decide_eq_true rfl⟩ cert332 cert387
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked331 : Certificate.checkMask projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 0 cert331 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 0 1019574800933897113360971414495108614274458317205346938625688243685876664140558345338617856 8796093022208 ⟨43, of_decide_eq_true rfl⟩ cert332 cert387 (by decide +kernel) checked332 checked387
/-- The coverage subtree at node 329; `checked329` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert329 : Certificate 304 249 1790 := .split ⟨224, of_decide_eq_true rfl⟩ cert330 cert331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked329 : Certificate.checkMask projection candidates clauses 1019574800933897113360944454548441463634663650190259918995014606541454123568068445635346432 0 cert329 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360944454548441463634663650190259918995014606541454123568068445635346432 0 1019574800933897113360971414495108614274458317205346938625688243685876664140549549245595648 26959946667150639794667015087019630673637144422540572481103610249216 ⟨224, of_decide_eq_true rfl⟩ cert330 cert331 (by decide +kernel) checked330 checked331
/-- The coverage subtree at node 327; `checked327` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert327 : Certificate 304 249 1790 := .split ⟨211, of_decide_eq_true rfl⟩ cert328 cert329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked327 : Certificate.checkMask projection candidates clauses 1019574800933897113360944451257432348992251565880321553880313596575982392300908718938128384 0 cert327 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897113360944451257432348992251565880321553880313596575982392300908718938128384 0 1019574800933897113360944454548441463634663650190259918995014606541454123568068445635346432 3291009114642412084309938365114701009965471731267159726697218048 ⟨211, of_decide_eq_true rfl⟩ cert328 cert329 (by decide +kernel) checked328 checked329
/-- The coverage subtree at node 325; `checked325` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert325 : Certificate 304 249 1790 := .split ⟨244, of_decide_eq_true rfl⟩ cert326 cert327
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked325 : Certificate.checkMask projection candidates clauses 1019574800933897085091391414803283075659491553993625300640571246566079062355209498256211968 0 cert325 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897085091391414803283075659491553993625300640571246566079062355209498256211968 0 1019574800933897113360944451257432348992251565880321553880313596575982392300908718938128384 28269553036454149273332760011886696253239742350009903329945699220681916416 ⟨244, of_decide_eq_true rfl⟩ cert326 cert327 (by decide +kernel) checked326 checked327
/-- The coverage subtree at node 323; `checked323` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert323 : Certificate 304 249 1790 := .split ⟨209, of_decide_eq_true rfl⟩ cert324 cert325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked323 : Certificate.checkMask projection candidates clauses 1019574800933897085091391413980530796998888532916140709361895994074711129538419566581907456 0 cert323 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897085091391413980530796998888532916140709361895994074711129538419566581907456 0 1019574800933897085091391414803283075659491553993625300640571246566079062355209498256211968 822752278660603021077484591278675252491367932816789931674304512 ⟨209, of_decide_eq_true rfl⟩ cert324 cert325 (by decide +kernel) checked324 checked325
/-- The coverage subtree at node 321; `checked321` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert321 : Certificate 304 249 1790 := .split ⟨163, of_decide_eq_true rfl⟩ cert322 cert323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked321 : Certificate.checkMask projection candidates clauses 1019574800933897085091391413980530796998876840903042062138550364596049399274262319121563648 0 cert321 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897085091391413980530796998876840903042062138550364596049399274262319121563648 0 1019574800933897085091391413980530796998888532916140709361895994074711129538419566581907456 11692013098647223345629478661730264157247460343808 ⟨163, of_decide_eq_true rfl⟩ cert322 cert323 (by decide +kernel) checked322 checked323
/-- The coverage subtree at node 319; `checked319` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert319 : Certificate 304 249 1790 := .split ⟨147, of_decide_eq_true rfl⟩ cert320 cert321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked319 : Certificate.checkMask projection candidates clauses 1019574800933897085091391413980530796998876840724636100550305379463763653093075427073720320 0 cert319 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1019574800933897085091391413980530796998876840724636100550305379463763653093075427073720320 0 1019574800933897085091391413980530796998876840903042062138550364596049399274262319121563648 178405961588244985132285746181186892047843328 ⟨147, of_decide_eq_true rfl⟩ cert320 cert321 (by decide +kernel) checked320 checked321
/-- The coverage subtree at node 317; `checked317` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert317 : Certificate 304 249 1790 := .split ⟨289, of_decide_eq_true rfl⟩ cert318 cert319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked317 : Certificate.checkMask projection candidates clauses 1018580154461077511807080649484237155318675928423041405115424451509977334099050360322654208 0 cert317 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1018580154461077511807080649484237155318675928423041405115424451509977334099050360322654208 0 1019574800933897085091391413980530796998876840724636100550305379463763653093075427073720320 994646472819573284310764496293641680200912301594695434880927953786318994025066751066112 ⟨289, of_decide_eq_true rfl⟩ cert318 cert319 (by decide +kernel) checked318 checked319
/-- The coverage subtree at node 315; `checked315` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert315 : Certificate 304 249 1790 := .split ⟨299, of_decide_eq_true rfl⟩ cert316 cert317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked315 : Certificate.checkMask projection candidates clauses 62166293834468672857805279548074792941731590073279797354226832786684217382007230955520 0 cert315 = true := by
  exact Certificate.checkMask_split projection candidates clauses 62166293834468672857805279548074792941731590073279797354226832786684217382007230955520 0 1018580154461077511807080649484237155318675928423041405115424451509977334099050360322654208 1018517988167243043134222844204689080525734196832968125318070224677190649881668353091698688 ⟨299, of_decide_eq_true rfl⟩ cert316 cert317 (by decide +kernel) checked316 checked317
/-- The coverage subtree at node 313; `checked313` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert313 : Certificate 304 249 1790 := .split ⟨38, of_decide_eq_true rfl⟩ cert314 cert315
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked313 : Certificate.checkMask projection candidates clauses 62166293834468672857805279548074792941731590073279797354226832786684217381732353048576 0 cert313 = true := by
  exact Certificate.checkMask_split projection candidates clauses 62166293834468672857805279548074792941731590073279797354226832786684217381732353048576 0 62166293834468672857805279548074792941731590073279797354226832786684217382007230955520 274877906944 ⟨38, of_decide_eq_true rfl⟩ cert314 cert315 (by decide +kernel) checked314 checked315
/-- The coverage subtree at node 311; `checked311` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert311 : Certificate 304 249 1790 := .split ⟨285, of_decide_eq_true rfl⟩ cert312 cert313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked311 : Certificate.checkMask projection candidates clauses 889283245342588382498529722187929174571223611332674168835675039280255165681106944 0 cert311 = true := by
  exact Certificate.checkMask_split projection candidates clauses 889283245342588382498529722187929174571223611332674168835675039280255165681106944 0 62166293834468672857805279548074792941731590073279797354226832786684217381732353048576 62165404551223330269422781018352605012557018849668464680057997111644937126566671941632 ⟨285, of_decide_eq_true rfl⟩ cert312 cert313 (by decide +kernel) checked312 checked313
/-- The coverage subtree at node 309; `checked309` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert309 : Certificate 304 249 1790 := .split ⟨146, of_decide_eq_true rfl⟩ cert310 cert311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked309 : Certificate.checkMask projection candidates clauses 889283245342588382498529722187929174482020630538551676269532166189661719657185280 0 cert309 = true := by
  exact Certificate.checkMask_split projection candidates clauses 889283245342588382498529722187929174482020630538551676269532166189661719657185280 0 889283245342588382498529722187929174571223611332674168835675039280255165681106944 89202980794122492566142873090593446023921664 ⟨146, of_decide_eq_true rfl⟩ cert310 cert311 (by decide +kernel) checked310 checked311
/-- The coverage subtree at node 307; `checked307` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert307 : Certificate 304 249 1790 := .split ⟨143, of_decide_eq_true rfl⟩ cert308 cert309
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked307 : Certificate.checkMask projection candidates clauses 889283245342588382498529722187929174470870257939286364698764307053337538904195072 0 cert307 = true := by
  exact Certificate.checkMask_split projection candidates clauses 889283245342588382498529722187929174470870257939286364698764307053337538904195072 0 889283245342588382498529722187929174482020630538551676269532166189661719657185280 11150372599265311570767859136324180752990208 ⟨143, of_decide_eq_true rfl⟩ cert308 cert309 (by decide +kernel) checked308 checked309
/-- The coverage subtree at node 305; `checked305` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert305 : Certificate 304 249 1790 := .split ⟨141, of_decide_eq_true rfl⟩ cert306 cert307
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked305 : Certificate.checkMask projection candidates clauses 889283245342588382498529722187929174468082664789470036806072342269256493715947520 0 cert305 = true := by
  exact Certificate.checkMask_split projection candidates clauses 889283245342588382498529722187929174468082664789470036806072342269256493715947520 0 889283245342588382498529722187929174470870257939286364698764307053337538904195072 2787593149816327892691964784081045188247552 ⟨141, of_decide_eq_true rfl⟩ cert306 cert307 (by decide +kernel) checked306 checked307
/-- The coverage subtree at node 303; `checked303` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert303 : Certificate 304 249 1790 := .split ⟨265, of_decide_eq_true rfl⟩ cert304 cert305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked303 : Certificate.checkMask projection candidates clauses 829997695653082490441661377863480965647208432640662068017870059257204971340300288 0 cert303 = true := by
  exact Certificate.checkMask_split projection candidates clauses 829997695653082490441661377863480965647208432640662068017870059257204971340300288 0 889283245342588382498529722187929174468082664789470036806072342269256493715947520 59285549689505892056868344324448208820874232148807968788202283012051522375647232 ⟨265, of_decide_eq_true rfl⟩ cert304 cert305 (by decide +kernel) checked304 checked305
/-- The coverage subtree at node 301; `checked301` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert301 : Certificate 304 249 1790 := .split ⟨210, of_decide_eq_true rfl⟩ cert302 cert303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked301 : Certificate.checkMask projection candidates clauses 829997695653082488796156820542274923492239250083311563035134193623625107991691264 0 cert301 = true := by
  exact Certificate.checkMask_split projection candidates clauses 829997695653082488796156820542274923492239250083311563035134193623625107991691264 0 829997695653082490441661377863480965647208432640662068017870059257204971340300288 1645504557321206042154969182557350504982735865633579863348609024 ⟨210, of_decide_eq_true rfl⟩ cert302 cert303 (by decide +kernel) checked302 checked303
/-- The coverage subtree at node 299; `checked299` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert299 : Certificate 304 249 1790 := .split ⟨266, of_decide_eq_true rfl⟩ cert300 cert301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked299 : Certificate.checkMask projection candidates clauses 711426596274070704682420131893378505850490785785695625458729627599522063240396800 0 cert299 = true := by
  exact Certificate.checkMask_split projection candidates clauses 711426596274070704682420131893378505850490785785695625458729627599522063240396800 0 829997695653082488796156820542274923492239250083311563035134193623625107991691264 118571099379011784113736688648896417641748464297615937576404566024103044751294464 ⟨266, of_decide_eq_true rfl⟩ cert300 cert301 (by decide +kernel) checked300 checked301
/-- The coverage subtree at node 297; `checked297` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert297 : Certificate 304 249 1790 := .split ⟨78, of_decide_eq_true rfl⟩ cert298 cert299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked297 : Certificate.checkMask projection candidates clauses 711426596274070704682420131893378505850490785785695625458427396144618405946720256 0 cert297 = true := by
  exact Certificate.checkMask_split projection candidates clauses 711426596274070704682420131893378505850490785785695625458427396144618405946720256 0 711426596274070704682420131893378505850490785785695625458729627599522063240396800 302231454903657293676544 ⟨78, of_decide_eq_true rfl⟩ cert298 cert299 (by decide +kernel) checked298 checked299
/-- The coverage subtree at node 295; `checked295` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert295 : Certificate 304 249 1790 := .split ⟨267, of_decide_eq_true rfl⟩ cert296 cert297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked295 : Certificate.checkMask projection candidates clauses 474284397516047136454946754595585670566993857190463750305618264096412316444131328 0 cert295 = true := by
  exact Certificate.checkMask_split projection candidates clauses 474284397516047136454946754595585670566993857190463750305618264096412316444131328 0 711426596274070704682420131893378505850490785785695625458427396144618405946720256 237142198758023568227473377297792835283496928595231875152809132048206089502588928 ⟨267, of_decide_eq_true rfl⟩ cert296 cert297 (by decide +kernel) checked296 checked297
/-- The coverage subtree at node 293; `checked293` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert293 : Certificate 304 249 1790 := .split ⟨37, of_decide_eq_true rfl⟩ cert294 cert295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked293 : Certificate.checkMask projection candidates clauses 474284397516047136454946754595585670566993857190463750305618264096412179005177856 0 cert293 = true := by
  exact Certificate.checkMask_split projection candidates clauses 474284397516047136454946754595585670566993857190463750305618264096412179005177856 0 474284397516047136454946754595585670566993857190463750305618264096412316444131328 137438953472 ⟨37, of_decide_eq_true rfl⟩ cert294 cert295 (by decide +kernel) checked294 checked295
/-- The coverage subtree at node 1; `checked1` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert1 : Certificate 304 249 1790 := .split ⟨268, of_decide_eq_true rfl⟩ cert2 cert293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked1 : Certificate.checkMask projection candidates clauses 0 0 cert1 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 0 474284397516047136454946754595585670566993857190463750305618264096412179005177856 474284397516047136454946754595585670566993857190463750305618264096412179005177856 ⟨268, of_decide_eq_true rfl⟩ cert2 cert293 (by decide +kernel) checked2 checked293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem coverage (r : Row 304) (h : ∀ i, Satisfies (clauses i) r) :
    ∃ j, (fun i ↦ r (projection i)) = candidates j :=
  Certificate.coversMask projection candidates clauses cert1 checked1 r h
end TopologyByExample.Slices.WeakSeparation.Candidates
