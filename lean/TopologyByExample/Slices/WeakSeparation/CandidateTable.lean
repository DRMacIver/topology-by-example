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
def projection (i : Fin 15) : Fin 306 := (if i.val < 7 then (if i.val < 3 then (if i.val < 1 then ⟨269, of_decide_eq_true rfl⟩ else (if i.val < 2 then ⟨287, of_decide_eq_true rfl⟩ else ⟨147, of_decide_eq_true rfl⟩)) else (if i.val < 5 then (if i.val < 4 then ⟨148, of_decide_eq_true rfl⟩ else ⟨270, of_decide_eq_true rfl⟩) else (if i.val < 6 then ⟨43, of_decide_eq_true rfl⟩ else ⟨71, of_decide_eq_true rfl⟩))) else (if i.val < 11 then (if i.val < 9 then (if i.val < 8 then ⟨14, of_decide_eq_true rfl⟩ else ⟨155, of_decide_eq_true rfl⟩) else (if i.val < 10 then ⟨38, of_decide_eq_true rfl⟩ else ⟨233, of_decide_eq_true rfl⟩)) else (if i.val < 13 then (if i.val < 12 then ⟨108, of_decide_eq_true rfl⟩ else ⟨106, of_decide_eq_true rfl⟩) else (if i.val < 14 then ⟨235, of_decide_eq_true rfl⟩ else ⟨69, of_decide_eq_true rfl⟩))))
end
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The clauses of the encoded Boolean theory, indexed in certificate order. -/
@[expose]
noncomputable def clauses (i : Fin 1817) : List (Literal 306) := (if i.val < 908 then (if i.val < 454 then (if i.val < 227 then (if i.val < 113 then (if i.val < 56 then (if i.val < 28 then (if i.val < 14 then (if i.val < 7 then (if i.val < 3 then (if i.val < 1 then [(⟨0, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] else (if i.val < 2 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 5 then (if i.val < 4 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]) else (if i.val < 6 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 10 then (if i.val < 8 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else (if i.val < 9 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 12 then (if i.val < 11 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)]) else (if i.val < 13 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 21 then (if i.val < 17 then (if i.val < 15 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 16 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)])) else (if i.val < 19 then (if i.val < 18 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)]) else (if i.val < 20 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 24 then (if i.val < 22 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else (if i.val < 23 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])) else (if i.val < 26 then (if i.val < 25 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)]) else (if i.val < 27 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 42 then (if i.val < 35 then (if i.val < 31 then (if i.val < 29 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 30 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)])) else (if i.val < 33 then (if i.val < 32 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]) else (if i.val < 34 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 38 then (if i.val < 36 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false)] else (if i.val < 37 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])) else (if i.val < 40 then (if i.val < 39 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)]) else (if i.val < 41 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 49 then (if i.val < 45 then (if i.val < 43 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 44 then [(⟨9, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)])) else (if i.val < 47 then (if i.val < 46 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨12, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)]) else (if i.val < 48 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 52 then (if i.val < 50 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 51 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 54 then (if i.val < 53 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)]) else (if i.val < 55 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 84 then (if i.val < 70 then (if i.val < 63 then (if i.val < 59 then (if i.val < 57 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 58 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 61 then (if i.val < 60 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)]) else (if i.val < 62 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 66 then (if i.val < 64 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else (if i.val < 65 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 68 then (if i.val < 67 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)]) else (if i.val < 69 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 77 then (if i.val < 73 then (if i.val < 71 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 72 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)])) else (if i.val < 75 then (if i.val < 74 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 76 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 80 then (if i.val < 78 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else (if i.val < 79 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨20, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])) else (if i.val < 82 then (if i.val < 81 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)]) else (if i.val < 83 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 98 then (if i.val < 91 then (if i.val < 87 then (if i.val < 85 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else (if i.val < 86 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)])) else (if i.val < 89 then (if i.val < 88 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 90 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 94 then (if i.val < 92 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 93 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])) else (if i.val < 96 then (if i.val < 95 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]) else (if i.val < 97 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨222, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨222, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 105 then (if i.val < 101 then (if i.val < 99 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 100 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)])) else (if i.val < 103 then (if i.val < 102 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)]) else (if i.val < 104 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 109 then (if i.val < 107 then (if i.val < 106 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨25, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)]) else (if i.val < 108 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])) else (if i.val < 111 then (if i.val < 110 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]) else (if i.val < 112 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 170 then (if i.val < 141 then (if i.val < 127 then (if i.val < 120 then (if i.val < 116 then (if i.val < 114 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false)] else (if i.val < 115 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])) else (if i.val < 118 then (if i.val < 117 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨31, of_decide_eq_true rfl⟩, true)]) else (if i.val < 119 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 123 then (if i.val < 121 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false)] else (if i.val < 122 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨33, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 125 then (if i.val < 124 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false)] else [(⟨58, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 126 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 134 then (if i.val < 130 then (if i.val < 128 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 129 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)])) else (if i.val < 132 then (if i.val < 131 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)]) else (if i.val < 133 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false)] else [(⟨37, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 137 then (if i.val < 135 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else (if i.val < 136 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)])) else (if i.val < 139 then (if i.val < 138 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 140 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 155 then (if i.val < 148 then (if i.val < 144 then (if i.val < 142 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else (if i.val < 143 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)])) else (if i.val < 146 then (if i.val < 145 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)]) else (if i.val < 147 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 151 then (if i.val < 149 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 150 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)])) else (if i.val < 153 then (if i.val < 152 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)]) else (if i.val < 154 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 162 then (if i.val < 158 then (if i.val < 156 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else (if i.val < 157 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])) else (if i.val < 160 then (if i.val < 159 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 161 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 166 then (if i.val < 164 then (if i.val < 163 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]) else (if i.val < 165 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 168 then (if i.val < 167 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]) else (if i.val < 169 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 198 then (if i.val < 184 then (if i.val < 177 then (if i.val < 173 then (if i.val < 171 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else (if i.val < 172 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)])) else (if i.val < 175 then (if i.val < 174 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]) else (if i.val < 176 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 180 then (if i.val < 178 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 179 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])) else (if i.val < 182 then (if i.val < 181 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]) else (if i.val < 183 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 191 then (if i.val < 187 then (if i.val < 185 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else (if i.val < 186 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 189 then (if i.val < 188 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]) else (if i.val < 190 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 194 then (if i.val < 192 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 193 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 196 then (if i.val < 195 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)]) else (if i.val < 197 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 212 then (if i.val < 205 then (if i.val < 201 then (if i.val < 199 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 200 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)])) else (if i.val < 203 then (if i.val < 202 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 204 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 208 then (if i.val < 206 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 207 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 210 then (if i.val < 209 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]) else (if i.val < 211 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 219 then (if i.val < 215 then (if i.val < 213 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else (if i.val < 214 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)])) else (if i.val < 217 then (if i.val < 216 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)]) else (if i.val < 218 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 223 then (if i.val < 221 then (if i.val < 220 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)]) else (if i.val < 222 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 225 then (if i.val < 224 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)]) else (if i.val < 226 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 340 then (if i.val < 283 then (if i.val < 255 then (if i.val < 241 then (if i.val < 234 then (if i.val < 230 then (if i.val < 228 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)] else (if i.val < 229 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)])) else (if i.val < 232 then (if i.val < 231 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)]) else (if i.val < 233 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 237 then (if i.val < 235 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 236 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)])) else (if i.val < 239 then (if i.val < 238 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 240 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 248 then (if i.val < 244 then (if i.val < 242 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 243 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 246 then (if i.val < 245 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)]) else (if i.val < 247 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 251 then (if i.val < 249 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else (if i.val < 250 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)])) else (if i.val < 253 then (if i.val < 252 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)]) else (if i.val < 254 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 269 then (if i.val < 262 then (if i.val < 258 then (if i.val < 256 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else (if i.val < 257 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)])) else (if i.val < 260 then (if i.val < 259 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)]) else (if i.val < 261 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 265 then (if i.val < 263 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 264 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)])) else (if i.val < 267 then (if i.val < 266 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false)]) else (if i.val < 268 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 276 then (if i.val < 272 then (if i.val < 270 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false)] else (if i.val < 271 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false)])) else (if i.val < 274 then (if i.val < 273 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false)]) else (if i.val < 275 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 279 then (if i.val < 277 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false)] else (if i.val < 278 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])) else (if i.val < 281 then (if i.val < 280 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)]) else (if i.val < 282 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 311 then (if i.val < 297 then (if i.val < 290 then (if i.val < 286 then (if i.val < 284 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else (if i.val < 285 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, true)])) else (if i.val < 288 then (if i.val < 287 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)]) else (if i.val < 289 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 293 then (if i.val < 291 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else (if i.val < 292 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])) else (if i.val < 295 then (if i.val < 294 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]) else (if i.val < 296 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 304 then (if i.val < 300 then (if i.val < 298 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 299 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 302 then (if i.val < 301 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)]) else (if i.val < 303 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 307 then (if i.val < 305 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else (if i.val < 306 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 309 then (if i.val < 308 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]) else (if i.val < 310 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 325 then (if i.val < 318 then (if i.val < 314 then (if i.val < 312 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 313 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 316 then (if i.val < 315 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)]) else (if i.val < 317 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 321 then (if i.val < 319 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else (if i.val < 320 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 323 then (if i.val < 322 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)]) else (if i.val < 324 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 332 then (if i.val < 328 then (if i.val < 326 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 327 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])) else (if i.val < 330 then (if i.val < 329 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)]) else (if i.val < 331 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 336 then (if i.val < 334 then (if i.val < 333 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]) else (if i.val < 335 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)])) else (if i.val < 338 then (if i.val < 337 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)]) else (if i.val < 339 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 397 then (if i.val < 368 then (if i.val < 354 then (if i.val < 347 then (if i.val < 343 then (if i.val < 341 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨72, of_decide_eq_true rfl⟩, true)] else (if i.val < 342 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨63, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)])) else (if i.val < 345 then (if i.val < 344 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 346 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 350 then (if i.val < 348 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else (if i.val < 349 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, false)] else [(⟨66, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)])) else (if i.val < 352 then (if i.val < 351 then [(⟨66, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)]) else (if i.val < 353 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else [(⟨67, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 361 then (if i.val < 357 then (if i.val < 355 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 356 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨68, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)])) else (if i.val < 359 then (if i.val < 358 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)]) else (if i.val < 360 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 364 then (if i.val < 362 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 363 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)])) else (if i.val < 366 then (if i.val < 365 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 367 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 382 then (if i.val < 375 then (if i.val < 371 then (if i.val < 369 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 370 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])) else (if i.val < 373 then (if i.val < 372 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 374 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 378 then (if i.val < 376 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else (if i.val < 377 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])) else (if i.val < 380 then (if i.val < 379 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 381 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 389 then (if i.val < 385 then (if i.val < 383 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 384 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false)])) else (if i.val < 387 then (if i.val < 386 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)]) else (if i.val < 388 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 393 then (if i.val < 391 then (if i.val < 390 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)]) else (if i.val < 392 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)])) else (if i.val < 395 then (if i.val < 394 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)]) else (if i.val < 396 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 425 then (if i.val < 411 then (if i.val < 404 then (if i.val < 400 then (if i.val < 398 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else (if i.val < 399 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false)])) else (if i.val < 402 then (if i.val < 401 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)]) else (if i.val < 403 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨245, of_decide_eq_true rfl⟩, false)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 407 then (if i.val < 405 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 406 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, true)])) else (if i.val < 409 then (if i.val < 408 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)]) else (if i.val < 410 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 418 then (if i.val < 414 then (if i.val < 412 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else (if i.val < 413 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true)])) else (if i.val < 416 then (if i.val < 415 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 417 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 421 then (if i.val < 419 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 420 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false)])) else (if i.val < 423 then (if i.val < 422 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)]) else (if i.val < 424 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 439 then (if i.val < 432 then (if i.val < 428 then (if i.val < 426 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 427 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 430 then (if i.val < 429 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)]) else (if i.val < 431 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 435 then (if i.val < 433 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else (if i.val < 434 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])) else (if i.val < 437 then (if i.val < 436 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)]) else (if i.val < 438 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 446 then (if i.val < 442 then (if i.val < 440 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨245, of_decide_eq_true rfl⟩, true)] else (if i.val < 441 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨280, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨245, of_decide_eq_true rfl⟩, true)])) else (if i.val < 444 then (if i.val < 443 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 445 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 450 then (if i.val < 448 then (if i.val < 447 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)]) else (if i.val < 449 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])) else (if i.val < 452 then (if i.val < 451 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)]) else (if i.val < 453 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 681 then (if i.val < 567 then (if i.val < 510 then (if i.val < 482 then (if i.val < 468 then (if i.val < 461 then (if i.val < 457 then (if i.val < 455 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 456 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 459 then (if i.val < 458 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 460 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 464 then (if i.val < 462 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else (if i.val < 463 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)])) else (if i.val < 466 then (if i.val < 465 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)]) else (if i.val < 467 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 475 then (if i.val < 471 then (if i.val < 469 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else (if i.val < 470 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)])) else (if i.val < 473 then (if i.val < 472 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)]) else (if i.val < 474 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 478 then (if i.val < 476 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else (if i.val < 477 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)])) else (if i.val < 480 then (if i.val < 479 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, true)]) else (if i.val < 481 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 496 then (if i.val < 489 then (if i.val < 485 then (if i.val < 483 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 484 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 487 then (if i.val < 486 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 488 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 492 then (if i.val < 490 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else (if i.val < 491 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)])) else (if i.val < 494 then (if i.val < 493 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨136, of_decide_eq_true rfl⟩, true)]) else (if i.val < 495 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 503 then (if i.val < 499 then (if i.val < 497 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, true)] else (if i.val < 498 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false)])) else (if i.val < 501 then (if i.val < 500 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)]) else (if i.val < 502 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 506 then (if i.val < 504 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 505 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨125, of_decide_eq_true rfl⟩, true)])) else (if i.val < 508 then (if i.val < 507 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)]) else (if i.val < 509 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 538 then (if i.val < 524 then (if i.val < 517 then (if i.val < 513 then (if i.val < 511 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 512 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])) else (if i.val < 515 then (if i.val < 514 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)]) else (if i.val < 516 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 520 then (if i.val < 518 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 519 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨43, of_decide_eq_true rfl⟩, false)])) else (if i.val < 522 then (if i.val < 521 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)]) else (if i.val < 523 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 531 then (if i.val < 527 then (if i.val < 525 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 526 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false)])) else (if i.val < 529 then (if i.val < 528 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 530 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 534 then (if i.val < 532 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 533 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])) else (if i.val < 536 then (if i.val < 535 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] else [(⟨93, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 537 then [(⟨93, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 552 then (if i.val < 545 then (if i.val < 541 then (if i.val < 539 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else (if i.val < 540 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 543 then (if i.val < 542 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)]) else (if i.val < 544 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 548 then (if i.val < 546 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else (if i.val < 547 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])) else (if i.val < 550 then (if i.val < 549 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)]) else (if i.val < 551 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 559 then (if i.val < 555 then (if i.val < 553 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 554 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)])) else (if i.val < 557 then (if i.val < 556 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]) else (if i.val < 558 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 563 then (if i.val < 561 then (if i.val < 560 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]) else (if i.val < 562 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)])) else (if i.val < 565 then (if i.val < 564 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)]) else (if i.val < 566 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 624 then (if i.val < 595 then (if i.val < 581 then (if i.val < 574 then (if i.val < 570 then (if i.val < 568 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 569 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)])) else (if i.val < 572 then (if i.val < 571 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)]) else (if i.val < 573 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 577 then (if i.val < 575 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else (if i.val < 576 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 579 then (if i.val < 578 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]) else (if i.val < 580 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 588 then (if i.val < 584 then (if i.val < 582 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else (if i.val < 583 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)])) else (if i.val < 586 then (if i.val < 585 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)]) else (if i.val < 587 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 591 then (if i.val < 589 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 590 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 593 then (if i.val < 592 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)]) else (if i.val < 594 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 609 then (if i.val < 602 then (if i.val < 598 then (if i.val < 596 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else (if i.val < 597 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)])) else (if i.val < 600 then (if i.val < 599 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]) else (if i.val < 601 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨7, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 605 then (if i.val < 603 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨14, of_decide_eq_true rfl⟩, true)] else (if i.val < 604 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 607 then (if i.val < 606 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)]) else (if i.val < 608 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 616 then (if i.val < 612 then (if i.val < 610 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 611 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)])) else (if i.val < 614 then (if i.val < 613 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 615 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 620 then (if i.val < 618 then (if i.val < 617 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)]) else (if i.val < 619 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)])) else (if i.val < 622 then (if i.val < 621 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]) else (if i.val < 623 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 652 then (if i.val < 638 then (if i.val < 631 then (if i.val < 627 then (if i.val < 625 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else (if i.val < 626 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)])) else (if i.val < 629 then (if i.val < 628 then [(⟨112, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]) else (if i.val < 630 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 634 then (if i.val < 632 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else (if i.val < 633 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)])) else (if i.val < 636 then (if i.val < 635 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)]) else (if i.val < 637 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 645 then (if i.val < 641 then (if i.val < 639 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else (if i.val < 640 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)])) else (if i.val < 643 then (if i.val < 642 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨135, of_decide_eq_true rfl⟩, true)]) else (if i.val < 644 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 648 then (if i.val < 646 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else (if i.val < 647 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)])) else (if i.val < 650 then (if i.val < 649 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 651 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 666 then (if i.val < 659 then (if i.val < 655 then (if i.val < 653 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 654 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])) else (if i.val < 657 then (if i.val < 656 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)]) else (if i.val < 658 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 662 then (if i.val < 660 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else (if i.val < 661 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)])) else (if i.val < 664 then (if i.val < 663 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 665 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 673 then (if i.val < 669 then (if i.val < 667 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 668 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])) else (if i.val < 671 then (if i.val < 670 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false)]) else (if i.val < 672 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true), (⟨255, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 677 then (if i.val < 675 then (if i.val < 674 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)]) else (if i.val < 676 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)])) else (if i.val < 679 then (if i.val < 678 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)]) else (if i.val < 680 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 794 then (if i.val < 737 then (if i.val < 709 then (if i.val < 695 then (if i.val < 688 then (if i.val < 684 then (if i.val < 682 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else (if i.val < 683 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)])) else (if i.val < 686 then (if i.val < 685 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]) else (if i.val < 687 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 691 then (if i.val < 689 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 690 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)])) else (if i.val < 693 then (if i.val < 692 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, true)]) else (if i.val < 694 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 702 then (if i.val < 698 then (if i.val < 696 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 697 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 700 then (if i.val < 699 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]) else (if i.val < 701 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 705 then (if i.val < 703 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)] else (if i.val < 704 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 707 then (if i.val < 706 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 708 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 723 then (if i.val < 716 then (if i.val < 712 then (if i.val < 710 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else (if i.val < 711 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 714 then (if i.val < 713 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]) else (if i.val < 715 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 719 then (if i.val < 717 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else (if i.val < 718 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])) else (if i.val < 721 then (if i.val < 720 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true), (⟨117, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, false)]) else (if i.val < 722 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 730 then (if i.val < 726 then (if i.val < 724 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else (if i.val < 725 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 728 then (if i.val < 727 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)]) else (if i.val < 729 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 733 then (if i.val < 731 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 732 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])) else (if i.val < 735 then (if i.val < 734 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)]) else (if i.val < 736 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 765 then (if i.val < 751 then (if i.val < 744 then (if i.val < 740 then (if i.val < 738 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 739 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)])) else (if i.val < 742 then (if i.val < 741 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)]) else (if i.val < 743 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 747 then (if i.val < 745 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else (if i.val < 746 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨117, of_decide_eq_true rfl⟩, false)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)])) else (if i.val < 749 then (if i.val < 748 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, true), (⟨18, of_decide_eq_true rfl⟩, true)]) else (if i.val < 750 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 758 then (if i.val < 754 then (if i.val < 752 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false)] else (if i.val < 753 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)])) else (if i.val < 756 then (if i.val < 755 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 757 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 761 then (if i.val < 759 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else (if i.val < 760 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨142, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)])) else (if i.val < 763 then (if i.val < 762 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 764 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 779 then (if i.val < 772 then (if i.val < 768 then (if i.val < 766 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else (if i.val < 767 then [(⟨144, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] else [(⟨145, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)])) else (if i.val < 770 then (if i.val < 769 then [(⟨145, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)]) else (if i.val < 771 then [(⟨147, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨147, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 775 then (if i.val < 773 then [(⟨147, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] else (if i.val < 774 then [(⟨147, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨147, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)])) else (if i.val < 777 then (if i.val < 776 then [(⟨147, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] else [(⟨148, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 778 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 786 then (if i.val < 782 then (if i.val < 780 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 781 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false)] else [(⟨149, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])) else (if i.val < 784 then (if i.val < 783 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]) else (if i.val < 785 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 790 then (if i.val < 788 then (if i.val < 787 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]) else (if i.val < 789 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)])) else (if i.val < 792 then (if i.val < 791 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 793 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 851 then (if i.val < 822 then (if i.val < 808 then (if i.val < 801 then (if i.val < 797 then (if i.val < 795 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else (if i.val < 796 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)])) else (if i.val < 799 then (if i.val < 798 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 800 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 804 then (if i.val < 802 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else (if i.val < 803 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 806 then (if i.val < 805 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)]) else (if i.val < 807 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 815 then (if i.val < 811 then (if i.val < 809 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else (if i.val < 810 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])) else (if i.val < 813 then (if i.val < 812 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 814 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 818 then (if i.val < 816 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 817 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)])) else (if i.val < 820 then (if i.val < 819 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)]) else (if i.val < 821 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 836 then (if i.val < 829 then (if i.val < 825 then (if i.val < 823 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 824 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])) else (if i.val < 827 then (if i.val < 826 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 828 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 832 then (if i.val < 830 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else (if i.val < 831 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)])) else (if i.val < 834 then (if i.val < 833 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨157, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 835 then [(⟨157, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] else [(⟨157, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 843 then (if i.val < 839 then (if i.val < 837 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else (if i.val < 838 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨158, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)])) else (if i.val < 841 then (if i.val < 840 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨159, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)]) else (if i.val < 842 then [(⟨159, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨160, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 847 then (if i.val < 845 then (if i.val < 844 then [(⟨161, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else [(⟨162, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]) else (if i.val < 846 then [(⟨162, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)] else [(⟨162, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)])) else (if i.val < 849 then (if i.val < 848 then [(⟨162, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨163, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)]) else (if i.val < 850 then [(⟨164, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else [(⟨164, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 879 then (if i.val < 865 then (if i.val < 858 then (if i.val < 854 then (if i.val < 852 then [(⟨165, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else (if i.val < 853 then [(⟨165, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else [(⟨165, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)])) else (if i.val < 856 then (if i.val < 855 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] else [(⟨166, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)]) else (if i.val < 857 then [(⟨167, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, true)] else [(⟨167, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 861 then (if i.val < 859 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)] else (if i.val < 860 then [(⟨169, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else [(⟨170, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)])) else (if i.val < 863 then (if i.val < 862 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else [(⟨171, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 864 then [(⟨171, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨171, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 872 then (if i.val < 868 then (if i.val < 866 then [(⟨172, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else (if i.val < 867 then [(⟨172, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨173, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])) else (if i.val < 870 then (if i.val < 869 then [(⟨173, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)] else [(⟨174, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)]) else (if i.val < 871 then [(⟨175, of_decide_eq_true rfl⟩, false), (⟨174, of_decide_eq_true rfl⟩, true)] else [(⟨175, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 875 then (if i.val < 873 then [(⟨176, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else (if i.val < 874 then [(⟨176, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨177, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)])) else (if i.val < 877 then (if i.val < 876 then [(⟨177, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)]) else (if i.val < 878 then [(⟨178, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨180, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 893 then (if i.val < 886 then (if i.val < 882 then (if i.val < 880 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else (if i.val < 881 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨180, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])) else (if i.val < 884 then (if i.val < 883 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 885 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 889 then (if i.val < 887 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else (if i.val < 888 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)])) else (if i.val < 891 then (if i.val < 890 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)]) else (if i.val < 892 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 900 then (if i.val < 896 then (if i.val < 894 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 895 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 898 then (if i.val < 897 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨182, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]) else (if i.val < 899 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨183, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 904 then (if i.val < 902 then (if i.val < 901 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)]) else (if i.val < 903 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 906 then (if i.val < 905 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]) else (if i.val < 907 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])))))))))) else (if i.val < 1362 then (if i.val < 1135 then (if i.val < 1021 then (if i.val < 964 then (if i.val < 936 then (if i.val < 922 then (if i.val < 915 then (if i.val < 911 then (if i.val < 909 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 910 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])) else (if i.val < 913 then (if i.val < 912 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 914 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 918 then (if i.val < 916 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 917 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 920 then (if i.val < 919 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 921 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 929 then (if i.val < 925 then (if i.val < 923 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 924 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false)])) else (if i.val < 927 then (if i.val < 926 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)]) else (if i.val < 928 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 932 then (if i.val < 930 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else (if i.val < 931 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨286, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨245, of_decide_eq_true rfl⟩, true)])) else (if i.val < 934 then (if i.val < 933 then [(⟨296, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨224, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)]) else (if i.val < 935 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 950 then (if i.val < 943 then (if i.val < 939 then (if i.val < 937 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else (if i.val < 938 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)])) else (if i.val < 941 then (if i.val < 940 then [(⟨186, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨186, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]) else (if i.val < 942 then [(⟨186, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 946 then (if i.val < 944 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] else (if i.val < 945 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)])) else (if i.val < 948 then (if i.val < 947 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)]) else (if i.val < 949 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 957 then (if i.val < 953 then (if i.val < 951 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else (if i.val < 952 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)])) else (if i.val < 955 then (if i.val < 954 then [(⟨121, of_decide_eq_true rfl⟩, true), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨125, of_decide_eq_true rfl⟩, true), (⟨10, of_decide_eq_true rfl⟩, true)]) else (if i.val < 956 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨235, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 960 then (if i.val < 958 then [(⟨232, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)] else (if i.val < 959 then [(⟨265, of_decide_eq_true rfl⟩, true), (⟨185, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)])) else (if i.val < 962 then (if i.val < 961 then [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 963 then [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨201, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 992 then (if i.val < 978 then (if i.val < 971 then (if i.val < 967 then (if i.val < 965 then [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨201, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 966 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨189, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)])) else (if i.val < 969 then (if i.val < 968 then [(⟨191, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else [(⟨192, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)]) else (if i.val < 970 then [(⟨193, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 974 then (if i.val < 972 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 973 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 976 then (if i.val < 975 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨302, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)]) else (if i.val < 977 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 985 then (if i.val < 981 then (if i.val < 979 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 980 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)])) else (if i.val < 983 then (if i.val < 982 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 984 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 988 then (if i.val < 986 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 987 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)])) else (if i.val < 990 then (if i.val < 989 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 991 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1006 then (if i.val < 999 then (if i.val < 995 then (if i.val < 993 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 994 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)])) else (if i.val < 997 then (if i.val < 996 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 998 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1002 then (if i.val < 1000 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else (if i.val < 1001 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1004 then (if i.val < 1003 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1005 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1013 then (if i.val < 1009 then (if i.val < 1007 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 1008 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1011 then (if i.val < 1010 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1012 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1017 then (if i.val < 1015 then (if i.val < 1014 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true), (⟨282, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1016 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true), (⟨282, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1019 then (if i.val < 1018 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1020 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1078 then (if i.val < 1049 then (if i.val < 1035 then (if i.val < 1028 then (if i.val < 1024 then (if i.val < 1022 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else (if i.val < 1023 then [(⟨202, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨202, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1026 then (if i.val < 1025 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1027 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1031 then (if i.val < 1029 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 1030 then [(⟨204, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨204, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1033 then (if i.val < 1032 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)] else [(⟨205, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1034 then [(⟨205, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] else [(⟨205, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1042 then (if i.val < 1038 then (if i.val < 1036 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 1037 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨207, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1040 then (if i.val < 1039 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨207, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1041 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨207, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1045 then (if i.val < 1043 then [(⟨208, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else (if i.val < 1044 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨211, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1047 then (if i.val < 1046 then [(⟨211, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨212, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1048 then [(⟨213, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨213, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1063 then (if i.val < 1056 then (if i.val < 1052 then (if i.val < 1050 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 1051 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨214, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1054 then (if i.val < 1053 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨215, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1055 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false)] else [(⟨215, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1059 then (if i.val < 1057 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 1058 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1061 then (if i.val < 1060 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1062 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1070 then (if i.val < 1066 then (if i.val < 1064 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else (if i.val < 1065 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨218, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1068 then (if i.val < 1067 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨218, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1069 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)] else [(⟨218, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1074 then (if i.val < 1072 then (if i.val < 1071 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1073 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1076 then (if i.val < 1075 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1077 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1106 then (if i.val < 1092 then (if i.val < 1085 then (if i.val < 1081 then (if i.val < 1079 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1080 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1083 then (if i.val < 1082 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1084 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1088 then (if i.val < 1086 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else (if i.val < 1087 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1090 then (if i.val < 1089 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1091 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1099 then (if i.val < 1095 then (if i.val < 1093 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else (if i.val < 1094 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1097 then (if i.val < 1096 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨220, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1098 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨220, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1102 then (if i.val < 1100 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)] else (if i.val < 1101 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨221, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1104 then (if i.val < 1103 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1105 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1120 then (if i.val < 1113 then (if i.val < 1109 then (if i.val < 1107 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 1108 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1111 then (if i.val < 1110 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1112 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨121, of_decide_eq_true rfl⟩, false)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1116 then (if i.val < 1114 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)] else (if i.val < 1115 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1118 then (if i.val < 1117 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1119 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1127 then (if i.val < 1123 then (if i.val < 1121 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else (if i.val < 1122 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1125 then (if i.val < 1124 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1126 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1131 then (if i.val < 1129 then (if i.val < 1128 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1130 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1133 then (if i.val < 1132 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1134 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1248 then (if i.val < 1191 then (if i.val < 1163 then (if i.val < 1149 then (if i.val < 1142 then (if i.val < 1138 then (if i.val < 1136 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else (if i.val < 1137 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1140 then (if i.val < 1139 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1141 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1145 then (if i.val < 1143 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 1144 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨31, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1147 then (if i.val < 1146 then [(⟨226, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨226, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨135, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1148 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1156 then (if i.val < 1152 then (if i.val < 1150 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 1151 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1154 then (if i.val < 1153 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨231, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1155 then [(⟨231, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1159 then (if i.val < 1157 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 1158 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1161 then (if i.val < 1160 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1162 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1177 then (if i.val < 1170 then (if i.val < 1166 then (if i.val < 1164 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else (if i.val < 1165 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1168 then (if i.val < 1167 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1169 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1173 then (if i.val < 1171 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 1172 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨233, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1175 then (if i.val < 1174 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨233, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1176 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨233, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1184 then (if i.val < 1180 then (if i.val < 1178 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else (if i.val < 1179 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨234, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1182 then (if i.val < 1181 then [(⟨234, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨125, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1183 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1187 then (if i.val < 1185 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] else (if i.val < 1186 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨236, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1189 then (if i.val < 1188 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1190 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1219 then (if i.val < 1205 then (if i.val < 1198 then (if i.val < 1194 then (if i.val < 1192 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 1193 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1196 then (if i.val < 1195 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1197 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1201 then (if i.val < 1199 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false)] else (if i.val < 1200 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1203 then (if i.val < 1202 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1204 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1212 then (if i.val < 1208 then (if i.val < 1206 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else (if i.val < 1207 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨239, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1210 then (if i.val < 1209 then [(⟨239, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else [(⟨240, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1211 then [(⟨240, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else [(⟨241, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1215 then (if i.val < 1213 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else (if i.val < 1214 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1217 then (if i.val < 1216 then [(⟨244, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else [(⟨244, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1218 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1233 then (if i.val < 1226 then (if i.val < 1222 then (if i.val < 1220 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else (if i.val < 1221 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1224 then (if i.val < 1223 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1225 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1229 then (if i.val < 1227 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)] else (if i.val < 1228 then [(⟨259, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨259, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1231 then (if i.val < 1230 then [(⟨259, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨259, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1232 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨246, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1240 then (if i.val < 1236 then (if i.val < 1234 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else (if i.val < 1235 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨246, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1238 then (if i.val < 1237 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨246, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1239 then [(⟨247, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨247, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1244 then (if i.val < 1242 then (if i.val < 1241 then [(⟨247, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨247, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1243 then [(⟨248, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨248, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1246 then (if i.val < 1245 then [(⟨248, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨248, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1247 then [(⟨249, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨249, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1305 then (if i.val < 1276 then (if i.val < 1262 then (if i.val < 1255 then (if i.val < 1251 then (if i.val < 1249 then [(⟨249, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 1250 then [(⟨250, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨251, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1253 then (if i.val < 1252 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] else [(⟨252, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1254 then [(⟨253, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true)] else [(⟨253, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1258 then (if i.val < 1256 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1257 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨279, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1260 then (if i.val < 1259 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1261 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨255, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1269 then (if i.val < 1265 then (if i.val < 1263 then [(⟨256, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 1264 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1267 then (if i.val < 1266 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1268 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1272 then (if i.val < 1270 then [(⟨258, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else (if i.val < 1271 then [(⟨259, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨259, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1274 then (if i.val < 1273 then [(⟨260, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1275 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1290 then (if i.val < 1283 then (if i.val < 1279 then (if i.val < 1277 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 1278 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1281 then (if i.val < 1280 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨264, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1282 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1286 then (if i.val < 1284 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 1285 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1288 then (if i.val < 1287 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1289 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1297 then (if i.val < 1293 then (if i.val < 1291 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else (if i.val < 1292 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1295 then (if i.val < 1294 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1296 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1301 then (if i.val < 1299 then (if i.val < 1298 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1300 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1303 then (if i.val < 1302 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1304 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1333 then (if i.val < 1319 then (if i.val < 1312 then (if i.val < 1308 then (if i.val < 1306 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1307 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1310 then (if i.val < 1309 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1311 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1315 then (if i.val < 1313 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else (if i.val < 1314 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1317 then (if i.val < 1316 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1318 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1326 then (if i.val < 1322 then (if i.val < 1320 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else (if i.val < 1321 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1324 then (if i.val < 1323 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1325 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1329 then (if i.val < 1327 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 1328 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1331 then (if i.val < 1330 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1332 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1347 then (if i.val < 1340 then (if i.val < 1336 then (if i.val < 1334 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else (if i.val < 1335 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1338 then (if i.val < 1337 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1339 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1343 then (if i.val < 1341 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else (if i.val < 1342 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1345 then (if i.val < 1344 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1346 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1354 then (if i.val < 1350 then (if i.val < 1348 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 1349 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1352 then (if i.val < 1351 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1353 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1358 then (if i.val < 1356 then (if i.val < 1355 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1357 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1360 then (if i.val < 1359 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1361 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨272, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 1589 then (if i.val < 1475 then (if i.val < 1418 then (if i.val < 1390 then (if i.val < 1376 then (if i.val < 1369 then (if i.val < 1365 then (if i.val < 1363 then [(⟨272, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 1364 then [(⟨272, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨271, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1367 then (if i.val < 1366 then [(⟨271, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨271, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1368 then [(⟨273, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1372 then (if i.val < 1370 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else (if i.val < 1371 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1374 then (if i.val < 1373 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1375 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1383 then (if i.val < 1379 then (if i.val < 1377 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else (if i.val < 1378 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1381 then (if i.val < 1380 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1382 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1386 then (if i.val < 1384 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else (if i.val < 1385 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1388 then (if i.val < 1387 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1389 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1404 then (if i.val < 1397 then (if i.val < 1393 then (if i.val < 1391 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)] else (if i.val < 1392 then [(⟨281, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨281, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1395 then (if i.val < 1394 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1396 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1400 then (if i.val < 1398 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 1399 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1402 then (if i.val < 1401 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1403 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1411 then (if i.val < 1407 then (if i.val < 1405 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else (if i.val < 1406 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1409 then (if i.val < 1408 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨283, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1410 then [(⟨283, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨284, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1414 then (if i.val < 1412 then [(⟨284, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else (if i.val < 1413 then [(⟨285, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else [(⟨285, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1416 then (if i.val < 1415 then [(⟨286, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨287, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1417 then [(⟨288, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨288, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1446 then (if i.val < 1432 then (if i.val < 1425 then (if i.val < 1421 then (if i.val < 1419 then [(⟨288, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 1420 then [(⟨288, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨288, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1423 then (if i.val < 1422 then [(⟨288, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨289, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1424 then [(⟨290, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨290, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1428 then (if i.val < 1426 then [(⟨290, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else (if i.val < 1427 then [(⟨291, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨293, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1430 then (if i.val < 1429 then [(⟨294, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨295, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1431 then [(⟨295, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨296, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1439 then (if i.val < 1435 then (if i.val < 1433 then [(⟨296, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 1434 then [(⟨296, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨296, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1437 then (if i.val < 1436 then [(⟨296, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨296, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1438 then [(⟨296, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨296, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1442 then (if i.val < 1440 then [(⟨296, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else (if i.val < 1441 then [(⟨296, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨297, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1444 then (if i.val < 1443 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)] else [(⟨298, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1445 then [(⟨298, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1460 then (if i.val < 1453 then (if i.val < 1449 then (if i.val < 1447 then [(⟨300, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else (if i.val < 1448 then [(⟨300, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else [(⟨301, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1451 then (if i.val < 1450 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1452 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨302, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1456 then (if i.val < 1454 then [(⟨302, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else (if i.val < 1455 then [(⟨302, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨302, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1458 then (if i.val < 1457 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨302, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1459 then [(⟨302, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1467 then (if i.val < 1463 then (if i.val < 1461 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 1462 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨302, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1465 then (if i.val < 1464 then [(⟨302, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨302, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1466 then [(⟨302, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨303, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1471 then (if i.val < 1469 then (if i.val < 1468 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1470 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1473 then (if i.val < 1472 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1474 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1532 then (if i.val < 1503 then (if i.val < 1489 then (if i.val < 1482 then (if i.val < 1478 then (if i.val < 1476 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else (if i.val < 1477 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1480 then (if i.val < 1479 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1481 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1485 then (if i.val < 1483 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else (if i.val < 1484 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1487 then (if i.val < 1486 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1488 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1496 then (if i.val < 1492 then (if i.val < 1490 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else (if i.val < 1491 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1494 then (if i.val < 1493 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1495 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1499 then (if i.val < 1497 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else (if i.val < 1498 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1501 then (if i.val < 1500 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1502 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1517 then (if i.val < 1510 then (if i.val < 1506 then (if i.val < 1504 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else (if i.val < 1505 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1508 then (if i.val < 1507 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1509 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1513 then (if i.val < 1511 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 1512 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1515 then (if i.val < 1514 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1516 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1524 then (if i.val < 1520 then (if i.val < 1518 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else (if i.val < 1519 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1522 then (if i.val < 1521 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1523 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1528 then (if i.val < 1526 then (if i.val < 1525 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1527 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1530 then (if i.val < 1529 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1531 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1560 then (if i.val < 1546 then (if i.val < 1539 then (if i.val < 1535 then (if i.val < 1533 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 1534 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1537 then (if i.val < 1536 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1538 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1542 then (if i.val < 1540 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else (if i.val < 1541 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1544 then (if i.val < 1543 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1545 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1553 then (if i.val < 1549 then (if i.val < 1547 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else (if i.val < 1548 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1551 then (if i.val < 1550 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1552 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1556 then (if i.val < 1554 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else (if i.val < 1555 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1558 then (if i.val < 1557 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1559 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1574 then (if i.val < 1567 then (if i.val < 1563 then (if i.val < 1561 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 1562 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1565 then (if i.val < 1564 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1566 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1570 then (if i.val < 1568 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else (if i.val < 1569 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1572 then (if i.val < 1571 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1573 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1581 then (if i.val < 1577 then (if i.val < 1575 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else (if i.val < 1576 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1579 then (if i.val < 1578 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1580 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1585 then (if i.val < 1583 then (if i.val < 1582 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1584 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1587 then (if i.val < 1586 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1588 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1703 then (if i.val < 1646 then (if i.val < 1617 then (if i.val < 1603 then (if i.val < 1596 then (if i.val < 1592 then (if i.val < 1590 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else (if i.val < 1591 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1594 then (if i.val < 1593 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1595 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1599 then (if i.val < 1597 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else (if i.val < 1598 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1601 then (if i.val < 1600 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1602 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1610 then (if i.val < 1606 then (if i.val < 1604 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)] else (if i.val < 1605 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1608 then (if i.val < 1607 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1609 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1613 then (if i.val < 1611 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)] else (if i.val < 1612 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1615 then (if i.val < 1614 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1616 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1631 then (if i.val < 1624 then (if i.val < 1620 then (if i.val < 1618 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 1619 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1622 then (if i.val < 1621 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1623 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1627 then (if i.val < 1625 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)] else (if i.val < 1626 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1629 then (if i.val < 1628 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1630 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1638 then (if i.val < 1634 then (if i.val < 1632 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else (if i.val < 1633 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1636 then (if i.val < 1635 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1637 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1642 then (if i.val < 1640 then (if i.val < 1639 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1641 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1644 then (if i.val < 1643 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1645 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1674 then (if i.val < 1660 then (if i.val < 1653 then (if i.val < 1649 then (if i.val < 1647 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else (if i.val < 1648 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1651 then (if i.val < 1650 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1652 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1656 then (if i.val < 1654 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 1655 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1658 then (if i.val < 1657 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1659 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1667 then (if i.val < 1663 then (if i.val < 1661 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else (if i.val < 1662 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1665 then (if i.val < 1664 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1666 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1670 then (if i.val < 1668 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else (if i.val < 1669 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1672 then (if i.val < 1671 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1673 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1688 then (if i.val < 1681 then (if i.val < 1677 then (if i.val < 1675 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)] else (if i.val < 1676 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1679 then (if i.val < 1678 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1680 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1684 then (if i.val < 1682 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else (if i.val < 1683 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1686 then (if i.val < 1685 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1687 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1695 then (if i.val < 1691 then (if i.val < 1689 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)] else (if i.val < 1690 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1693 then (if i.val < 1692 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1694 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1699 then (if i.val < 1697 then (if i.val < 1696 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1698 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1701 then (if i.val < 1700 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1702 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1760 then (if i.val < 1731 then (if i.val < 1717 then (if i.val < 1710 then (if i.val < 1706 then (if i.val < 1704 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else (if i.val < 1705 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1708 then (if i.val < 1707 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1709 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1713 then (if i.val < 1711 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)] else (if i.val < 1712 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1715 then (if i.val < 1714 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1716 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1724 then (if i.val < 1720 then (if i.val < 1718 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 1719 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1722 then (if i.val < 1721 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1723 then [(⟨106, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1727 then (if i.val < 1725 then [(⟨232, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else (if i.val < 1726 then [(⟨152, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1729 then (if i.val < 1728 then [(⟨270, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1730 then [(⟨237, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1745 then (if i.val < 1738 then (if i.val < 1734 then (if i.val < 1732 then [(⟨234, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else (if i.val < 1733 then [(⟨296, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1736 then (if i.val < 1735 then [(⟨269, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨289, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1737 then [(⟨219, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1741 then (if i.val < 1739 then [(⟨187, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else (if i.val < 1740 then [(⟨47, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1743 then (if i.val < 1742 then [(⟨50, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1744 then [(⟨156, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨170, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1752 then (if i.val < 1748 then (if i.val < 1746 then [(⟨277, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else (if i.val < 1747 then [(⟨279, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨302, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1750 then (if i.val < 1749 then [(⟨151, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1751 then [(⟨83, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1756 then (if i.val < 1754 then (if i.val < 1753 then [(⟨230, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨206, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1755 then [(⟨172, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨239, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1758 then (if i.val < 1757 then [(⟨199, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1759 then [(⟨135, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1788 then (if i.val < 1774 then (if i.val < 1767 then (if i.val < 1763 then (if i.val < 1761 then [(⟨257, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else (if i.val < 1762 then [(⟨278, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1765 then (if i.val < 1764 then [(⟨222, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1766 then [(⟨224, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1770 then (if i.val < 1768 then [(⟨128, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else (if i.val < 1769 then [(⟨14, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1772 then (if i.val < 1771 then [(⟨106, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1773 then [(⟨232, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1781 then (if i.val < 1777 then (if i.val < 1775 then [(⟨181, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 1776 then [(⟨270, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1779 then (if i.val < 1778 then [(⟨237, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1780 then [(⟨234, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨296, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1784 then (if i.val < 1782 then [(⟨268, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 1783 then [(⟨269, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨289, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1786 then (if i.val < 1785 then [(⟨219, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1787 then [(⟨187, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1802 then (if i.val < 1795 then (if i.val < 1791 then (if i.val < 1789 then [(⟨203, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 1790 then [(⟨50, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1793 then (if i.val < 1792 then [(⟨156, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨170, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1794 then [(⟨277, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1798 then (if i.val < 1796 then [(⟨302, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 1797 then [(⟨151, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1800 then (if i.val < 1799 then [(⟨83, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1801 then [(⟨230, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨206, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1809 then (if i.val < 1805 then (if i.val < 1803 then [(⟨172, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 1804 then [(⟨239, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1807 then (if i.val < 1806 then [(⟨74, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1808 then [(⟨282, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1813 then (if i.val < 1811 then (if i.val < 1810 then [(⟨278, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1812 then [(⟨222, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1815 then (if i.val < 1814 then [(⟨7, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1816 then [(⟨14, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, true)])))))))))))
/-- The coverage subtree at node 33; `checked33` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert33 : Certificate 306 249 1817 := (.reject ⟨958, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked33 : Certificate.checkMask projection candidates clauses 0 1956424524961793856029531372135589035548228187721799639256423005622225634737520736 cert33 = true := by
  decide +kernel
/-- The coverage subtree at node 45; `checked45` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert45 : Certificate 306 249 1817 := (.reject ⟨1726, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked45 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651909875269632 32593590679202036776507438910532231666816832207812379116669949734547960019683732449411465312 cert45 = true := by
  decide +kernel
/-- The coverage subtree at node 47; `checked47` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert47 : Certificate 306 249 1817 := (.reject ⟨1774, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked47 : Certificate.checkMask projection candidates clauses 32592575621351777380295131014550050625863351606363423477645352058479994672013039208809627648 65186166300553814156802569925082282243640326506467359126848196924218060815897119748345823328 cert47 = true := by
  decide +kernel
/-- The coverage subtree at node 85; `checked85` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert85 : Certificate 306 249 1817 := (.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨748, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨75, of_decide_eq_true rfl⟩)
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨162, of_decide_eq_true rfl⟩
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨207, of_decide_eq_true rfl⟩
(.split ⟨225, of_decide_eq_true rfl⟩
(.split ⟨240, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨189, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨0, of_decide_eq_true rfl⟩)
(.accept ⟨5, of_decide_eq_true rfl⟩))
(.reject ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨1, of_decide_eq_true rfl⟩)
(.accept ⟨6, of_decide_eq_true rfl⟩))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩)))
(.reject ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨1033, of_decide_eq_true rfl⟩))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨618, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1172, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1173, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨767, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1174, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1175, of_decide_eq_true rfl⟩)
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨2, of_decide_eq_true rfl⟩)
(.accept ⟨7, of_decide_eq_true rfl⟩))
(.reject ⟨1033, of_decide_eq_true rfl⟩))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨617, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨3, of_decide_eq_true rfl⟩)
(.accept ⟨8, of_decide_eq_true rfl⟩))))
(.reject ⟨1446, of_decide_eq_true rfl⟩))))))
(.reject ⟨268, of_decide_eq_true rfl⟩))))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨816, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨817, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨10, of_decide_eq_true rfl⟩)
(.accept ⟨15, of_decide_eq_true rfl⟩))
(.reject ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨11, of_decide_eq_true rfl⟩)
(.accept ⟨16, of_decide_eq_true rfl⟩))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩)))
(.reject ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨1033, of_decide_eq_true rfl⟩))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨618, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1172, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1173, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨767, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1174, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1175, of_decide_eq_true rfl⟩)
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨12, of_decide_eq_true rfl⟩)
(.accept ⟨17, of_decide_eq_true rfl⟩))
(.reject ⟨1033, of_decide_eq_true rfl⟩))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨617, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨13, of_decide_eq_true rfl⟩)
(.accept ⟨18, of_decide_eq_true rfl⟩))))
(.reject ⟨1446, of_decide_eq_true rfl⟩))))))
(.reject ⟨268, of_decide_eq_true rfl⟩))))
(.reject ⟨1433, of_decide_eq_true rfl⟩))
(.reject ⟨932, of_decide_eq_true rfl⟩)))))
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨51, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨954, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨20, of_decide_eq_true rfl⟩)
(.accept ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨1448, of_decide_eq_true rfl⟩))
(.reject ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨1033, of_decide_eq_true rfl⟩))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨1208, of_decide_eq_true rfl⟩))
(.reject ⟨618, of_decide_eq_true rfl⟩))
(.reject ⟨1175, of_decide_eq_true rfl⟩))
(.reject ⟨1057, of_decide_eq_true rfl⟩)))))))
(.reject ⟨865, of_decide_eq_true rfl⟩))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.reject ⟨817, of_decide_eq_true rfl⟩))
(.reject ⟨265, of_decide_eq_true rfl⟩))
(.reject ⟨62, of_decide_eq_true rfl⟩))
(.reject ⟨54, of_decide_eq_true rfl⟩)))
(.reject ⟨52, of_decide_eq_true rfl⟩)))
(.reject ⟨47, of_decide_eq_true rfl⟩)))
(.reject ⟨1179, of_decide_eq_true rfl⟩))
(.reject ⟨966, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨262, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨386, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨783, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨221, of_decide_eq_true rfl⟩
(.split ⟨237, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨252, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨176, of_decide_eq_true rfl⟩
(.split ⟨177, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨260, of_decide_eq_true rfl⟩
(.split ⟨264, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨23, of_decide_eq_true rfl⟩)
(.accept ⟨28, of_decide_eq_true rfl⟩))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨24, of_decide_eq_true rfl⟩)
(.accept ⟨29, of_decide_eq_true rfl⟩))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩)))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨816, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨817, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨33, of_decide_eq_true rfl⟩)
(.accept ⟨38, of_decide_eq_true rfl⟩))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨34, of_decide_eq_true rfl⟩)
(.accept ⟨39, of_decide_eq_true rfl⟩))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩)))
(.reject ⟨932, of_decide_eq_true rfl⟩)))))
(.reject ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨1033, of_decide_eq_true rfl⟩))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨618, of_decide_eq_true rfl⟩))
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1171, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1172, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1173, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨767, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1174, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1175, of_decide_eq_true rfl⟩)
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨25, of_decide_eq_true rfl⟩)
(.accept ⟨30, of_decide_eq_true rfl⟩))
(.reject ⟨1033, of_decide_eq_true rfl⟩))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨617, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨26, of_decide_eq_true rfl⟩)
(.accept ⟨31, of_decide_eq_true rfl⟩))))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨816, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨817, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨35, of_decide_eq_true rfl⟩)
(.accept ⟨40, of_decide_eq_true rfl⟩))
(.reject ⟨1033, of_decide_eq_true rfl⟩))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨617, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨36, of_decide_eq_true rfl⟩)
(.accept ⟨41, of_decide_eq_true rfl⟩))))
(.reject ⟨932, of_decide_eq_true rfl⟩)))))
(.reject ⟨1446, of_decide_eq_true rfl⟩))))))
(.reject ⟨268, of_decide_eq_true rfl⟩)))))
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨51, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨954, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨43, of_decide_eq_true rfl⟩)
(.accept ⟨44, of_decide_eq_true rfl⟩))
(.reject ⟨1448, of_decide_eq_true rfl⟩))
(.reject ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨1033, of_decide_eq_true rfl⟩))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨618, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩))
(.reject ⟨1057, of_decide_eq_true rfl⟩)))))))
(.reject ⟨865, of_decide_eq_true rfl⟩))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.reject ⟨817, of_decide_eq_true rfl⟩))
(.reject ⟨265, of_decide_eq_true rfl⟩))
(.reject ⟨62, of_decide_eq_true rfl⟩))
(.reject ⟨55, of_decide_eq_true rfl⟩))
(.reject ⟨54, of_decide_eq_true rfl⟩)))
(.reject ⟨52, of_decide_eq_true rfl⟩)))
(.reject ⟨47, of_decide_eq_true rfl⟩)))
(.reject ⟨1412, of_decide_eq_true rfl⟩))
(.reject ⟨1280, of_decide_eq_true rfl⟩))
(.reject ⟨1272, of_decide_eq_true rfl⟩))
(.reject ⟨1253, of_decide_eq_true rfl⟩))
(.reject ⟨1214, of_decide_eq_true rfl⟩))
(.reject ⟨874, of_decide_eq_true rfl⟩))
(.reject ⟨872, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨1252, of_decide_eq_true rfl⟩))
(.reject ⟨1211, of_decide_eq_true rfl⟩))
(.reject ⟨1207, of_decide_eq_true rfl⟩))
(.reject ⟨661, of_decide_eq_true rfl⟩))
(.reject ⟨1190, of_decide_eq_true rfl⟩))
(.reject ⟨1101, of_decide_eq_true rfl⟩))
(.reject ⟨33, of_decide_eq_true rfl⟩))
(.reject ⟨681, of_decide_eq_true rfl⟩))
(.reject ⟨995, of_decide_eq_true rfl⟩))
(.reject ⟨993, of_decide_eq_true rfl⟩))
(.reject ⟨878, of_decide_eq_true rfl⟩))
(.reject ⟨877, of_decide_eq_true rfl⟩))
(.reject ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨675, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))
(.reject ⟨334, of_decide_eq_true rfl⟩))
(.reject ⟨784, of_decide_eq_true rfl⟩))
(.reject ⟨132, of_decide_eq_true rfl⟩))))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨376, of_decide_eq_true rfl⟩)))))
(.reject ⟨372, of_decide_eq_true rfl⟩)))
(.reject ⟨1209, of_decide_eq_true rfl⟩))
(.reject ⟨1132, of_decide_eq_true rfl⟩))
(.reject ⟨1037, of_decide_eq_true rfl⟩))
(.reject ⟨1006, of_decide_eq_true rfl⟩))
(.reject ⟨862, of_decide_eq_true rfl⟩))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨446, of_decide_eq_true rfl⟩))
(.reject ⟨70, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨594, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨595, of_decide_eq_true rfl⟩)
(.split ⟨290, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨293, of_decide_eq_true rfl⟩
(.reject ⟨597, of_decide_eq_true rfl⟩)
(.split ⟨300, of_decide_eq_true rfl⟩
(.reject ⟨598, of_decide_eq_true rfl⟩)
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨617, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.reject ⟨618, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1051, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1172, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1173, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨767, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨189, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨162, of_decide_eq_true rfl⟩
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨4, of_decide_eq_true rfl⟩)
(.accept ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨1006, of_decide_eq_true rfl⟩))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨603, of_decide_eq_true rfl⟩))
(.reject ⟨52, of_decide_eq_true rfl⟩)))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.reject ⟨70, of_decide_eq_true rfl⟩))
(.reject ⟨22, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨816, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨817, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨602, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨14, of_decide_eq_true rfl⟩)
(.accept ⟨19, of_decide_eq_true rfl⟩)))
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨51, of_decide_eq_true rfl⟩)
(.accept ⟨22, of_decide_eq_true rfl⟩))
(.reject ⟨47, of_decide_eq_true rfl⟩)))
(.reject ⟨932, of_decide_eq_true rfl⟩)))))
(.reject ⟨1179, of_decide_eq_true rfl⟩))
(.reject ⟨966, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨262, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨386, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨783, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨207, of_decide_eq_true rfl⟩
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨221, of_decide_eq_true rfl⟩
(.split ⟨225, of_decide_eq_true rfl⟩
(.split ⟨240, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1171, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨602, of_decide_eq_true rfl⟩)
(.split ⟨237, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨252, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨176, of_decide_eq_true rfl⟩
(.split ⟨177, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨260, of_decide_eq_true rfl⟩
(.split ⟨264, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨162, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨27, of_decide_eq_true rfl⟩)
(.accept ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨603, of_decide_eq_true rfl⟩))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.reject ⟨70, of_decide_eq_true rfl⟩))
(.reject ⟨22, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨816, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨817, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨37, of_decide_eq_true rfl⟩)
(.accept ⟨42, of_decide_eq_true rfl⟩))
(.reject ⟨932, of_decide_eq_true rfl⟩)))))
(.reject ⟨1412, of_decide_eq_true rfl⟩))
(.reject ⟨1280, of_decide_eq_true rfl⟩))
(.reject ⟨1272, of_decide_eq_true rfl⟩))
(.reject ⟨1253, of_decide_eq_true rfl⟩))
(.reject ⟨1214, of_decide_eq_true rfl⟩))
(.reject ⟨874, of_decide_eq_true rfl⟩))
(.reject ⟨872, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨1252, of_decide_eq_true rfl⟩))
(.reject ⟨1211, of_decide_eq_true rfl⟩))
(.reject ⟨1207, of_decide_eq_true rfl⟩))
(.reject ⟨661, of_decide_eq_true rfl⟩))
(.reject ⟨1190, of_decide_eq_true rfl⟩)))
(.reject ⟨55, of_decide_eq_true rfl⟩)))
(.reject ⟨380, of_decide_eq_true rfl⟩))
(.reject ⟨1130, of_decide_eq_true rfl⟩))
(.reject ⟨1101, of_decide_eq_true rfl⟩))
(.reject ⟨1007, of_decide_eq_true rfl⟩))
(.reject ⟨1038, of_decide_eq_true rfl⟩))
(.reject ⟨33, of_decide_eq_true rfl⟩))
(.reject ⟨681, of_decide_eq_true rfl⟩))
(.reject ⟨995, of_decide_eq_true rfl⟩))
(.reject ⟨993, of_decide_eq_true rfl⟩))
(.reject ⟨878, of_decide_eq_true rfl⟩))
(.reject ⟨877, of_decide_eq_true rfl⟩))
(.reject ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨675, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))
(.reject ⟨334, of_decide_eq_true rfl⟩))
(.reject ⟨784, of_decide_eq_true rfl⟩))
(.reject ⟨132, of_decide_eq_true rfl⟩))))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨376, of_decide_eq_true rfl⟩)))))
(.reject ⟨372, of_decide_eq_true rfl⟩))))))))
(.reject ⟨273, of_decide_eq_true rfl⟩))))))))))))))
(.reject ⟨1240, of_decide_eq_true rfl⟩))
(.reject ⟨585, of_decide_eq_true rfl⟩))
(.reject ⟨911, of_decide_eq_true rfl⟩))))
(.reject ⟨729, of_decide_eq_true rfl⟩))
(.reject ⟨648, of_decide_eq_true rfl⟩))
(.reject ⟨561, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked85 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 5243034928180230143270092201242856695684515394678308654884015587647270996087685899092064 cert85 = true := by
  decide +kernel
/-- The coverage subtree at node 86; `checked86` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert86 : Certificate 306 249 1817 := (.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨149, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨150, of_decide_eq_true rfl⟩)
(.split ⟨172, of_decide_eq_true rfl⟩
(.reject ⟨151, of_decide_eq_true rfl⟩)
(.split ⟨189, of_decide_eq_true rfl⟩
(.reject ⟨152, of_decide_eq_true rfl⟩)
(.split ⟨199, of_decide_eq_true rfl⟩
(.reject ⟨153, of_decide_eq_true rfl⟩)
(.split ⟨237, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨155, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨386, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨783, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.reject ⟨998, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.reject ⟨880, of_decide_eq_true rfl⟩)
(.split ⟨262, of_decide_eq_true rfl⟩
(.reject ⟨881, of_decide_eq_true rfl⟩)
(.split ⟨198, of_decide_eq_true rfl⟩
(.reject ⟨999, of_decide_eq_true rfl⟩)
(.split ⟨260, of_decide_eq_true rfl⟩
(.reject ⟨1005, of_decide_eq_true rfl⟩)
(.split ⟨152, of_decide_eq_true rfl⟩
(.reject ⟨1190, of_decide_eq_true rfl⟩)
(.split ⟨295, of_decide_eq_true rfl⟩
(.reject ⟨789, of_decide_eq_true rfl⟩)
(.split ⟨243, of_decide_eq_true rfl⟩
(.reject ⟨1191, of_decide_eq_true rfl⟩)
(.split ⟨239, of_decide_eq_true rfl⟩
(.reject ⟨1205, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.reject ⟨1214, of_decide_eq_true rfl⟩)
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨872, of_decide_eq_true rfl⟩)
(.split ⟨252, of_decide_eq_true rfl⟩
(.reject ⟨0, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨1252, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨1435, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨748, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨75, of_decide_eq_true rfl⟩)
(.split ⟨162, of_decide_eq_true rfl⟩
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨207, of_decide_eq_true rfl⟩
(.split ⟨225, of_decide_eq_true rfl⟩
(.split ⟨240, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨302, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨45, of_decide_eq_true rfl⟩)
(.accept ⟨50, of_decide_eq_true rfl⟩))
(.reject ⟨1211, of_decide_eq_true rfl⟩))
(.reject ⟨837, of_decide_eq_true rfl⟩))
(.reject ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨46, of_decide_eq_true rfl⟩)
(.accept ⟨51, of_decide_eq_true rfl⟩))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩)))
(.reject ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨618, of_decide_eq_true rfl⟩))
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1171, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1172, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1173, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1174, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1175, of_decide_eq_true rfl⟩)
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨47, of_decide_eq_true rfl⟩)
(.accept ⟨52, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨617, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨48, of_decide_eq_true rfl⟩)
(.accept ⟨53, of_decide_eq_true rfl⟩))))
(.reject ⟨1446, of_decide_eq_true rfl⟩)))))
(.reject ⟨268, of_decide_eq_true rfl⟩)))))
(.reject ⟨1453, of_decide_eq_true rfl⟩))
(.reject ⟨1239, of_decide_eq_true rfl⟩))
(.reject ⟨1056, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨533, of_decide_eq_true rfl⟩))
(.reject ⟨448, of_decide_eq_true rfl⟩))
(.reject ⟨10, of_decide_eq_true rfl⟩))
(.reject ⟨220, of_decide_eq_true rfl⟩))
(.reject ⟨1093, of_decide_eq_true rfl⟩))
(.reject ⟨910, of_decide_eq_true rfl⟩))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨816, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨302, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨55, of_decide_eq_true rfl⟩)
(.accept ⟨56, of_decide_eq_true rfl⟩))
(.reject ⟨1453, of_decide_eq_true rfl⟩))
(.reject ⟨1238, of_decide_eq_true rfl⟩))
(.reject ⟨1056, of_decide_eq_true rfl⟩))
(.reject ⟨448, of_decide_eq_true rfl⟩))
(.reject ⟨10, of_decide_eq_true rfl⟩))
(.reject ⟨220, of_decide_eq_true rfl⟩))
(.reject ⟨1071, of_decide_eq_true rfl⟩))
(.reject ⟨909, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨60, of_decide_eq_true rfl⟩)
(.accept ⟨61, of_decide_eq_true rfl⟩)))
(.reject ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨1033, of_decide_eq_true rfl⟩))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨618, of_decide_eq_true rfl⟩))
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1171, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1172, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1173, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1174, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1175, of_decide_eq_true rfl⟩)
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨302, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨57, of_decide_eq_true rfl⟩)
(.accept ⟨58, of_decide_eq_true rfl⟩))
(.reject ⟨1453, of_decide_eq_true rfl⟩))
(.reject ⟨1238, of_decide_eq_true rfl⟩))
(.reject ⟨1056, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨533, of_decide_eq_true rfl⟩))
(.reject ⟨448, of_decide_eq_true rfl⟩))
(.reject ⟨10, of_decide_eq_true rfl⟩))
(.reject ⟨220, of_decide_eq_true rfl⟩))
(.reject ⟨1071, of_decide_eq_true rfl⟩))
(.reject ⟨909, of_decide_eq_true rfl⟩))
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨62, of_decide_eq_true rfl⟩)
(.accept ⟨63, of_decide_eq_true rfl⟩)))
(.reject ⟨1446, of_decide_eq_true rfl⟩)))))
(.reject ⟨268, of_decide_eq_true rfl⟩)))))))
(.reject ⟨380, of_decide_eq_true rfl⟩))
(.reject ⟨1132, of_decide_eq_true rfl⟩))
(.reject ⟨1037, of_decide_eq_true rfl⟩))
(.reject ⟨1006, of_decide_eq_true rfl⟩))
(.reject ⟨862, of_decide_eq_true rfl⟩))
(.reject ⟨844, of_decide_eq_true rfl⟩))))
(.reject ⟨730, of_decide_eq_true rfl⟩))
(.reject ⟨584, of_decide_eq_true rfl⟩))
(.reject ⟨557, of_decide_eq_true rfl⟩))
(.reject ⟨446, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨70, of_decide_eq_true rfl⟩))
(.reject ⟨62, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨594, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨595, of_decide_eq_true rfl⟩)
(.split ⟨290, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨293, of_decide_eq_true rfl⟩
(.reject ⟨597, of_decide_eq_true rfl⟩)
(.split ⟨300, of_decide_eq_true rfl⟩
(.reject ⟨598, of_decide_eq_true rfl⟩)
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨617, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.reject ⟨618, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1051, of_decide_eq_true rfl⟩)
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1171, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1172, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1173, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨602, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨748, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨75, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨162, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨207, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨302, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨49, of_decide_eq_true rfl⟩)
(.accept ⟨54, of_decide_eq_true rfl⟩))
(.reject ⟨1453, of_decide_eq_true rfl⟩))
(.reject ⟨1239, of_decide_eq_true rfl⟩))
(.reject ⟨1056, of_decide_eq_true rfl⟩))
(.reject ⟨1036, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨533, of_decide_eq_true rfl⟩))
(.reject ⟨448, of_decide_eq_true rfl⟩))
(.reject ⟨10, of_decide_eq_true rfl⟩))
(.reject ⟨220, of_decide_eq_true rfl⟩))
(.reject ⟨1093, of_decide_eq_true rfl⟩))
(.reject ⟨1006, of_decide_eq_true rfl⟩))
(.reject ⟨910, of_decide_eq_true rfl⟩))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨730, of_decide_eq_true rfl⟩))
(.reject ⟨603, of_decide_eq_true rfl⟩))
(.reject ⟨584, of_decide_eq_true rfl⟩))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.reject ⟨70, of_decide_eq_true rfl⟩))
(.reject ⟨22, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨816, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨59, of_decide_eq_true rfl⟩)
(.accept ⟨64, of_decide_eq_true rfl⟩)))))))
(.reject ⟨558, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨49, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨51, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨56, of_decide_eq_true rfl⟩)
(.split ⟨7, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨20, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.reject ⟨22, of_decide_eq_true rfl⟩)
(.accept ⟨65, of_decide_eq_true rfl⟩)))))
(.reject ⟨54, of_decide_eq_true rfl⟩)))
(.reject ⟨52, of_decide_eq_true rfl⟩))))
(.reject ⟨47, of_decide_eq_true rfl⟩))))))))
(.reject ⟨273, of_decide_eq_true rfl⟩))))))))))))))))))))))))))))
(.reject ⟨932, of_decide_eq_true rfl⟩))
(.reject ⟨132, of_decide_eq_true rfl⟩)))))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked86 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439822602771365888 5243034928180230143270092201242856695684515394678308654884015587647270996078889806069856 cert86 = true := by
  decide +kernel
/-- The coverage subtree at node 84; `checked84` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert84 : Certificate 306 249 1817 := .split ⟨43, of_decide_eq_true rfl⟩ cert85 cert86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked84 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 5243034928180230143270092201242856695684515394678308654884015587647270996078889806069856 cert84 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 5243034928180230143270092201242856695684515394678308654884015587647270996078889806069856 97777726864055332140885393043650151779510340203673383498001846437820196264439822602771365888 5243034928180230143270092201242856695684515394678308654884015587647270996087685899092064 ⟨43, of_decide_eq_true rfl⟩ cert85 cert86 (by decide +kernel) checked85 checked86
/-- The coverage subtree at node 87; `checked87` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert87 : Certificate 306 249 1817 := (.reject ⟨130, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked87 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813841038082048 5243034928180230143270092201242856695684515394678308654884015587647270996078855446331488 cert87 = true := by
  decide +kernel
/-- The coverage subtree at node 83; `checked83` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert83 : Certificate 306 249 1817 := .split ⟨35, of_decide_eq_true rfl⟩ cert84 cert87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked83 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 5243034928180230143270092201242856695684515394678308654884015587647270996078855446331488 cert83 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 5243034928180230143270092201242856695684515394678308654884015587647270996078855446331488 97777726864055332140885393043650151779510340203673383498001846437820196264439813841038082048 5243034928180230143270092201242856695684515394678308654884015587647270996078889806069856 ⟨35, of_decide_eq_true rfl⟩ cert84 cert87 (by decide +kernel) checked84 checked87
/-- The coverage subtree at node 88; `checked88` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert88 : Certificate 306 249 1817 := (.reject ⟨1426, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked88 : Certificate.checkMask projection candidates clauses 97781705449946610434022636101635326346231143852879762279741370149635341540415914073682608128 1264449036901937006027034216068289974880866188299526915360303772501995019978588442067040 cert88 = true := by
  decide +kernel
/-- The coverage subtree at node 82; `checked82` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert82 : Certificate 306 249 1817 := .split ⟨291, of_decide_eq_true rfl⟩ cert83 cert88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked82 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1264449036901937006027034216068289974880866188299526915360303772501995019978588442067040 cert82 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1264449036901937006027034216068289974880866188299526915360303772501995019978588442067040 97781705449946610434022636101635326346231143852879762279741370149635341540415914073682608128 5243034928180230143270092201242856695684515394678308654884015587647270996078855446331488 ⟨291, of_decide_eq_true rfl⟩ cert83 cert88 (by decide +kernel) checked83 checked88
/-- The coverage subtree at node 89; `checked89` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert89 : Certificate 306 249 1817 := (.reject ⟨353, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked89 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196412013766396354756608 1264449036901937006027034216068289974880866188299526915360303772501847446025998765654112 cert89 = true := by
  decide +kernel
/-- The coverage subtree at node 81; `checked81` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert81 : Certificate 306 249 1817 := .split ⟨67, of_decide_eq_true rfl⟩ cert82 cert89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked81 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1264449036901937006027034216068289974880866188299526915360303772501847446025998765654112 cert81 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1264449036901937006027034216068289974880866188299526915360303772501847446025998765654112 97777726864055332140885393043650151779510340203673383498001846437820196412013766396354756608 1264449036901937006027034216068289974880866188299526915360303772501995019978588442067040 ⟨67, of_decide_eq_true rfl⟩ cert82 cert89 (by decide +kernel) checked82 checked89
/-- The coverage subtree at node 90; `checked90` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert90 : Certificate 306 249 1817 := (.reject ⟨1269, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked90 : Certificate.checkMask projection candidates clauses 97777726864055795309242342308431846063450374955304796577940509000076354094775845459196903424 1264449036438768649077769434374006034846114556886446976697741516344017109994346247094368 cert90 = true := by
  decide +kernel
/-- The coverage subtree at node 80; `checked80` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert80 : Certificate 306 249 1817 := .split ⟨258, of_decide_eq_true rfl⟩ cert81 cert90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked80 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1264449036438768649077769434374006034846114556886446976697741516344017109994346247094368 cert80 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1264449036438768649077769434374006034846114556886446976697741516344017109994346247094368 97777726864055795309242342308431846063450374955304796577940509000076354094775845459196903424 1264449036901937006027034216068289974880866188299526915360303772501847446025998765654112 ⟨258, of_decide_eq_true rfl⟩ cert81 cert90 (by decide +kernel) checked81 checked90
/-- The coverage subtree at node 91; `checked91` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert91 : Certificate 306 249 1817 := (.reject ⟨776, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked91 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340204030195421178336408084767756802187590774030336 1264449036438768649077769434374006034846114200074523800207771251772524747620562151407712 cert91 = true := by
  decide +kernel
/-- The coverage subtree at node 79; `checked79` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert79 : Certificate 306 249 1817 := .split ⟨148, of_decide_eq_true rfl⟩ cert80 cert91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked79 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1264449036438768649077769434374006034846114200074523800207771251772524747620562151407712 cert79 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1264449036438768649077769434374006034846114200074523800207771251772524747620562151407712 97777726864055332140885393043650151779510340204030195421178336408084767756802187590774030336 1264449036438768649077769434374006034846114556886446976697741516344017109994346247094368 ⟨148, of_decide_eq_true rfl⟩ cert80 cert91 (by decide +kernel) checked80 checked91
/-- The coverage subtree at node 92; `checked92` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert92 : Certificate 306 249 1817 := (.reject ⟨772, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked92 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203851789459590091422952482010621000698726187008 1264449036438768649077769434374006034846114021668562211962786119486778566433670103564384 cert92 = true := by
  decide +kernel
/-- The coverage subtree at node 78; `checked78` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert78 : Certificate 306 249 1817 := .split ⟨147, of_decide_eq_true rfl⟩ cert79 cert92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked78 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1264449036438768649077769434374006034846114021668562211962786119486778566433670103564384 cert78 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1264449036438768649077769434374006034846114021668562211962786119486778566433670103564384 97777726864055332140885393043650151779510340203851789459590091422952482010621000698726187008 1264449036438768649077769434374006034846114200074523800207771251772524747620562151407712 ⟨147, of_decide_eq_true rfl⟩ cert79 cert92 (by decide +kernel) checked79 checked92
/-- The coverage subtree at node 93; `checked93` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert93 : Certificate 306 249 1817 := (.reject ⟨757, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked93 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203674777294576754601766542246831854329272467456 1264449036438768649077769434374006034846114020274765637054622173140796174393147509440608 cert93 = true := by
  decide +kernel
/-- The coverage subtree at node 77; `checked77` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert77 : Certificate 306 249 1817 := .split ⟨140, of_decide_eq_true rfl⟩ cert78 cert93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked77 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1264449036438768649077769434374006034846114020274765637054622173140796174393147509440608 cert77 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1264449036438768649077769434374006034846114020274765637054622173140796174393147509440608 97777726864055332140885393043650151779510340203674777294576754601766542246831854329272467456 1264449036438768649077769434374006034846114021668562211962786119486778566433670103564384 ⟨140, of_decide_eq_true rfl⟩ cert78 cert93 (by decide +kernel) checked78 checked93
/-- The coverage subtree at node 94; `checked94` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert94 : Certificate 306 249 1817 := (.reject ⟨760, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked94 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203678958684301479093605580194007975897054838784 1264449036438768649077769434374006034846114014699579337421966387756866606231057132945504 cert94 = true := by
  decide +kernel
/-- The coverage subtree at node 76; `checked76` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert76 : Certificate 306 249 1817 := .split ⟨142, of_decide_eq_true rfl⟩ cert77 cert94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked76 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1264449036438768649077769434374006034846114014699579337421966387756866606231057132945504 cert76 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1264449036438768649077769434374006034846114014699579337421966387756866606231057132945504 97777726864055332140885393043650151779510340203678958684301479093605580194007975897054838784 1264449036438768649077769434374006034846114020274765637054622173140796174393147509440608 ⟨142, of_decide_eq_true rfl⟩ cert77 cert94 (by decide +kernel) checked77 checked94
/-- The coverage subtree at node 95; `checked95` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert95 : Certificate 306 249 1817 := (.reject ⟨766, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked95 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203695684243200377060961731982712462168184324096 1264449036438768649077769434374006034846113992398834138891343246221148333582695626965088 cert95 = true := by
  decide +kernel
/-- The coverage subtree at node 75; `checked75` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert75 : Certificate 306 249 1817 := .split ⟨144, of_decide_eq_true rfl⟩ cert76 cert95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked75 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1264449036438768649077769434374006034846113992398834138891343246221148333582695626965088 cert75 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1264449036438768649077769434374006034846113992398834138891343246221148333582695626965088 97777726864055332140885393043650151779510340203695684243200377060961731982712462168184324096 1264449036438768649077769434374006034846114014699579337421966387756866606231057132945504 ⟨144, of_decide_eq_true rfl⟩ cert76 cert95 (by decide +kernel) checked76 checked95
/-- The coverage subtree at node 96; `checked96` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert96 : Certificate 306 249 1817 := (.reject ⟨1415, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked96 : Certificate.checkMask projection candidates clauses 97777975525673537034206470734774225189930390431748782171860566669808642844188320073366110208 1015787418233875328000078310300595614795885917000160280171111257774568585076428939198560 cert96 = true := by
  decide +kernel
/-- The coverage subtree at node 74; `checked74` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert74 : Certificate 306 249 1817 := .split ⟨287, of_decide_eq_true rfl⟩ cert75 cert96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked74 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015787418233875328000078310300595614795885917000160280171111257774568585076428939198560 cert74 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015787418233875328000078310300595614795885917000160280171111257774568585076428939198560 97777975525673537034206470734774225189930390431748782171860566669808642844188320073366110208 1264449036438768649077769434374006034846113992398834138891343246221148333582695626965088 ⟨287, of_decide_eq_true rfl⟩ cert75 cert96 (by decide +kernel) checked75 checked96
/-- The coverage subtree at node 97; `checked97` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert97 : Certificate 306 249 1817 := (.reject ⟨1183, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked97 : Certificate.checkMask projection candidates clauses 97777726864055332140940607014424476289809818250571599701621455309597559356881114000468738048 1015787418233875272786107535976085315317839018783956660562239480411476143776235148804192 cert97 = true := by
  decide +kernel
/-- The coverage subtree at node 73; `checked73` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert73 : Certificate 306 249 1817 := .split ⟨235, of_decide_eq_true rfl⟩ cert74 cert97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked73 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015787418233875272786107535976085315317839018783956660562239480411476143776235148804192 cert73 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015787418233875272786107535976085315317839018783956660562239480411476143776235148804192 97777726864055332140940607014424476289809818250571599701621455309597559356881114000468738048 1015787418233875328000078310300595614795885917000160280171111257774568585076428939198560 ⟨235, of_decide_eq_true rfl⟩ cert74 cert97 (by decide +kernel) checked74 checked97
/-- The coverage subtree at node 98; `checked98` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert98 : Certificate 306 249 1817 := (.reject ⟨1043, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked98 : Certificate.checkMask projection candidates clauses 97777726864055332140885393045295656336831546245828352680559196942802932130073393670026952704 1015787418233875272786105890471527994111796863814774103211734497675610510196371800195168 cert98 = true := by
  decide +kernel
/-- The coverage subtree at node 72; `checked72` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert72 : Certificate 306 249 1817 := .split ⟨210, of_decide_eq_true rfl⟩ cert73 cert98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked72 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015787418233875272786105890471527994111796863814774103211734497675610510196371800195168 cert72 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015787418233875272786105890471527994111796863814774103211734497675610510196371800195168 97777726864055332140885393045295656336831546245828352680559196942802932130073393670026952704 1015787418233875272786107535976085315317839018783956660562239480411476143776235148804192 ⟨210, of_decide_eq_true rfl⟩ cert73 cert98 (by decide +kernel) checked73 checked98
/-- The coverage subtree at node 99; `checked99` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert99 : Certificate 306 249 1817 := (.reject ⟨1380, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked99 : Certificate.checkMask projection candidates clauses 97777727349722555197317660773515628485390066864275093261036726750773298699165885107980468224 1015301751010818840518376024994822114385136262105011068331421544573175784125070498070624 cert99 = true := by
  decide +kernel
/-- The coverage subtree at node 71; `checked71` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert71 : Certificate 306 249 1817 := .split ⟨278, of_decide_eq_true rfl⟩ cert72 cert99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked71 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015301751010818840518376024994822114385136262105011068331421544573175784125070498070624 cert71 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015301751010818840518376024994822114385136262105011068331421544573175784125070498070624 97777727349722555197317660773515628485390066864275093261036726750773298699165885107980468224 1015787418233875272786105890471527994111796863814774103211734497675610510196371800195168 ⟨278, of_decide_eq_true rfl⟩ cert72 cert99 (by decide +kernel) checked72 checked99
/-- The coverage subtree at node 100; `checked100` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert100 : Certificate 306 249 1817 := (.reject ⟨1373, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked100 : Certificate.checkMask projection candidates clauses 97777727106888943669101526908582890132450203533974238379519286594296747481802849457329405952 1015058917399290624384511092256469174521805961250129550891265068021958421089419847008352 cert100 = true := by
  decide +kernel
/-- The coverage subtree at node 70; `checked70` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert70 : Certificate 306 249 1817 := .split ⟨277, of_decide_eq_true rfl⟩ cert71 cert100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked70 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058917399290624384511092256469174521805961250129550891265068021958421089419847008352 cert70 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058917399290624384511092256469174521805961250129550891265068021958421089419847008352 97777727106888943669101526908582890132450203533974238379519286594296747481802849457329405952 1015301751010818840518376024994822114385136262105011068331421544573175784125070498070624 ⟨277, of_decide_eq_true rfl⟩ cert71 cert100 (by decide +kernel) checked71 checked100
/-- The coverage subtree at node 101; `checked101` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert101 : Certificate 306 249 1817 := (.reject ⟨1148, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked101 : Certificate.checkMask projection candidates clauses 97777726864055332140886255761943500599983769548156168126183402826441717562759209122206318592 1015058917399290623521792798907648701092461478465501369334876446500660101694104319033440 cert101 = true := by
  decide +kernel
/-- The coverage subtree at node 69; `checked69` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert69 : Certificate 306 249 1817 := .split ⟨229, of_decide_eq_true rfl⟩ cert70 cert101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked69 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058917399290623521792798907648701092461478465501369334876446500660101694104319033440 cert69 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058917399290623521792798907648701092461478465501369334876446500660101694104319033440 97777726864055332140886255761943500599983769548156168126183402826441717562759209122206318592 1015058917399290624384511092256469174521805961250129550891265068021958421089419847008352 ⟨229, of_decide_eq_true rfl⟩ cert70 cert101 (by decide +kernel) checked70 checked101
/-- The coverage subtree at node 102; `checked102` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert102 : Certificate 306 249 1817 := (.reject ⟨1312, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked102 : Certificate.checkMask projection candidates clauses 97777726864173903240264404827763888468159236621315131962299462375396600830463916851429638144 1015058798828191244510008685170960052196043836717037071718938870096094077591059567738976 cert102 = true := by
  decide +kernel
/-- The coverage subtree at node 68; `checked68` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert68 : Certificate 306 249 1817 := .split ⟨266, of_decide_eq_true rfl⟩ cert69 cert102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked68 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244510008685170960052196043836717037071718938870096094077591059567738976 cert68 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244510008685170960052196043836717037071718938870096094077591059567738976 97777726864173903240264404827763888468159236621315131962299462375396600830463916851429638144 1015058917399290623521792798907648701092461478465501369334876446500660101694104319033440 ⟨266, of_decide_eq_true rfl⟩ cert69 cert102 (by decide +kernel) checked69 checked102
/-- The coverage subtree at node 103; `checked103` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert103 : Certificate 306 249 1817 := (.reject ⟨1145, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked103 : Certificate.checkMask projection candidates clauses 97777726864055332140885500883436820382069518871733731576524540986397886426729738221119340544 1015058798828191244402168898502357493017375776368958549024390292405931787666645126742112 cert103 = true := by
  decide +kernel
/-- The coverage subtree at node 67; `checked67` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert67 : Certificate 306 249 1817 := .split ⟨226, of_decide_eq_true rfl⟩ cert68 cert103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked67 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168898502357493017375776368958549024390292405931787666645126742112 cert67 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168898502357493017375776368958549024390292405931787666645126742112 97777726864055332140885500883436820382069518871733731576524540986397886426729738221119340544 1015058798828191244510008685170960052196043836717037071718938870096094077591059567738976 ⟨226, of_decide_eq_true rfl⟩ cert68 cert103 (by decide +kernel) checked68 checked103
/-- The coverage subtree at node 104; `checked104` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert104 : Certificate 306 249 1817 := (.reject ⟨1023, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked104 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043656579531687376164775551346371211088230285076414944978019549184 1015058798828191244402168892074605315981414674201110179659739882317119812535473785536608 cert104 = true := by
  decide +kernel
/-- The coverage subtree at node 66; `checked66` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert66 : Certificate 306 249 1817 := .split ⟨202, of_decide_eq_true rfl⟩ cert67 cert104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked66 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074605315981414674201110179659739882317119812535473785536608 cert66 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074605315981414674201110179659739882317119812535473785536608 97777726864055332140885393043656579531687376164775551346371211088230285076414944978019549184 1015058798828191244402168898502357493017375776368958549024390292405931787666645126742112 ⟨202, of_decide_eq_true rfl⟩ cert67 cert104 (by decide +kernel) checked67 checked104
/-- The coverage subtree at node 105; `checked105` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert105 : Certificate 306 249 1817 := (.reject ⟨897, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked105 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151785640322367136938931435234546421432998914770295412752384 1015058798828191244402168892074599185999251210645676746271631281080385337578985051127904 cert105 = true := by
  decide +kernel
/-- The coverage subtree at node 65; `checked65` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert65 : Certificate 306 249 1817 := .split ⟨182, of_decide_eq_true rfl⟩ cert66 cert105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked65 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599185999251210645676746271631281080385337578985051127904 cert65 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599185999251210645676746271631281080385337578985051127904 97777726864055332140885393043650151785640322367136938931435234546421432998914770295412752384 1015058798828191244402168892074605315981414674201110179659739882317119812535473785536608 ⟨182, of_decide_eq_true rfl⟩ cert66 cert105 (by decide +kernel) checked66 checked105
/-- The coverage subtree at node 106; `checked106` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert106 : Certificate 306 249 1817 := (.reject ⟨859, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked106 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779511088492511696920295966724454547001345877644140347392 1015058798828191244402168892074599185250962372332254452151344646729648431515147589124192 cert106 = true := by
  decide +kernel
/-- The coverage subtree at node 64; `checked64` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert64 : Certificate 306 249 1817 := .split ⟨169, of_decide_eq_true rfl⟩ cert65 cert106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked64 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599185250962372332254452151344646729648431515147589124192 cert64 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599185250962372332254452151344646729648431515147589124192 97777726864055332140885393043650151779511088492511696920295966724454547001345877644140347392 1015058798828191244402168892074599185999251210645676746271631281080385337578985051127904 ⟨169, of_decide_eq_true rfl⟩ cert65 cert106 (by decide +kernel) checked65 checked106
/-- The coverage subtree at node 107; `checked107` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert107 : Certificate 306 249 1817 := (.reject ⟨858, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked107 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510714348092540209148906581137371632892845725409345536 1015058798828191244402168892074599184876817953175543305091201329554279978483228858122336 cert107 = true := by
  decide +kernel
/-- The coverage subtree at node 63; `checked63` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert63 : Certificate 306 249 1817 := .split ⟨168, of_decide_eq_true rfl⟩ cert64 cert107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked63 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184876817953175543305091201329554279978483228858122336 cert63 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184876817953175543305091201329554279978483228858122336 97777726864055332140885393043650151779510714348092540209148906581137371632892845725409345536 1015058798828191244402168892074599185250962372332254452151344646729648431515147589124192 ⟨168, of_decide_eq_true rfl⟩ cert64 cert107 (by decide +kernel) checked64 checked107
/-- The coverage subtree at node 108; `checked108` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert108 : Certificate 306 249 1817 := (.reject ⟨856, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked108 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510527275882961853575376509478783948666329766043844608 1015058798828191244402168892074599184689745743597187731561129670966595751967269492621408 cert108 = true := by
  decide +kernel
/-- The coverage subtree at node 62; `checked62` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert62 : Certificate 306 249 1817 := .split ⟨167, of_decide_eq_true rfl⟩ cert63 cert108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked62 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184689745743597187731561129670966595751967269492621408 cert62 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184689745743597187731561129670966595751967269492621408 97777726864055332140885393043650151779510527275882961853575376509478783948666329766043844608 1015058798828191244402168892074599184876817953175543305091201329554279978483228858122336 ⟨167, of_decide_eq_true rfl⟩ cert63 cert108 (by decide +kernel) checked63 checked108
/-- The coverage subtree at node 109; `checked109` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert109 : Certificate 306 249 1817 := (.reject ⟨848, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked109 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510351895686482145225192067298857994703971054138687488 1015058798828191244402168892074599184678053730498540508215500192304865487810022032277600 cert109 = true := by
  decide +kernel
/-- The coverage subtree at node 61; `checked61` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert61 : Certificate 306 249 1817 := .split ⟨163, of_decide_eq_true rfl⟩ cert62 cert109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked61 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184678053730498540508215500192304865487810022032277600 cert61 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184678053730498540508215500192304865487810022032277600 97777726864055332140885393043650151779510351895686482145225192067298857994703971054138687488 1015058798828191244402168892074599184689745743597187731561129670966595751967269492621408 ⟨163, of_decide_eq_true rfl⟩ cert62 cert109 (by decide +kernel) checked62 checked109
/-- The coverage subtree at node 110; `checked110` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert110 : Certificate 306 249 1817 := (.reject ⟨854, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked110 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510433739778172675788611473649490106553071786361094144 1015058798828191244402168892074599184584517625709362721450464363011023374552042349527136 cert110 = true := by
  decide +kernel
/-- The coverage subtree at node 60; `checked60` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert60 : Certificate 306 249 1817 := .split ⟨166, of_decide_eq_true rfl⟩ cert61 cert110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked60 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184584517625709362721450464363011023374552042349527136 cert60 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184584517625709362721450464363011023374552042349527136 97777726864055332140885393043650151779510433739778172675788611473649490106553071786361094144 1015058798828191244402168892074599184678053730498540508215500192304865487810022032277600 ⟨166, of_decide_eq_true rfl⟩ cert61 cert110 (by decide +kernel) checked61 checked110
/-- The coverage subtree at node 111; `checked111` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert111 : Certificate 306 249 1817 := (.reject ⟨843, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked111 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510343126676658159807682845189861697005853118543429632 1015058798828191244402168892074599184581594622434700915614056993345590808512730484441184 cert111 = true := by
  decide +kernel
/-- The coverage subtree at node 59; `checked59` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert59 : Certificate 306 249 1817 := .split ⟨161, of_decide_eq_true rfl⟩ cert60 cert111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked59 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184581594622434700915614056993345590808512730484441184 cert59 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184581594622434700915614056993345590808512730484441184 97777726864055332140885393043650151779510343126676658159807682845189861697005853118543429632 1015058798828191244402168892074599184584517625709362721450464363011023374552042349527136 ⟨161, of_decide_eq_true rfl⟩ cert60 cert111 (by decide +kernel) checked60 checked111
/-- The coverage subtree at node 112; `checked112` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert112 : Certificate 306 249 1817 := (.reject ⟨842, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked112 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510341665175020828904764641505028980722833462610886656 1015058798828191244402168892074599184580133120797370012695853308512874525493074551898208 cert112 = true := by
  decide +kernel
/-- The coverage subtree at node 58; `checked58` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert58 : Certificate 306 249 1817 := .split ⟨160, of_decide_eq_true rfl⟩ cert59 cert112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked58 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184580133120797370012695853308512874525493074551898208 cert58 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184580133120797370012695853308512874525493074551898208 97777726864055332140885393043650151779510341665175020828904764641505028980722833462610886656 1015058798828191244402168892074599184581594622434700915614056993345590808512730484441184 ⟨160, of_decide_eq_true rfl⟩ cert59 cert112 (by decide +kernel) checked59 checked112
/-- The coverage subtree at node 113; `checked113` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert113 : Certificate 306 249 1817 := (.reject ⟨852, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked113 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510386971725778086895228955734843185496442796519718912 1015058798828191244402168892074599184533365068402781119313335393865953468864084710522976 cert113 = true := by
  decide +kernel
/-- The coverage subtree at node 57; `checked57` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert57 : Certificate 306 249 1817 := .split ⟨165, of_decide_eq_true rfl⟩ cert58 cert113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked57 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184533365068402781119313335393865953468864084710522976 cert57 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184533365068402781119313335393865953468864084710522976 97777726864055332140885393043650151779510386971725778086895228955734843185496442796519718912 1015058798828191244402168892074599184580133120797370012695853308512874525493074551898208 ⟨165, of_decide_eq_true rfl⟩ cert58 cert113 (by decide +kernel) checked58 checked113
/-- The coverage subtree at node 114; `checked114` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert114 : Certificate 306 249 1817 := (.reject ⟨850, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked114 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510363587699580792448537696777519724968128301599031296 1015058798828191244402168892074599184509981042205486672622076436542492940549589789835360 cert114 = true := by
  decide +kernel
/-- The coverage subtree at node 56; `checked56` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert56 : Certificate 306 249 1817 := .split ⟨164, of_decide_eq_true rfl⟩ cert57 cert114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked56 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184509981042205486672622076436542492940549589789835360 cert56 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184509981042205486672622076436542492940549589789835360 97777726864055332140885393043650151779510363587699580792448537696777519724968128301599031296 1015058798828191244402168892074599184533365068402781119313335393865953468864084710522976 ⟨164, of_decide_eq_true rfl⟩ cert57 cert114 (by decide +kernel) checked57 checked114
/-- The coverage subtree at node 115; `checked115` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert115 : Certificate 306 249 1817 := (.reject ⟨841, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked115 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340934424202163453305539662612622581323634644615168 1015058798828191244402168892074599184509250291386821221162974594126134799039761823563872 cert115 = true := by
  decide +kernel
/-- The coverage subtree at node 55; `checked55` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert55 : Certificate 306 249 1817 := .split ⟨159, of_decide_eq_true rfl⟩ cert56 cert115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked55 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184509250291386821221162974594126134799039761823563872 cert55 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184509250291386821221162974594126134799039761823563872 97777726864055332140885393043650151779510340934424202163453305539662612622581323634644615168 1015058798828191244402168892074599184509981042205486672622076436542492940549589789835360 ⟨159, of_decide_eq_true rfl⟩ cert56 cert115 (by decide +kernel) checked56 checked115
/-- The coverage subtree at node 116; `checked116` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert116 : Certificate 306 249 1817 := (.reject ⟨638, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked116 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498334153436766425232665765571748429824 1015058798828191244402168892074599184509250291386820888855975647897166573087996753477728 cert116 = true := by
  decide +kernel
/-- The coverage subtree at node 54; `checked54` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert54 : Certificate 306 249 1817 := .split ⟨118, of_decide_eq_true rfl⟩ cert55 cert116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked54 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184509250291386820888855975647897166573087996753477728 cert54 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184509250291386820888855975647897166573087996753477728 97777726864055332140885393043650151779510340203673383498334153436766425232665765571748429824 1015058798828191244402168892074599184509250291386821221162974594126134799039761823563872 ⟨118, of_decide_eq_true rfl⟩ cert55 cert116 (by decide +kernel) checked55 checked116
/-- The coverage subtree at node 117; `checked117` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert117 : Certificate 306 249 1817 := (.reject ⟨627, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked117 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498007038734678731092068344303007563776 1015058798828191244402168892074599184509250291386820883663678789362338944557500424257632 cert117 = true := by
  decide +kernel
/-- The coverage subtree at node 53; `checked53` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert53 : Certificate 306 249 1817 := .split ⟨112, of_decide_eq_true rfl⟩ cert54 cert117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked53 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184509250291386820883663678789362338944557500424257632 cert53 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184509250291386820883663678789362338944557500424257632 97777726864055332140885393043650151779510340203673383498007038734678731092068344303007563776 1015058798828191244402168892074599184509250291386820888855975647897166573087996753477728 ⟨112, of_decide_eq_true rfl⟩ cert54 cert117 (by decide +kernel) checked54 checked117
/-- The coverage subtree at node 118; `checked118` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert118 : Certificate 306 249 1817 := (.reject ⟨628, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked118 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498012231031537265919696874799336783872 1015058798828191244402168892074599184509250291386820873279085072292683687496507765817440 cert118 = true := by
  decide +kernel
/-- The coverage subtree at node 52; `checked52` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert52 : Certificate 306 249 1817 := .split ⟨113, of_decide_eq_true rfl⟩ cert53 cert118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked52 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184509250291386820873279085072292683687496507765817440 cert52 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184509250291386820873279085072292683687496507765817440 97777726864055332140885393043650151779510340203673383498012231031537265919696874799336783872 1015058798828191244402168892074599184509250291386820883663678789362338944557500424257632 ⟨113, of_decide_eq_true rfl⟩ cert53 cert118 (by decide +kernel) checked53 checked118
/-- The coverage subtree at node 119; `checked119` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert119 : Certificate 306 249 1817 := (.reject ⟨620, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked119 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498002495474927513117893380118719496192 1015058798828191244402168892074599184509250291386820872630047964975830233930195724664928 cert119 = true := by
  decide +kernel
/-- The coverage subtree at node 51; `checked51` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert51 : Certificate 306 249 1817 := .split ⟨109, of_decide_eq_true rfl⟩ cert52 cert119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked51 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184509250291386820872630047964975830233930195724664928 cert51 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184509250291386820872630047964975830233930195724664928 97777726864055332140885393043650151779510340203673383498002495474927513117893380118719496192 1015058798828191244402168892074599184509250291386820873279085072292683687496507765817440 ⟨109, of_decide_eq_true rfl⟩ cert52 cert119 (by decide +kernel) checked52 checked119
/-- The coverage subtree at node 120; `checked120` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert120 : Certificate 306 249 1817 := (.reject ⟨532, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked120 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846440296076343010574356476592128 1015058798828191244402168892074599184509250291386820872630045489095751663169645926416480 cert120 = true := by
  decide +kernel
/-- The coverage subtree at node 50; `checked50` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert50 : Certificate 306 249 1817 := .split ⟨91, of_decide_eq_true rfl⟩ cert51 cert120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked50 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184509250291386820872630045489095751663169645926416480 cert50 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184509250291386820872630045489095751663169645926416480 97777726864055332140885393043650151779510340203673383498001846440296076343010574356476592128 1015058798828191244402168892074599184509250291386820872630047964975830233930195724664928 ⟨91, of_decide_eq_true rfl⟩ cert51 cert120 (by decide +kernel) checked51 checked120
/-- The coverage subtree at node 121; `checked121` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert121 : Certificate 306 249 1817 := (.reject ⟨133, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked121 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813944117297152 1015058798828191244402168892074599184509250291386820872630045489095751663169508487463008 cert121 = true := by
  decide +kernel
/-- The coverage subtree at node 49; `checked49` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert49 : Certificate 306 249 1817 := .split ⟨37, of_decide_eq_true rfl⟩ cert50 cert121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked49 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184509250291386820872630045489095751663169508487463008 cert49 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015058798828191244402168892074599184509250291386820872630045489095751663169508487463008 97777726864055332140885393043650151779510340203673383498001846437820196264439813944117297152 1015058798828191244402168892074599184509250291386820872630045489095751663169645926416480 ⟨37, of_decide_eq_true rfl⟩ cert50 cert121 (by decide +kernel) checked50 checked121
/-- The coverage subtree at node 128; `checked128` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert128 : Certificate 306 249 1817 := (.reject ⟨748, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked128 : Certificate.checkMask projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431432792632638164688699392 1015057850259396212307895982181089993337909157486218777657122835309955499074623797264608 cert128 = true := by
  decide +kernel
/-- The coverage subtree at node 130; `checked130` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert130 : Certificate 306 249 1817 := (.reject ⟨75, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked130 : Certificate.checkMask projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431432792632638164688961536 1015057850259396212307895982181089993337909157486218777657122835309955499074623797526752 cert130 = true := by
  decide +kernel
/-- The coverage subtree at node 134; `checked134` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert134 : Certificate 306 249 1817 := (.reject ⟨1333, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked134 : Certificate.checkMask projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431432792632638164689485824 1015057850259396212307895983788028037602745439577504481671100177465255079839697656152288 cert134 = true := by
  decide +kernel
/-- The coverage subtree at node 136; `checked136` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert136 : Certificate 306 249 1817 := (.reject ⟨444, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked136 : Certificate.checkMask projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431735024087541821983162368 1015058324543793728355032438734782633188416006571361672134850482781287721348219367653600 cert136 = true := by
  decide +kernel
/-- The coverage subtree at node 147; `checked147` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert147 : Certificate 306 249 1817 := (.reject ⟨1334, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked147 : Certificate.checkMask projection candidates clauses 97777726865478185333433534453014992043297097215374365069573237688737353288183954000988340224 1015057850259396212308863797577819988193976648170782978354051383582503956174375915421936 cert147 = true := by
  decide +kernel
/-- The coverage subtree at node 163; `checked163` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert163 : Certificate 306 249 1817 := (.reject ⟨1335, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked163 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015058087517387169997683206389018405646702619910028037290284804265228188835358011621872 cert163 = true := by
  decide +kernel
/-- The coverage subtree at node 168; `checked168` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert168 : Certificate 306 249 1817 := (.reject ⟨1340, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked168 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728397871583821105882766479543885365248 1015057850375188411987594952249216427751200843956609423548727696781850539845702917358064 cert168 = true := by
  decide +kernel
/-- The coverage subtree at node 195; `checked195` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert195 : Certificate 306 249 1817 := (.split ⟨189, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨258, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨955, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨66, of_decide_eq_true rfl⟩)
(.accept ⟨71, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨126, of_decide_eq_true rfl⟩)
(.accept ⟨130, of_decide_eq_true rfl⟩)))
(.reject ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨67, of_decide_eq_true rfl⟩)
(.accept ⟨72, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨127, of_decide_eq_true rfl⟩)
(.accept ⟨131, of_decide_eq_true rfl⟩)))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩))))
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨954, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1183, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨1184, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1376, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1377, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1378, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨551, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1379, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1381, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨1382, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨1383, of_decide_eq_true rfl⟩)
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨173, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨128, of_decide_eq_true rfl⟩)
(.accept ⟨132, of_decide_eq_true rfl⟩))
(.reject ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨129, of_decide_eq_true rfl⟩)
(.accept ⟨133, of_decide_eq_true rfl⟩))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩)))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨1222, of_decide_eq_true rfl⟩))
(.reject ⟨1385, of_decide_eq_true rfl⟩))
(.reject ⟨834, of_decide_eq_true rfl⟩))
(.reject ⟨867, of_decide_eq_true rfl⟩))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨811, of_decide_eq_true rfl⟩))
(.reject ⟨781, of_decide_eq_true rfl⟩))
(.reject ⟨1384, of_decide_eq_true rfl⟩)))
(.reject ⟨1055, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨280, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1375, of_decide_eq_true rfl⟩)))
(.reject ⟨930, of_decide_eq_true rfl⟩))))))))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.reject ⟨1182, of_decide_eq_true rfl⟩)))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨816, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨817, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨955, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨76, of_decide_eq_true rfl⟩)
(.accept ⟨81, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨134, of_decide_eq_true rfl⟩)
(.accept ⟨138, of_decide_eq_true rfl⟩)))
(.reject ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.accept ⟨77, of_decide_eq_true rfl⟩)
(.accept ⟨135, of_decide_eq_true rfl⟩))
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨953, of_decide_eq_true rfl⟩)
(.split ⟨246, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨164, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨222, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.accept ⟨82, of_decide_eq_true rfl⟩)
(.accept ⟨139, of_decide_eq_true rfl⟩))
(.reject ⟨1372, of_decide_eq_true rfl⟩))
(.reject ⟨548, of_decide_eq_true rfl⟩))
(.reject ⟨1122, of_decide_eq_true rfl⟩))
(.reject ⟨859, of_decide_eq_true rfl⟩))
(.reject ⟨849, of_decide_eq_true rfl⟩))
(.reject ⟨1045, of_decide_eq_true rfl⟩))
(.reject ⟨449, of_decide_eq_true rfl⟩))
(.reject ⟨550, of_decide_eq_true rfl⟩))
(.reject ⟨1237, of_decide_eq_true rfl⟩)))
(.reject ⟨646, of_decide_eq_true rfl⟩))
(.reject ⟨1347, of_decide_eq_true rfl⟩)))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩))))
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨954, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1183, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨1184, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1376, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1377, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1378, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨551, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1379, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1381, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨1382, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨1383, of_decide_eq_true rfl⟩)
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨173, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨136, of_decide_eq_true rfl⟩)
(.accept ⟨140, of_decide_eq_true rfl⟩))
(.reject ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨137, of_decide_eq_true rfl⟩)
(.accept ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩)))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨1222, of_decide_eq_true rfl⟩))
(.reject ⟨1385, of_decide_eq_true rfl⟩))
(.reject ⟨834, of_decide_eq_true rfl⟩))
(.reject ⟨867, of_decide_eq_true rfl⟩))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨811, of_decide_eq_true rfl⟩))
(.reject ⟨781, of_decide_eq_true rfl⟩))
(.reject ⟨1384, of_decide_eq_true rfl⟩)))
(.reject ⟨1055, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨280, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1375, of_decide_eq_true rfl⟩)))
(.reject ⟨930, of_decide_eq_true rfl⟩))))))))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.reject ⟨1182, of_decide_eq_true rfl⟩)))
(.reject ⟨932, of_decide_eq_true rfl⟩)))))
(.reject ⟨1313, of_decide_eq_true rfl⟩))
(.reject ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨618, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1172, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1173, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨767, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1174, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1175, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨68, of_decide_eq_true rfl⟩)
(.accept ⟨73, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨617, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨69, of_decide_eq_true rfl⟩)
(.accept ⟨74, of_decide_eq_true rfl⟩))))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨816, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨817, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨78, of_decide_eq_true rfl⟩)
(.accept ⟨83, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨617, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨79, of_decide_eq_true rfl⟩)
(.accept ⟨84, of_decide_eq_true rfl⟩))))
(.reject ⟨932, of_decide_eq_true rfl⟩)))))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨1178, of_decide_eq_true rfl⟩))
(.reject ⟨1176, of_decide_eq_true rfl⟩))))))
(.reject ⟨268, of_decide_eq_true rfl⟩))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨1269, of_decide_eq_true rfl⟩))
(.reject ⟨776, of_decide_eq_true rfl⟩))
(.reject ⟨757, of_decide_eq_true rfl⟩))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨771, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨772, of_decide_eq_true rfl⟩)
(.split ⟨301, of_decide_eq_true rfl⟩
(.reject ⟨773, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.reject ⟨775, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨955, of_decide_eq_true rfl⟩)
(.split ⟨148, of_decide_eq_true rfl⟩
(.accept ⟨174, of_decide_eq_true rfl⟩)
(.accept ⟨192, of_decide_eq_true rfl⟩)))
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨954, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1183, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1376, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1377, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1378, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨551, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1379, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1381, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨1382, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨1383, of_decide_eq_true rfl⟩)
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨173, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.accept ⟨176, of_decide_eq_true rfl⟩)
(.accept ⟨194, of_decide_eq_true rfl⟩))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨1222, of_decide_eq_true rfl⟩))
(.reject ⟨1385, of_decide_eq_true rfl⟩))
(.reject ⟨834, of_decide_eq_true rfl⟩))
(.reject ⟨867, of_decide_eq_true rfl⟩))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨811, of_decide_eq_true rfl⟩))
(.reject ⟨781, of_decide_eq_true rfl⟩))
(.reject ⟨1384, of_decide_eq_true rfl⟩)))
(.reject ⟨1055, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨280, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1375, of_decide_eq_true rfl⟩))
(.reject ⟨930, of_decide_eq_true rfl⟩))))))))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.reject ⟨1182, of_decide_eq_true rfl⟩)))
(.reject ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨955, of_decide_eq_true rfl⟩)
(.split ⟨148, of_decide_eq_true rfl⟩
(.accept ⟨175, of_decide_eq_true rfl⟩)
(.accept ⟨193, of_decide_eq_true rfl⟩)))
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨954, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1183, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1376, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1377, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1378, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨551, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1379, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1381, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨1382, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨1383, of_decide_eq_true rfl⟩)
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨173, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.accept ⟨177, of_decide_eq_true rfl⟩)
(.accept ⟨195, of_decide_eq_true rfl⟩))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨1222, of_decide_eq_true rfl⟩))
(.reject ⟨1385, of_decide_eq_true rfl⟩))
(.reject ⟨834, of_decide_eq_true rfl⟩))
(.reject ⟨867, of_decide_eq_true rfl⟩))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨811, of_decide_eq_true rfl⟩))
(.reject ⟨781, of_decide_eq_true rfl⟩))
(.reject ⟨1384, of_decide_eq_true rfl⟩)))
(.reject ⟨1055, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨280, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1375, of_decide_eq_true rfl⟩))
(.reject ⟨930, of_decide_eq_true rfl⟩))))))))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.reject ⟨1182, of_decide_eq_true rfl⟩)))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩)))
(.reject ⟨1313, of_decide_eq_true rfl⟩))
(.reject ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨618, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1172, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1173, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨767, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨768, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1174, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1175, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨1177, of_decide_eq_true rfl⟩)
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.accept ⟨178, of_decide_eq_true rfl⟩)
(.accept ⟨196, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨617, of_decide_eq_true rfl⟩)
(.split ⟨148, of_decide_eq_true rfl⟩
(.accept ⟨179, of_decide_eq_true rfl⟩)
(.accept ⟨197, of_decide_eq_true rfl⟩))))
(.reject ⟨1446, of_decide_eq_true rfl⟩)))
(.reject ⟨1176, of_decide_eq_true rfl⟩)))))))
(.reject ⟨268, of_decide_eq_true rfl⟩))))
(.reject ⟨1448, of_decide_eq_true rfl⟩))
(.reject ⟨1347, of_decide_eq_true rfl⟩))))))
(.reject ⟨770, of_decide_eq_true rfl⟩)))
(.reject ⟨1338, of_decide_eq_true rfl⟩))
(.reject ⟨1179, of_decide_eq_true rfl⟩))
(.reject ⟨966, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked195 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390621089321196719133533886056382479550060489950089767492704321371212709183984 cert195 = true := by
  decide +kernel
/-- The coverage subtree at node 196; `checked196` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert196 : Certificate 306 249 1817 := (.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨262, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨386, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨783, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨221, of_decide_eq_true rfl⟩
(.split ⟨237, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨252, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨176, of_decide_eq_true rfl⟩
(.split ⟨177, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨260, of_decide_eq_true rfl⟩
(.split ⟨264, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨258, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨955, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨86, of_decide_eq_true rfl⟩)
(.accept ⟨91, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨142, of_decide_eq_true rfl⟩)
(.accept ⟨146, of_decide_eq_true rfl⟩)))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨87, of_decide_eq_true rfl⟩)
(.accept ⟨92, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨143, of_decide_eq_true rfl⟩)
(.accept ⟨147, of_decide_eq_true rfl⟩)))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩))))
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨954, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1183, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨1184, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1376, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1377, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1378, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨551, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1379, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1381, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨1382, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨1383, of_decide_eq_true rfl⟩)
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨173, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨144, of_decide_eq_true rfl⟩)
(.accept ⟨148, of_decide_eq_true rfl⟩))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨145, of_decide_eq_true rfl⟩)
(.accept ⟨149, of_decide_eq_true rfl⟩))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩)))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨1222, of_decide_eq_true rfl⟩))
(.reject ⟨1385, of_decide_eq_true rfl⟩))
(.reject ⟨834, of_decide_eq_true rfl⟩))
(.reject ⟨867, of_decide_eq_true rfl⟩))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨811, of_decide_eq_true rfl⟩))
(.reject ⟨781, of_decide_eq_true rfl⟩))
(.reject ⟨1384, of_decide_eq_true rfl⟩)))
(.reject ⟨1055, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨280, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1375, of_decide_eq_true rfl⟩)))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.reject ⟨1180, of_decide_eq_true rfl⟩)))))))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.reject ⟨1182, of_decide_eq_true rfl⟩)))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨816, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨817, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨955, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨96, of_decide_eq_true rfl⟩)
(.accept ⟨101, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨150, of_decide_eq_true rfl⟩)
(.accept ⟨154, of_decide_eq_true rfl⟩)))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨97, of_decide_eq_true rfl⟩)
(.accept ⟨102, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨151, of_decide_eq_true rfl⟩)
(.accept ⟨155, of_decide_eq_true rfl⟩)))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩))))
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨954, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1183, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨1184, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1376, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1377, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1378, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨551, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1379, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1381, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨1382, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨1383, of_decide_eq_true rfl⟩)
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨173, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨152, of_decide_eq_true rfl⟩)
(.accept ⟨156, of_decide_eq_true rfl⟩))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨153, of_decide_eq_true rfl⟩)
(.accept ⟨157, of_decide_eq_true rfl⟩))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩)))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨1222, of_decide_eq_true rfl⟩))
(.reject ⟨1385, of_decide_eq_true rfl⟩))
(.reject ⟨834, of_decide_eq_true rfl⟩))
(.reject ⟨867, of_decide_eq_true rfl⟩))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨811, of_decide_eq_true rfl⟩))
(.reject ⟨781, of_decide_eq_true rfl⟩))
(.reject ⟨1384, of_decide_eq_true rfl⟩)))
(.reject ⟨1055, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨280, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1375, of_decide_eq_true rfl⟩)))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.reject ⟨1180, of_decide_eq_true rfl⟩)))))))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.reject ⟨1182, of_decide_eq_true rfl⟩)))
(.reject ⟨932, of_decide_eq_true rfl⟩)))))
(.reject ⟨1313, of_decide_eq_true rfl⟩))
(.reject ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨618, of_decide_eq_true rfl⟩))
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1171, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1172, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1173, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨767, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1174, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1175, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨88, of_decide_eq_true rfl⟩)
(.accept ⟨93, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨617, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨89, of_decide_eq_true rfl⟩)
(.accept ⟨94, of_decide_eq_true rfl⟩))))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨816, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨817, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨98, of_decide_eq_true rfl⟩)
(.accept ⟨103, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨617, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨99, of_decide_eq_true rfl⟩)
(.accept ⟨104, of_decide_eq_true rfl⟩))))
(.reject ⟨932, of_decide_eq_true rfl⟩)))))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨1178, of_decide_eq_true rfl⟩))
(.reject ⟨1176, of_decide_eq_true rfl⟩))))))
(.reject ⟨268, of_decide_eq_true rfl⟩)))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨1269, of_decide_eq_true rfl⟩))
(.reject ⟨776, of_decide_eq_true rfl⟩))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨771, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨772, of_decide_eq_true rfl⟩)
(.split ⟨301, of_decide_eq_true rfl⟩
(.reject ⟨773, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.reject ⟨775, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨955, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.accept ⟨180, of_decide_eq_true rfl⟩)
(.accept ⟨200, of_decide_eq_true rfl⟩))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.accept ⟨181, of_decide_eq_true rfl⟩)
(.accept ⟨201, of_decide_eq_true rfl⟩))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩))))
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨954, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1183, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1376, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1377, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1378, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨551, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1379, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1381, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨1382, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨1383, of_decide_eq_true rfl⟩)
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨173, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.accept ⟨182, of_decide_eq_true rfl⟩)
(.accept ⟨202, of_decide_eq_true rfl⟩))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.accept ⟨183, of_decide_eq_true rfl⟩)
(.accept ⟨203, of_decide_eq_true rfl⟩))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩)))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨1222, of_decide_eq_true rfl⟩))
(.reject ⟨1385, of_decide_eq_true rfl⟩))
(.reject ⟨834, of_decide_eq_true rfl⟩))
(.reject ⟨867, of_decide_eq_true rfl⟩))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨811, of_decide_eq_true rfl⟩))
(.reject ⟨781, of_decide_eq_true rfl⟩))
(.reject ⟨1384, of_decide_eq_true rfl⟩)))
(.reject ⟨1055, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨280, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1375, of_decide_eq_true rfl⟩))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.reject ⟨1180, of_decide_eq_true rfl⟩)))))))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.reject ⟨1182, of_decide_eq_true rfl⟩)))
(.reject ⟨1313, of_decide_eq_true rfl⟩))
(.reject ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨618, of_decide_eq_true rfl⟩))
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1171, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1172, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1173, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨767, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨768, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1174, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1175, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨1177, of_decide_eq_true rfl⟩)
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.accept ⟨184, of_decide_eq_true rfl⟩)
(.accept ⟨204, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨617, of_decide_eq_true rfl⟩)
(.split ⟨148, of_decide_eq_true rfl⟩
(.accept ⟨185, of_decide_eq_true rfl⟩)
(.accept ⟨205, of_decide_eq_true rfl⟩))))
(.reject ⟨1446, of_decide_eq_true rfl⟩)))
(.reject ⟨1176, of_decide_eq_true rfl⟩)))))))
(.reject ⟨268, of_decide_eq_true rfl⟩)))))
(.reject ⟨1448, of_decide_eq_true rfl⟩))
(.reject ⟨1347, of_decide_eq_true rfl⟩))))))
(.reject ⟨770, of_decide_eq_true rfl⟩)))
(.reject ⟨1412, of_decide_eq_true rfl⟩))
(.reject ⟨1280, of_decide_eq_true rfl⟩))
(.reject ⟨1272, of_decide_eq_true rfl⟩))
(.reject ⟨1253, of_decide_eq_true rfl⟩))
(.reject ⟨1214, of_decide_eq_true rfl⟩))
(.reject ⟨874, of_decide_eq_true rfl⟩))
(.reject ⟨872, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨1252, of_decide_eq_true rfl⟩))
(.reject ⟨1211, of_decide_eq_true rfl⟩))
(.reject ⟨1207, of_decide_eq_true rfl⟩))
(.reject ⟨756, of_decide_eq_true rfl⟩))
(.reject ⟨755, of_decide_eq_true rfl⟩))
(.reject ⟨661, of_decide_eq_true rfl⟩))
(.reject ⟨1190, of_decide_eq_true rfl⟩))
(.reject ⟨1101, of_decide_eq_true rfl⟩))
(.reject ⟨681, of_decide_eq_true rfl⟩))
(.reject ⟨995, of_decide_eq_true rfl⟩))
(.reject ⟨993, of_decide_eq_true rfl⟩))
(.reject ⟨878, of_decide_eq_true rfl⟩))
(.reject ⟨877, of_decide_eq_true rfl⟩))
(.reject ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨675, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))
(.reject ⟨334, of_decide_eq_true rfl⟩))
(.reject ⟨784, of_decide_eq_true rfl⟩))
(.reject ⟨132, of_decide_eq_true rfl⟩))))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨376, of_decide_eq_true rfl⟩)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked196 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294222728062696861243015168 8181026503696390621089321196719133533886056382479550060489950089767490343138129777886577136 cert196 = true := by
  decide +kernel
/-- The coverage subtree at node 194; `checked194` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert194 : Certificate 306 249 1817 := .split ⟨71, of_decide_eq_true rfl⟩ cert195 cert196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked194 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390621089321196719133533886056382479550060489950089767490343138129777886577136 cert194 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390621089321196719133533886056382479550060489950089767490343138129777886577136 97777726865715327532191558027824483649879714219277738728564025083294222728062696861243015168 8181026503696390621089321196719133533886056382479550060489950089767492704321371212709183984 ⟨71, of_decide_eq_true rfl⟩ cert195 cert196 (by decide +kernel) checked195 checked196
/-- The coverage subtree at node 197; `checked197` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert197 : Certificate 306 249 1817 := (.reject ⟨991, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked197 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824684517135246593062181473825567728619535642253678275524820992 8181026503696390621089321196718932666630524008695107315228407444442175067763906928782164464 cert197 = true := by
  decide +kernel
/-- The coverage subtree at node 193; `checked193` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert193 : Certificate 306 249 1817 := .split ⟨197, of_decide_eq_true rfl⟩ cert194 cert197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked193 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390621089321196718932666630524008695107315228407444442175067763906928782164464 cert193 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390621089321196718932666630524008695107315228407444442175067763906928782164464 97777726865715327532191558027824684517135246593062181473825567728619535642253678275524820992 8181026503696390621089321196719133533886056382479550060489950089767490343138129777886577136 ⟨197, of_decide_eq_true rfl⟩ cert194 cert197 (by decide +kernel) checked194 checked197
/-- The coverage subtree at node 198; `checked198` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert198 : Certificate 306 249 1817 := (.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨51, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨58, of_decide_eq_true rfl⟩)
(.split ⟨148, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨772, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.reject ⟨775, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨954, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1183, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1376, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1377, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1378, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨551, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1379, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1381, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨1382, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨1383, of_decide_eq_true rfl⟩)
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨173, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨189, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨198, of_decide_eq_true rfl⟩)
(.accept ⟨199, of_decide_eq_true rfl⟩))
(.reject ⟨1338, of_decide_eq_true rfl⟩))
(.reject ⟨966, of_decide_eq_true rfl⟩))
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨262, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨386, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨783, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨237, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨221, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨252, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨176, of_decide_eq_true rfl⟩
(.split ⟨177, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨260, of_decide_eq_true rfl⟩
(.split ⟨264, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨206, of_decide_eq_true rfl⟩)
(.accept ⟨207, of_decide_eq_true rfl⟩))
(.reject ⟨1412, of_decide_eq_true rfl⟩))
(.reject ⟨1280, of_decide_eq_true rfl⟩))
(.reject ⟨1272, of_decide_eq_true rfl⟩))
(.reject ⟨1253, of_decide_eq_true rfl⟩))
(.reject ⟨1214, of_decide_eq_true rfl⟩))
(.reject ⟨874, of_decide_eq_true rfl⟩))
(.reject ⟨872, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨1252, of_decide_eq_true rfl⟩))
(.reject ⟨1211, of_decide_eq_true rfl⟩))
(.reject ⟨1101, of_decide_eq_true rfl⟩))
(.reject ⟨681, of_decide_eq_true rfl⟩))
(.reject ⟨995, of_decide_eq_true rfl⟩))
(.reject ⟨993, of_decide_eq_true rfl⟩))
(.reject ⟨982, of_decide_eq_true rfl⟩))
(.reject ⟨878, of_decide_eq_true rfl⟩))
(.reject ⟨877, of_decide_eq_true rfl⟩))
(.reject ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨675, of_decide_eq_true rfl⟩))
(.reject ⟨661, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))
(.reject ⟨56, of_decide_eq_true rfl⟩))
(.reject ⟨334, of_decide_eq_true rfl⟩))
(.reject ⟨784, of_decide_eq_true rfl⟩))
(.reject ⟨132, of_decide_eq_true rfl⟩))))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨376, of_decide_eq_true rfl⟩))))))
(.reject ⟨1448, of_decide_eq_true rfl⟩))
(.reject ⟨1313, of_decide_eq_true rfl⟩))
(.reject ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨1222, of_decide_eq_true rfl⟩))
(.reject ⟨1385, of_decide_eq_true rfl⟩))
(.reject ⟨834, of_decide_eq_true rfl⟩))
(.reject ⟨867, of_decide_eq_true rfl⟩))
(.reject ⟨781, of_decide_eq_true rfl⟩))
(.reject ⟨1384, of_decide_eq_true rfl⟩)))
(.reject ⟨1055, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨280, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1375, of_decide_eq_true rfl⟩))
(.reject ⟨1208, of_decide_eq_true rfl⟩))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.reject ⟨618, of_decide_eq_true rfl⟩))
(.reject ⟨1173, of_decide_eq_true rfl⟩)))))))
(.reject ⟨865, of_decide_eq_true rfl⟩))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨817, of_decide_eq_true rfl⟩))))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨769, of_decide_eq_true rfl⟩))
(.reject ⟨129, of_decide_eq_true rfl⟩))
(.reject ⟨767, of_decide_eq_true rfl⟩))
(.reject ⟨756, of_decide_eq_true rfl⟩))
(.reject ⟨753, of_decide_eq_true rfl⟩))
(.reject ⟨762, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨265, of_decide_eq_true rfl⟩))
(.reject ⟨61, of_decide_eq_true rfl⟩)))))
(.reject ⟨55, of_decide_eq_true rfl⟩))
(.reject ⟨54, of_decide_eq_true rfl⟩)))
(.reject ⟨52, of_decide_eq_true rfl⟩)))
(.reject ⟨47, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked198 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420424704 8181026503696390621089321196718932666630524008695107315228407444442175067763906928782148080 cert198 = true := by
  decide +kernel
/-- The coverage subtree at node 192; `checked192` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert192 : Certificate 306 249 1817 := .split ⟨14, of_decide_eq_true rfl⟩ cert193 cert198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked192 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390621089321196718932666630524008695107315228407444442175067763906928782148080 cert192 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390621089321196718932666630524008695107315228407444442175067763906928782148080 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420424704 8181026503696390621089321196718932666630524008695107315228407444442175067763906928782164464 ⟨14, of_decide_eq_true rfl⟩ cert193 cert198 (by decide +kernel) checked193 checked198
/-- The coverage subtree at node 199; `checked199` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert199 : Certificate 306 249 1817 := (.reject ⟨1240, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked199 : Certificate.checkMask projection candidates clauses 97777726865715327758347982319457677836541794314371308754481963883373447006445049191875739648 8181026503696390394932896905085738479968443913601537289310468644362948428198313163326816752 cert199 = true := by
  decide +kernel
/-- The coverage subtree at node 191; `checked191` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert191 : Certificate 306 249 1817 := .split ⟨247, of_decide_eq_true rfl⟩ cert192 cert199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked191 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390394932896905085738479968443913601537289310468644362948428198313163326816752 cert191 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390394932896905085738479968443913601537289310468644362948428198313163326816752 97777726865715327758347982319457677836541794314371308754481963883373447006445049191875739648 8181026503696390621089321196718932666630524008695107315228407444442175067763906928782148080 ⟨247, of_decide_eq_true rfl⟩ cert192 cert199 (by decide +kernel) checked192 checked199
/-- The coverage subtree at node 200; `checked200` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert200 : Certificate 306 249 1817 := (.reject ⟨637, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked200 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728896332082240449335105407191490494464 8181026503696390394932896905085738479968443913601537288978161645416719459972361398256730608 cert200 = true := by
  decide +kernel
/-- The coverage subtree at node 190; `checked190` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert190 : Certificate 306 249 1817 := .split ⟨118, of_decide_eq_true rfl⟩ cert191 cert200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked190 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390394932896905085738479968443913601537288978161645416719459972361398256730608 cert190 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390394932896905085738479968443913601537288978161645416719459972361398256730608 97777726865715327532191558027824483649879714219277738728896332082240449335105407191490494464 8181026503696390394932896905085738479968443913601537289310468644362948428198313163326816752 ⟨118, of_decide_eq_true rfl⟩ cert191 cert200 (by decide +kernel) checked191 checked200
/-- The coverage subtree at node 201; `checked201` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert201 : Certificate 306 249 1817 := (.reject ⟨911, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked201 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483674399642873131960462297577517699167304779281381358043136 8181026503696390394932896905085738455448515259747315555244609211011772522072535443319095792 cert201 = true := by
  decide +kernel
/-- The coverage subtree at node 189; `checked189` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert189 : Certificate 306 249 1817 := .split ⟨184, of_decide_eq_true rfl⟩ cert190 cert201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked189 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390394932896905085738455448515259747315555244609211011772522072535443319095792 cert189 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390394932896905085738455448515259747315555244609211011772522072535443319095792 97777726865715327532191558027824483674399642873131960462297577517699167304779281381358043136 8181026503696390394932896905085738479968443913601537288978161645416719459972361398256730608 ⟨184, of_decide_eq_true rfl⟩ cert190 cert201 (by decide +kernel) checked190 checked201
/-- The coverage subtree at node 202; `checked202` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert202 : Certificate 306 249 1817 := (.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨149, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨150, of_decide_eq_true rfl⟩)
(.split ⟨172, of_decide_eq_true rfl⟩
(.reject ⟨151, of_decide_eq_true rfl⟩)
(.split ⟨189, of_decide_eq_true rfl⟩
(.reject ⟨152, of_decide_eq_true rfl⟩)
(.split ⟨199, of_decide_eq_true rfl⟩
(.reject ⟨153, of_decide_eq_true rfl⟩)
(.split ⟨237, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨155, of_decide_eq_true rfl⟩)
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨386, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨783, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.reject ⟨998, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.reject ⟨880, of_decide_eq_true rfl⟩)
(.split ⟨262, of_decide_eq_true rfl⟩
(.reject ⟨881, of_decide_eq_true rfl⟩)
(.split ⟨198, of_decide_eq_true rfl⟩
(.reject ⟨999, of_decide_eq_true rfl⟩)
(.split ⟨260, of_decide_eq_true rfl⟩
(.reject ⟨1005, of_decide_eq_true rfl⟩)
(.split ⟨152, of_decide_eq_true rfl⟩
(.reject ⟨1190, of_decide_eq_true rfl⟩)
(.split ⟨295, of_decide_eq_true rfl⟩
(.reject ⟨789, of_decide_eq_true rfl⟩)
(.split ⟨243, of_decide_eq_true rfl⟩
(.reject ⟨1191, of_decide_eq_true rfl⟩)
(.split ⟨239, of_decide_eq_true rfl⟩
(.reject ⟨1205, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.reject ⟨1214, of_decide_eq_true rfl⟩)
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨872, of_decide_eq_true rfl⟩)
(.split ⟨252, of_decide_eq_true rfl⟩
(.reject ⟨0, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨1252, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨258, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨955, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨106, of_decide_eq_true rfl⟩)
(.accept ⟨111, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨158, of_decide_eq_true rfl⟩)
(.accept ⟨162, of_decide_eq_true rfl⟩)))
(.reject ⟨1211, of_decide_eq_true rfl⟩))
(.reject ⟨837, of_decide_eq_true rfl⟩))
(.reject ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨107, of_decide_eq_true rfl⟩)
(.accept ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨159, of_decide_eq_true rfl⟩)
(.accept ⟨163, of_decide_eq_true rfl⟩)))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩))))
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨954, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨222, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1183, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨1184, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1376, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1377, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1378, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨551, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1379, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1381, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨1382, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨1383, of_decide_eq_true rfl⟩)
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨173, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨160, of_decide_eq_true rfl⟩)
(.accept ⟨164, of_decide_eq_true rfl⟩))
(.reject ⟨1211, of_decide_eq_true rfl⟩))
(.reject ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨161, of_decide_eq_true rfl⟩)
(.accept ⟨165, of_decide_eq_true rfl⟩))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩)))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨1222, of_decide_eq_true rfl⟩))
(.reject ⟨1385, of_decide_eq_true rfl⟩))
(.reject ⟨834, of_decide_eq_true rfl⟩))
(.reject ⟨867, of_decide_eq_true rfl⟩))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨811, of_decide_eq_true rfl⟩))
(.reject ⟨781, of_decide_eq_true rfl⟩))
(.reject ⟨1384, of_decide_eq_true rfl⟩)))
(.reject ⟨1055, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨280, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1375, of_decide_eq_true rfl⟩)))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.reject ⟨837, of_decide_eq_true rfl⟩))
(.reject ⟨548, of_decide_eq_true rfl⟩))
(.reject ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))
(.reject ⟨171, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))
(.reject ⟨1180, of_decide_eq_true rfl⟩)))))))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.reject ⟨1182, of_decide_eq_true rfl⟩)))
(.reject ⟨1239, of_decide_eq_true rfl⟩))
(.reject ⟨910, of_decide_eq_true rfl⟩))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨816, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨955, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.accept ⟨116, of_decide_eq_true rfl⟩)
(.accept ⟨166, of_decide_eq_true rfl⟩))
(.reject ⟨1211, of_decide_eq_true rfl⟩))
(.reject ⟨837, of_decide_eq_true rfl⟩))
(.reject ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.accept ⟨117, of_decide_eq_true rfl⟩)
(.accept ⟨167, of_decide_eq_true rfl⟩))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩)))
(.reject ⟨1238, of_decide_eq_true rfl⟩))
(.reject ⟨909, of_decide_eq_true rfl⟩))
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨953, of_decide_eq_true rfl⟩)
(.split ⟨246, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨164, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨222, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.accept ⟨121, of_decide_eq_true rfl⟩)
(.accept ⟨170, of_decide_eq_true rfl⟩))
(.reject ⟨1211, of_decide_eq_true rfl⟩))
(.reject ⟨837, of_decide_eq_true rfl⟩))
(.reject ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.accept ⟨122, of_decide_eq_true rfl⟩)
(.accept ⟨171, of_decide_eq_true rfl⟩))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩)))
(.reject ⟨170, of_decide_eq_true rfl⟩))
(.reject ⟨1372, of_decide_eq_true rfl⟩))
(.reject ⟨1241, of_decide_eq_true rfl⟩))
(.reject ⟨548, of_decide_eq_true rfl⟩))
(.reject ⟨1122, of_decide_eq_true rfl⟩))
(.reject ⟨859, of_decide_eq_true rfl⟩))
(.reject ⟨849, of_decide_eq_true rfl⟩))
(.reject ⟨1045, of_decide_eq_true rfl⟩))
(.reject ⟨449, of_decide_eq_true rfl⟩))
(.reject ⟨550, of_decide_eq_true rfl⟩))
(.reject ⟨1237, of_decide_eq_true rfl⟩)))
(.reject ⟨646, of_decide_eq_true rfl⟩))
(.reject ⟨1347, of_decide_eq_true rfl⟩))))
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨954, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨222, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1183, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨1184, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1376, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1377, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1378, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨551, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1379, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1381, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨1382, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨1383, of_decide_eq_true rfl⟩)
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨173, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨168, of_decide_eq_true rfl⟩)
(.accept ⟨172, of_decide_eq_true rfl⟩))
(.reject ⟨1211, of_decide_eq_true rfl⟩))
(.reject ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨169, of_decide_eq_true rfl⟩)
(.accept ⟨173, of_decide_eq_true rfl⟩))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩)))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨1222, of_decide_eq_true rfl⟩))
(.reject ⟨1385, of_decide_eq_true rfl⟩))
(.reject ⟨834, of_decide_eq_true rfl⟩))
(.reject ⟨867, of_decide_eq_true rfl⟩))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨811, of_decide_eq_true rfl⟩))
(.reject ⟨781, of_decide_eq_true rfl⟩))
(.reject ⟨1384, of_decide_eq_true rfl⟩)))
(.reject ⟨1055, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨280, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1375, of_decide_eq_true rfl⟩)))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.reject ⟨915, of_decide_eq_true rfl⟩))
(.reject ⟨837, of_decide_eq_true rfl⟩))
(.reject ⟨548, of_decide_eq_true rfl⟩))
(.reject ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))
(.reject ⟨171, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))
(.reject ⟨1180, of_decide_eq_true rfl⟩)))))))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.reject ⟨1182, of_decide_eq_true rfl⟩)))))
(.reject ⟨1313, of_decide_eq_true rfl⟩))
(.reject ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨640, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨618, of_decide_eq_true rfl⟩))
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1171, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1172, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1173, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1174, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1175, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨108, of_decide_eq_true rfl⟩)
(.accept ⟨113, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨617, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨109, of_decide_eq_true rfl⟩)
(.accept ⟨114, of_decide_eq_true rfl⟩))))
(.reject ⟨1239, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨910, of_decide_eq_true rfl⟩))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨816, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨118, of_decide_eq_true rfl⟩)
(.accept ⟨119, of_decide_eq_true rfl⟩))
(.reject ⟨1238, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨909, of_decide_eq_true rfl⟩))
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨953, of_decide_eq_true rfl⟩)
(.split ⟨246, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨164, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨222, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨123, of_decide_eq_true rfl⟩)
(.accept ⟨124, of_decide_eq_true rfl⟩))
(.reject ⟨170, of_decide_eq_true rfl⟩))
(.reject ⟨1372, of_decide_eq_true rfl⟩))
(.reject ⟨1241, of_decide_eq_true rfl⟩))
(.reject ⟨548, of_decide_eq_true rfl⟩))
(.reject ⟨1122, of_decide_eq_true rfl⟩))
(.reject ⟨859, of_decide_eq_true rfl⟩))
(.reject ⟨849, of_decide_eq_true rfl⟩))
(.reject ⟨1045, of_decide_eq_true rfl⟩))
(.reject ⟨449, of_decide_eq_true rfl⟩))
(.reject ⟨550, of_decide_eq_true rfl⟩))
(.reject ⟨1237, of_decide_eq_true rfl⟩)))
(.reject ⟨646, of_decide_eq_true rfl⟩))
(.reject ⟨1347, of_decide_eq_true rfl⟩)))))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨1178, of_decide_eq_true rfl⟩))
(.reject ⟨1176, of_decide_eq_true rfl⟩)))))
(.reject ⟨268, of_decide_eq_true rfl⟩)))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨1269, of_decide_eq_true rfl⟩))
(.reject ⟨757, of_decide_eq_true rfl⟩))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨156, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨771, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨772, of_decide_eq_true rfl⟩)
(.split ⟨301, of_decide_eq_true rfl⟩
(.reject ⟨773, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.reject ⟨775, of_decide_eq_true rfl⟩)
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨955, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨186, of_decide_eq_true rfl⟩)
(.accept ⟨187, of_decide_eq_true rfl⟩)))
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨954, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨222, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1183, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1376, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1377, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1378, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨551, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1379, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1381, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨1382, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨1383, of_decide_eq_true rfl⟩)
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨173, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨188, of_decide_eq_true rfl⟩)
(.accept ⟨189, of_decide_eq_true rfl⟩))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨1222, of_decide_eq_true rfl⟩))
(.reject ⟨1385, of_decide_eq_true rfl⟩))
(.reject ⟨834, of_decide_eq_true rfl⟩))
(.reject ⟨867, of_decide_eq_true rfl⟩))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨811, of_decide_eq_true rfl⟩))
(.reject ⟨781, of_decide_eq_true rfl⟩))
(.reject ⟨1384, of_decide_eq_true rfl⟩)))
(.reject ⟨1055, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨280, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1375, of_decide_eq_true rfl⟩))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.reject ⟨837, of_decide_eq_true rfl⟩))
(.reject ⟨548, of_decide_eq_true rfl⟩))
(.reject ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))
(.reject ⟨171, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))
(.reject ⟨1180, of_decide_eq_true rfl⟩)))))))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.reject ⟨1182, of_decide_eq_true rfl⟩)))
(.reject ⟨1313, of_decide_eq_true rfl⟩))
(.reject ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨618, of_decide_eq_true rfl⟩))
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1171, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1172, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1173, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨768, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1174, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1175, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨190, of_decide_eq_true rfl⟩)
(.accept ⟨191, of_decide_eq_true rfl⟩))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1176, of_decide_eq_true rfl⟩))))))
(.reject ⟨268, of_decide_eq_true rfl⟩)))))
(.reject ⟨1448, of_decide_eq_true rfl⟩))
(.reject ⟨1347, of_decide_eq_true rfl⟩))
(.reject ⟨1239, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨910, of_decide_eq_true rfl⟩))))))
(.reject ⟨770, of_decide_eq_true rfl⟩)))))))))))))))))
(.reject ⟨982, of_decide_eq_true rfl⟩))
(.reject ⟨932, of_decide_eq_true rfl⟩))
(.reject ⟨132, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨157, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨49, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked202 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879464222513430528 8181026503696390394932896905085738455448515259747315555244609211011772522072526647226073584 cert202 = true := by
  decide +kernel
/-- The coverage subtree at node 188; `checked188` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert188 : Certificate 306 249 1817 := .split ⟨43, of_decide_eq_true rfl⟩ cert189 cert202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked188 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390394932896905085738455448515259747315555244609211011772522072526647226073584 cert188 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390394932896905085738455448515259747315555244609211011772522072526647226073584 97777726865715327532191558027824483649879714219277738728564025083294220366879464222513430528 8181026503696390394932896905085738455448515259747315555244609211011772522072535443319095792 ⟨43, of_decide_eq_true rfl⟩ cert189 cert202 (by decide +kernel) checked189 checked202
/-- The coverage subtree at node 203; `checked203` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert203 : Certificate 306 249 1817 := (.reject ⟨1209, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked203 : Certificate.checkMask projection candidates clauses 97777726865715327533958405092602867979463011720020657244391508980169839325001061627713028096 8181026503696390393166049840307354125865217759004397039417125314136153563950920445933453808 cert203 = true := by
  decide +kernel
/-- The coverage subtree at node 187; `checked187` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert187 : Certificate 306 249 1817 := .split ⟨240, of_decide_eq_true rfl⟩ cert188 cert203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked187 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393166049840307354125865217759004397039417125314136153563950920445933453808 cert187 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393166049840307354125865217759004397039417125314136153563950920445933453808 97777726865715327533958405092602867979463011720020657244391508980169839325001061627713028096 8181026503696390394932896905085738455448515259747315555244609211011772522072526647226073584 ⟨240, of_decide_eq_true rfl⟩ cert188 cert203 (by decide +kernel) checked188 checked203
/-- The coverage subtree at node 204; `checked204` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert204 : Certificate 306 249 1817 := (.reject ⟨1147, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked204 : Certificate.checkMask projection candidates clauses 97777726865715327532192420746117832470353143563760523356745581471915741665198850741948383232 8181026503696390393165187122014005305391788414521612411235568925514632265631525130405478896 cert204 = true := by
  decide +kernel
/-- The coverage subtree at node 186; `checked186` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert186 : Certificate 306 249 1817 := .split ⟨229, of_decide_eq_true rfl⟩ cert187 cert204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked186 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393165187122014005305391788414521612411235568925514632265631525130405478896 cert186 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393165187122014005305391788414521612411235568925514632265631525130405478896 97777726865715327532192420746117832470353143563760523356745581471915741665198850741948383232 8181026503696390393166049840307354125865217759004397039417125314136153563950920445933453808 ⟨229, of_decide_eq_true rfl⟩ cert187 cert204 (by decide +kernel) checked187 checked204
/-- The coverage subtree at node 205; `checked205` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert205 : Certificate 306 249 1817 := (.reject ⟨1132, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked205 : Certificate.checkMask projection candidates clauses 97777726865715327532191611947717817951159303553307912767825372357583065448024417633640906752 8181026503696390393165133202120671004112199080491438371974221651225787184486562923184980464 cert205 = true := by
  decide +kernel
/-- The coverage subtree at node 185; `checked185` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert185 : Certificate 306 249 1817 := .split ⟨225, of_decide_eq_true rfl⟩ cert186 cert205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked185 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393165133202120671004112199080491438371974221651225787184486562923184980464 cert185 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393165133202120671004112199080491438371974221651225787184486562923184980464 97777726865715327532191611947717817951159303553307912767825372357583065448024417633640906752 8181026503696390393165187122014005305391788414521612411235568925514632265631525130405478896 ⟨225, of_decide_eq_true rfl⟩ cert186 cert205 (by decide +kernel) checked186 checked205
/-- The coverage subtree at node 206; `checked206` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert206 : Certificate 306 249 1817 := (.reject ⟨862, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked206 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649882707374630992417740506229831623314503710776268423168 8181026503696390393165133202120671004109205925138184682797740504688384236862307573336965616 cert206 = true := by
  decide +kernel
/-- The coverage subtree at node 184; `checked184` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert184 : Certificate 306 249 1817 := .split ⟨171, of_decide_eq_true rfl⟩ cert185 cert206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked184 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393165133202120671004109205925138184682797740504688384236862307573336965616 cert184 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393165133202120671004109205925138184682797740504688384236862307573336965616 97777726865715327532191558027824483649882707374630992417740506229831623314503710776268423168 8181026503696390393165133202120671004112199080491438371974221651225787184486562923184980464 ⟨171, of_decide_eq_true rfl⟩ cert185 cert206 (by decide +kernel) checked185 checked206
/-- The coverage subtree at node 207; `checked207` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert207 : Certificate 306 249 1817 := (.reject ⟨858, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked207 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649880088363696895439711085226611395735332487345151410176 8181026503696390393165133202120671004108831780719027971650680361371208868409275654605963760 cert207 = true := by
  decide +kernel
/-- The coverage subtree at node 183; `checked183` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert183 : Certificate 306 249 1817 := .split ⟨168, of_decide_eq_true rfl⟩ cert184 cert207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked183 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393165133202120671004108831780719027971650680361371208868409275654605963760 cert183 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393165133202120671004108831780719027971650680361371208868409275654605963760 97777726865715327532191558027824483649880088363696895439711085226611395735332487345151410176 8181026503696390393165133202120671004109205925138184682797740504688384236862307573336965616 ⟨168, of_decide_eq_true rfl⟩ cert184 cert207 (by decide +kernel) checked184 checked207
/-- The coverage subtree at node 208; `checked208` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert208 : Certificate 306 249 1817 := (.reject ⟨856, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked208 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879901291487317084137555154952808051105971385785909248 8181026503696390393165133202120671004108644708509449616077150289712621184182759695240462832 cert208 = true := by
  decide +kernel
/-- The coverage subtree at node 182; `checked182` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert182 : Certificate 306 249 1817 := .split ⟨167, of_decide_eq_true rfl⟩ cert183 cert208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked182 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393165133202120671004108644708509449616077150289712621184182759695240462832 cert182 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393165133202120671004108644708509449616077150289712621184182759695240462832 97777726865715327532191558027824483649879901291487317084137555154952808051105971385785909248 8181026503696390393165133202120671004108831780719027971650680361371208868409275654605963760 ⟨167, of_decide_eq_true rfl⟩ cert183 cert208 (by decide +kernel) checked183 checked208
/-- The coverage subtree at node 209; `checked209` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert209 : Certificate 306 249 1817 := (.reject ⟨848, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked209 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879725911290837375787370712772882097143612673880752128 8181026503696390393165133202120671004108633016496350968853804660233959453918602447780119024 cert209 = true := by
  decide +kernel
/-- The coverage subtree at node 181; `checked181` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert181 : Certificate 306 249 1817 := .split ⟨163, of_decide_eq_true rfl⟩ cert182 cert209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked181 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393165133202120671004108633016496350968853804660233959453918602447780119024 cert181 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393165133202120671004108633016496350968853804660233959453918602447780119024 97777726865715327532191558027824483649879725911290837375787370712772882097143612673880752128 8181026503696390393165133202120671004108644708509449616077150289712621184182759695240462832 ⟨163, of_decide_eq_true rfl⟩ cert182 cert209 (by decide +kernel) checked182 checked209
/-- The coverage subtree at node 210; `checked210` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert210 : Certificate 306 249 1817 := (.reject ⟨854, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked210 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879807755382527906350790119123514208992713406103158784 8181026503696390393165133202120671004108539480391561791067039624404665611805344468097368560 cert210 = true := by
  decide +kernel
/-- The coverage subtree at node 180; `checked180` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert180 : Certificate 306 249 1817 := .split ⟨166, of_decide_eq_true rfl⟩ cert181 cert210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked180 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393165133202120671004108539480391561791067039624404665611805344468097368560 cert180 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393165133202120671004108539480391561791067039624404665611805344468097368560 97777726865715327532191558027824483649879807755382527906350790119123514208992713406103158784 8181026503696390393165133202120671004108633016496350968853804660233959453918602447780119024 ⟨166, of_decide_eq_true rfl⟩ cert181 cert210 (by decide +kernel) checked181 checked210
/-- The coverage subtree at node 211; `checked211` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert211 : Certificate 306 249 1817 := (.reject ⟨843, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked211 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879717142281013390369861490663885799445494738285494272 8181026503696390393165133202120671004108536557388287129261203217035000179239305156232282608 cert211 = true := by
  decide +kernel
/-- The coverage subtree at node 179; `checked179` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert179 : Certificate 306 249 1817 := .split ⟨161, of_decide_eq_true rfl⟩ cert180 cert211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked179 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393165133202120671004108536557388287129261203217035000179239305156232282608 cert179 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393165133202120671004108536557388287129261203217035000179239305156232282608 97777726865715327532191558027824483649879717142281013390369861490663885799445494738285494272 8181026503696390393165133202120671004108539480391561791067039624404665611805344468097368560 ⟨161, of_decide_eq_true rfl⟩ cert180 cert211 (by decide +kernel) checked180 checked211
/-- The coverage subtree at node 212; `checked212` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert212 : Certificate 306 249 1817 := (.reject ⟨842, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked212 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879715680779376059466943286979053083162475082352951296 8181026503696390393165133202120671004108535095886649798358285013350167462956285500299739632 cert212 = true := by
  decide +kernel
/-- The coverage subtree at node 178; `checked178` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert178 : Certificate 306 249 1817 := .split ⟨160, of_decide_eq_true rfl⟩ cert179 cert212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked178 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393165133202120671004108535095886649798358285013350167462956285500299739632 cert178 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393165133202120671004108535095886649798358285013350167462956285500299739632 97777726865715327532191558027824483649879715680779376059466943286979053083162475082352951296 8181026503696390393165133202120671004108536557388287129261203217035000179239305156232282608 ⟨160, of_decide_eq_true rfl⟩ cert179 cert212 (by decide +kernel) checked179 checked212
/-- The coverage subtree at node 213; `checked213` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert213 : Certificate 306 249 1817 := (.reject ⟨851, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked213 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879760987330133317457407601208867287936084416261783552 8181026503696390393165133202120671004108488327834255209464902495435520541899656510458364400 cert213 = true := by
  decide +kernel
/-- The coverage subtree at node 177; `checked177` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert177 : Certificate 306 249 1817 := .split ⟨165, of_decide_eq_true rfl⟩ cert178 cert213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked177 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393165133202120671004108488327834255209464902495435520541899656510458364400 cert177 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393165133202120671004108488327834255209464902495435520541899656510458364400 97777726865715327532191558027824483649879760987330133317457407601208867287936084416261783552 8181026503696390393165133202120671004108535095886649798358285013350167462956285500299739632 ⟨165, of_decide_eq_true rfl⟩ cert178 cert213 (by decide +kernel) checked178 checked213
/-- The coverage subtree at node 214; `checked214` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert214 : Certificate 306 249 1817 := (.reject ⟨446, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked214 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083295429292699070055595114496 8181026503696390393165133202120671004108488327834255209464902495434311616080041881283658224 cert214 = true := by
  decide +kernel
/-- The coverage subtree at node 176; `checked176` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert176 : Certificate 306 249 1817 := .split ⟨80, of_decide_eq_true rfl⟩ cert177 cert214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked176 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393165133202120671004108488327834255209464902495434311616080041881283658224 cert176 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393165133202120671004108488327834255209464902495434311616080041881283658224 97777726865715327532191558027824483649879714219277738728564025083295429292699070055595114496 8181026503696390393165133202120671004108488327834255209464902495435520541899656510458364400 ⟨80, of_decide_eq_true rfl⟩ cert177 cert214 (by decide +kernel) checked177 checked214
/-- The coverage subtree at node 215; `checked215` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert215 : Certificate 306 249 1817 := (.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨594, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨595, of_decide_eq_true rfl⟩)
(.split ⟨290, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨293, of_decide_eq_true rfl⟩
(.reject ⟨597, of_decide_eq_true rfl⟩)
(.split ⟨300, of_decide_eq_true rfl⟩
(.reject ⟨598, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨606, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨617, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.reject ⟨618, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1051, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1172, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1173, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨767, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨258, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨189, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨70, of_decide_eq_true rfl⟩)
(.accept ⟨75, of_decide_eq_true rfl⟩))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨816, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨817, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨80, of_decide_eq_true rfl⟩)
(.accept ⟨85, of_decide_eq_true rfl⟩))
(.reject ⟨932, of_decide_eq_true rfl⟩)))))
(.reject ⟨1338, of_decide_eq_true rfl⟩))
(.reject ⟨1179, of_decide_eq_true rfl⟩))
(.reject ⟨966, of_decide_eq_true rfl⟩))
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨262, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨386, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨783, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨221, of_decide_eq_true rfl⟩
(.split ⟨225, of_decide_eq_true rfl⟩
(.split ⟨240, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1171, of_decide_eq_true rfl⟩)
(.split ⟨237, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨252, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨176, of_decide_eq_true rfl⟩
(.split ⟨177, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨260, of_decide_eq_true rfl⟩
(.split ⟨264, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨90, of_decide_eq_true rfl⟩)
(.accept ⟨95, of_decide_eq_true rfl⟩))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨816, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨817, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨100, of_decide_eq_true rfl⟩)
(.accept ⟨105, of_decide_eq_true rfl⟩))
(.reject ⟨932, of_decide_eq_true rfl⟩)))))
(.reject ⟨1412, of_decide_eq_true rfl⟩))
(.reject ⟨1280, of_decide_eq_true rfl⟩))
(.reject ⟨1272, of_decide_eq_true rfl⟩))
(.reject ⟨1253, of_decide_eq_true rfl⟩))
(.reject ⟨1214, of_decide_eq_true rfl⟩))
(.reject ⟨874, of_decide_eq_true rfl⟩))
(.reject ⟨872, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨1252, of_decide_eq_true rfl⟩))
(.reject ⟨1211, of_decide_eq_true rfl⟩))
(.reject ⟨1207, of_decide_eq_true rfl⟩))
(.reject ⟨755, of_decide_eq_true rfl⟩))
(.reject ⟨661, of_decide_eq_true rfl⟩))
(.reject ⟨1190, of_decide_eq_true rfl⟩)))
(.reject ⟨380, of_decide_eq_true rfl⟩))
(.reject ⟨1130, of_decide_eq_true rfl⟩))
(.reject ⟨1101, of_decide_eq_true rfl⟩))
(.reject ⟨681, of_decide_eq_true rfl⟩))
(.reject ⟨995, of_decide_eq_true rfl⟩))
(.reject ⟨993, of_decide_eq_true rfl⟩))
(.reject ⟨878, of_decide_eq_true rfl⟩))
(.reject ⟨877, of_decide_eq_true rfl⟩))
(.reject ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨675, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))
(.reject ⟨334, of_decide_eq_true rfl⟩))
(.reject ⟨784, of_decide_eq_true rfl⟩))
(.reject ⟨132, of_decide_eq_true rfl⟩))))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨376, of_decide_eq_true rfl⟩))))))
(.reject ⟨1240, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨911, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨146, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨77, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨115, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨114, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨116, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨149, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨150, of_decide_eq_true rfl⟩)
(.split ⟨172, of_decide_eq_true rfl⟩
(.reject ⟨151, of_decide_eq_true rfl⟩)
(.split ⟨189, of_decide_eq_true rfl⟩
(.reject ⟨152, of_decide_eq_true rfl⟩)
(.split ⟨199, of_decide_eq_true rfl⟩
(.reject ⟨153, of_decide_eq_true rfl⟩)
(.split ⟨237, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨155, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨386, of_decide_eq_true rfl⟩)
(.split ⟨299, of_decide_eq_true rfl⟩
(.reject ⟨589, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨783, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.reject ⟨998, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.reject ⟨880, of_decide_eq_true rfl⟩)
(.split ⟨262, of_decide_eq_true rfl⟩
(.reject ⟨881, of_decide_eq_true rfl⟩)
(.split ⟨198, of_decide_eq_true rfl⟩
(.reject ⟨999, of_decide_eq_true rfl⟩)
(.split ⟨260, of_decide_eq_true rfl⟩
(.reject ⟨1005, of_decide_eq_true rfl⟩)
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1171, of_decide_eq_true rfl⟩)
(.split ⟨152, of_decide_eq_true rfl⟩
(.reject ⟨1190, of_decide_eq_true rfl⟩)
(.split ⟨295, of_decide_eq_true rfl⟩
(.reject ⟨789, of_decide_eq_true rfl⟩)
(.split ⟨243, of_decide_eq_true rfl⟩
(.reject ⟨1191, of_decide_eq_true rfl⟩)
(.split ⟨239, of_decide_eq_true rfl⟩
(.reject ⟨1205, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.reject ⟨1214, of_decide_eq_true rfl⟩)
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨872, of_decide_eq_true rfl⟩)
(.split ⟨252, of_decide_eq_true rfl⟩
(.reject ⟨0, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨1252, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.accept ⟨110, of_decide_eq_true rfl⟩)
(.accept ⟨120, of_decide_eq_true rfl⟩))
(.reject ⟨1238, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨909, of_decide_eq_true rfl⟩))
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨953, of_decide_eq_true rfl⟩)
(.split ⟨246, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨164, of_decide_eq_true rfl⟩
(.split ⟨165, of_decide_eq_true rfl⟩
(.split ⟨160, of_decide_eq_true rfl⟩
(.split ⟨161, of_decide_eq_true rfl⟩
(.split ⟨166, of_decide_eq_true rfl⟩
(.split ⟨163, of_decide_eq_true rfl⟩
(.split ⟨167, of_decide_eq_true rfl⟩
(.split ⟨168, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨222, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨21, of_decide_eq_true rfl⟩
(.split ⟨255, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.accept ⟨115, of_decide_eq_true rfl⟩)
(.accept ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨170, of_decide_eq_true rfl⟩))
(.reject ⟨1372, of_decide_eq_true rfl⟩))
(.reject ⟨1261, of_decide_eq_true rfl⟩))
(.reject ⟨1332, of_decide_eq_true rfl⟩))
(.reject ⟨1241, of_decide_eq_true rfl⟩))
(.reject ⟨548, of_decide_eq_true rfl⟩))
(.reject ⟨1122, of_decide_eq_true rfl⟩))
(.reject ⟨864, of_decide_eq_true rfl⟩))
(.reject ⟨859, of_decide_eq_true rfl⟩))
(.reject ⟨858, of_decide_eq_true rfl⟩))
(.reject ⟨856, of_decide_eq_true rfl⟩))
(.reject ⟨848, of_decide_eq_true rfl⟩))
(.reject ⟨854, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩))
(.reject ⟨842, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨849, of_decide_eq_true rfl⟩))
(.reject ⟨1045, of_decide_eq_true rfl⟩))
(.reject ⟨449, of_decide_eq_true rfl⟩))
(.reject ⟨550, of_decide_eq_true rfl⟩))
(.reject ⟨1237, of_decide_eq_true rfl⟩)))
(.reject ⟨646, of_decide_eq_true rfl⟩))
(.reject ⟨607, of_decide_eq_true rfl⟩)))))))))))))))))
(.reject ⟨932, of_decide_eq_true rfl⟩))
(.reject ⟨132, of_decide_eq_true rfl⟩))))))))))))))))))))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨1269, of_decide_eq_true rfl⟩))
(.reject ⟨1176, of_decide_eq_true rfl⟩))))))
(.reject ⟨776, of_decide_eq_true rfl⟩))
(.reject ⟨772, of_decide_eq_true rfl⟩))
(.reject ⟨757, of_decide_eq_true rfl⟩))
(.reject ⟨760, of_decide_eq_true rfl⟩))
(.reject ⟨766, of_decide_eq_true rfl⟩)))
(.reject ⟨273, of_decide_eq_true rfl⟩)))
(.reject ⟨610, of_decide_eq_true rfl⟩)))
(.reject ⟨603, of_decide_eq_true rfl⟩))
(.reject ⟨52, of_decide_eq_true rfl⟩)))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked215 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564106212932634973561151215425552384 8181026503696390393165133202120671004108488327834255209464821365795897009398346092278514160 cert215 = true := by
  decide +kernel
/-- The coverage subtree at node 175; `checked175` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert175 : Certificate 306 249 1817 := .split ⟨106, of_decide_eq_true rfl⟩ cert176 cert215
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked175 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393165133202120671004108488327834255209464821365795897009398346092278514160 cert175 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 8181026503696390393165133202120671004108488327834255209464821365795897009398346092278514160 97777726865715327532191558027824483649879714219277738728564106212932634973561151215425552384 8181026503696390393165133202120671004108488327834255209464902495434311616080041881283658224 ⟨106, of_decide_eq_true rfl⟩ cert176 cert215 (by decide +kernel) checked176 checked215
/-- The coverage subtree at node 216; `checked216` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert216 : Certificate 306 249 1817 := (.reject ⟨1453, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked216 : Certificate.checkMask projection candidates clauses 105925870771053271877265340781461996294085587793941483731108586880711745565932802251153997824 32882598358446048091350448483158359902614753170510206920259568378371810344999267544924656 cert216 = true := by
  decide +kernel
/-- The coverage subtree at node 174; `checked174` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert174 : Certificate 306 249 1817 := .split ⟨302, of_decide_eq_true rfl⟩ cert175 cert216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked174 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 32882598358446048091350448483158359902614753170510206920259568378371810344999267544924656 cert174 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 32882598358446048091350448483158359902614753170510206920259568378371810344999267544924656 105925870771053271877265340781461996294085587793941483731108586880711745565932802251153997824 8181026503696390393165133202120671004108488327834255209464821365795897009398346092278514160 ⟨302, of_decide_eq_true rfl⟩ cert175 cert216 (by decide +kernel) checked175 checked216
/-- The coverage subtree at node 217; `checked217` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert217 : Certificate 306 249 1817 := (.reject ⟨1428, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked217 : Certificate.checkMask projection candidates clauses 97809555552845553877289502491705880183646143412928768982480214777815382574688257562454523904 1053911228219702993405984601761826136185559519479953004069873857209602536197131510809072 cert217 = true := by
  decide +kernel
/-- The coverage subtree at node 173; `checked173` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert173 : Certificate 306 249 1817 := .split ⟨294, of_decide_eq_true rfl⟩ cert174 cert217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked173 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 1053911228219702993405984601761826136185559519479953004069873857209602536197131510809072 cert173 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 1053911228219702993405984601761826136185559519479953004069873857209602536197131510809072 97809555552845553877289502491705880183646143412928768982480214777815382574688257562454523904 32882598358446048091350448483158359902614753170510206920259568378371810344999267544924656 ⟨294, of_decide_eq_true rfl⟩ cert174 cert217 (by decide +kernel) checked174 checked217
/-- The coverage subtree at node 218; `checked218` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert218 : Certificate 306 249 1817 := (.reject ⟨1410, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked218 : Certificate.checkMask projection candidates clauses 97777757948417603143856692739214992826182220497787163562796365112292776189348018709756379136 1022828525944091328271273211252649833679281010055118771729844858653780067633848174838256 cert218 = true := by
  decide +kernel
/-- The coverage subtree at node 172; `checked172` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert172 : Certificate 306 249 1817 := .split ⟨284, of_decide_eq_true rfl⟩ cert173 cert218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked172 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 1022828525944091328271273211252649833679281010055118771729844858653780067633848174838256 cert172 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 1022828525944091328271273211252649833679281010055118771729844858653780067633848174838256 97777757948417603143856692739214992826182220497787163562796365112292776189348018709756379136 1053911228219702993405984601761826136185559519479953004069873857209602536197131510809072 ⟨284, of_decide_eq_true rfl⟩ cert173 cert218 (by decide +kernel) checked173 checked218
/-- The coverage subtree at node 219; `checked219` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert219 : Certificate 306 249 1817 := (.reject ⟨650, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked219 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738733880937066433883858494683667541786624 1022828525944091328271273211252649833679281010055113454817861718990288452405607053459952 cert219 = true := by
  decide +kernel
/-- The coverage subtree at node 171; `checked171` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert171 : Certificate 306 249 1817 := .split ⟨122, of_decide_eq_true rfl⟩ cert172 cert219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked171 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 1022828525944091328271273211252649833679281010055113454817861718990288452405607053459952 cert171 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 1022828525944091328271273211252649833679281010055113454817861718990288452405607053459952 97777726865715327532191558027824483649879714219277738733880937066433883858494683667541786624 1022828525944091328271273211252649833679281010055118771729844858653780067633848174838256 ⟨122, of_decide_eq_true rfl⟩ cert172 cert219 (by decide +kernel) checked172 checked219
/-- The coverage subtree at node 220; `checked220` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert220 : Certificate 306 249 1817 := (.reject ⟨1402, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked220 : Certificate.checkMask projection candidates clauses 97777734636390896435107841705672110943955340788905094937122110090543859322496596247254401024 1015057850375188411987595363625355758052711382698904896732854469351332835264786219467248 cert220 = true := by
  decide +kernel
/-- The coverage subtree at node 170; `checked170` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert170 : Certificate 306 249 1817 := .split ⟨282, of_decide_eq_true rfl⟩ cert171 cert220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked170 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 1015057850375188411987595363625355758052711382698904896732854469351332835264786219467248 cert170 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 1015057850375188411987595363625355758052711382698904896732854469351332835264786219467248 97777734636390896435107841705672110943955340788905094937122110090543859322496596247254401024 1022828525944091328271273211252649833679281010055113454817861718990288452405607053459952 ⟨282, of_decide_eq_true rfl⟩ cert171 cert220 (by decide +kernel) checked171 checked220
/-- The coverage subtree at node 221; `checked221` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert221 : Certificate 306 249 1817 := (.reject ⟨1343, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked221 : Certificate.checkMask projection candidates clauses 97777726865715327532191558028235859789210015729816481024203362709539904333287850392257560576 1015057850375188411987594952249216427751200843956609257395228223667366426869820382314992 cert221 = true := by
  decide +kernel
/-- The coverage subtree at node 169; `checked169` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert169 : Certificate 306 249 1817 := .split ⟨208, of_decide_eq_true rfl⟩ cert170 cert221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked169 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 1015057850375188411987594952249216427751200843956609257395228223667366426869820382314992 cert169 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 1015057850375188411987594952249216427751200843956609257395228223667366426869820382314992 97777726865715327532191558028235859789210015729816481024203362709539904333287850392257560576 1015057850375188411987595363625355758052711382698904896732854469351332835264786219467248 ⟨208, of_decide_eq_true rfl⟩ cert170 cert221 (by decide +kernel) checked170 checked221
/-- The coverage subtree at node 167; `checked167` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert167 : Certificate 306 249 1817 := .split ⟨117, of_decide_eq_true rfl⟩ cert168 cert169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked167 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728397871583821105882766479543885365248 1015057850375188411987594952249216427751200843956609257395228223667366426869820382314992 cert167 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728397871583821105882766479543885365248 1015057850375188411987594952249216427751200843956609257395228223667366426869820382314992 97777726865715327532191558027824483649879714219277738728564025083294220366879455426420408320 1015057850375188411987594952249216427751200843956609423548727696781850539845702917358064 ⟨117, of_decide_eq_true rfl⟩ cert168 cert169 (by decide +kernel) checked168 checked169
/-- The coverage subtree at node 222; `checked222` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert222 : Certificate 306 249 1817 := (.reject ⟨1316, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked222 : Certificate.checkMask projection candidates clauses 97777726865715327532191571507797817225199611552785282238213208402393317153052720095690489856 1015057850375188411974114978915641107853867336413099442058409651456096140629268577190384 cert222 = true := by
  decide +kernel
/-- The coverage subtree at node 166; `checked166` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert166 : Certificate 306 249 1817 := .split ⟨223, of_decide_eq_true rfl⟩ cert167 cert222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked166 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728397871583821105882766479543885365248 1015057850375188411974114978915641107853867336413099442058409651456096140629268577190384 cert166 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728397871583821105882766479543885365248 1015057850375188411974114978915641107853867336413099442058409651456096140629268577190384 97777726865715327532191571507797817225199611552785282238213208402393317153052720095690489856 1015057850375188411987594952249216427751200843956609257395228223667366426869820382314992 ⟨223, of_decide_eq_true rfl⟩ cert167 cert222 (by decide +kernel) checked167 checked222
/-- The coverage subtree at node 223; `checked223` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert223 : Certificate 306 249 1817 := (.reject ⟨78, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked223 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728397871583821105882766479543886413824 1015057850375188411974114978915641107853867336413099442058409651456096140629268576141808 cert223 = true := by
  decide +kernel
/-- The coverage subtree at node 165; `checked165` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert165 : Certificate 306 249 1817 := .split ⟨20, of_decide_eq_true rfl⟩ cert166 cert223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked165 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728397871583821105882766479543885365248 1015057850375188411974114978915641107853867336413099442058409651456096140629268576141808 cert165 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728397871583821105882766479543885365248 1015057850375188411974114978915641107853867336413099442058409651456096140629268576141808 97777726865715327532191558027824483649879714219277738728397871583821105882766479543886413824 1015057850375188411974114978915641107853867336413099442058409651456096140629268577190384 ⟨20, of_decide_eq_true rfl⟩ cert166 cert223 (by decide +kernel) checked166 checked223
/-- The coverage subtree at node 224; `checked224` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert224 : Certificate 306 249 1817 := (.reject ⟨1314, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked224 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728397871583821105882766479543952474112 1015057850375188411974114978915641107853867336413099442058409651456096140629268509032944 cert224 = true := by
  decide +kernel
/-- The coverage subtree at node 164; `checked164` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert164 : Certificate 306 249 1817 := .split ⟨26, of_decide_eq_true rfl⟩ cert165 cert224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked164 : Certificate.checkMask projection candidates clauses 97777726865715327532191558027824483649879714219277738728397871583821105882766479543885365248 1015057850375188411974114978915641107853867336413099442058409651456096140629268509032944 cert164 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865715327532191558027824483649879714219277738728397871583821105882766479543885365248 1015057850375188411974114978915641107853867336413099442058409651456096140629268509032944 97777726865715327532191558027824483649879714219277738728397871583821105882766479543952474112 1015057850375188411974114978915641107853867336413099442058409651456096140629268576141808 ⟨26, of_decide_eq_true rfl⟩ cert165 cert224 (by decide +kernel) checked165 checked224
/-- The coverage subtree at node 162; `checked162` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert162 : Certificate 306 249 1817 := .split ⟨267, of_decide_eq_true rfl⟩ cert163 cert164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked162 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850375188411974114978915641107853867336413099442058409651456096140629268509032944 cert162 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850375188411974114978915641107853867336413099442058409651456096140629268509032944 97777726865715327532191558027824483649879714219277738728397871583821105882766479543885365248 1015058087517387169997683206389018405646702619910028037290284804265228188835358011621872 ⟨267, of_decide_eq_true rfl⟩ cert163 cert164 (by decide +kernel) checked163 checked164
/-- The coverage subtree at node 225; `checked225` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert225 : Certificate 306 249 1817 := (.reject ⟨1262, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked225 : Certificate.checkMask projection candidates clauses 97777726865478301125522771775792433843566930071902095069787305349232336208302281367512416256 1015057850259396322736798783492070122845179428559829457392769087416638556621355379393008 cert225 = true := by
  decide +kernel
/-- The coverage subtree at node 161; `checked161` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert161 : Certificate 306 249 1817 := .split ⟨256, of_decide_eq_true rfl⟩ cert162 cert225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked161 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396322736798783492070122845179428559829457392769087416638556621355379393008 cert161 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396322736798783492070122845179428559829457392769087416638556621355379393008 97777726865478301125522771775792433843566930071902095069787305349232336208302281367512416256 1015057850375188411974114978915641107853867336413099442058409651456096140629268509032944 ⟨256, of_decide_eq_true rfl⟩ cert162 cert225 (by decide +kernel) checked162 checked225
/-- The coverage subtree at node 226; `checked226` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert226 : Certificate 306 249 1817 := (.reject ⟨1186, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked226 : Certificate.checkMask projection candidates clauses 97777726865478185333543962401145659293180877477790674207041857452223022935600873841963565056 1015057850259396212308857234843049523889085632127422218175025532690453674020967798604272 cert226 = true := by
  decide +kernel
/-- The coverage subtree at node 160; `checked160` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert160 : Certificate 306 249 1817 := .split ⟨236, of_decide_eq_true rfl⟩ cert161 cert226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked160 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857234843049523889085632127422218175025532690453674020967798604272 cert160 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857234843049523889085632127422218175025532690453674020967798604272 97777726865478185333543962401145659293180877477790674207041857452223022935600873841963565056 1015057850259396322736798783492070122845179428559829457392769087416638556621355379393008 ⟨236, of_decide_eq_true rfl⟩ cert161 cert226 (by decide +kernel) checked161 checked226
/-- The coverage subtree at node 227; `checked227` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert227 : Certificate 306 249 1817 := (.reject ⟨1022, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked227 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459603438024758957345096409648172004359078385562693404625723981824 1015057850259396212308857228415297346853124529959573848810375122601641698889796457398768 cert227 = true := by
  decide +kernel
/-- The coverage subtree at node 159; `checked159` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert159 : Certificate 306 249 1817 := .split ⟨202, of_decide_eq_true rfl⟩ cert160 cert227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked159 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857228415297346853124529959573848810375122601641698889796457398768 cert159 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857228415297346853124529959573848810375122601641698889796457398768 97777726865478185333433534459603438024758957345096409648172004359078385562693404625723981824 1015057850259396212308857234843049523889085632127422218175025532690453674020967798604272 ⟨202, of_decide_eq_true rfl⟩ cert160 cert227 (by decide +kernel) checked160 checked227
/-- The coverage subtree at node 228; `checked228` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert228 : Certificate 306 249 1817 := (.reject ⟨1016, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked228 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459609865776935993306198577496541369009488474374668535797065187328 1015057850259396212308857215559792992781202325623877110081074302424017748627453774987760 cert228 = true := by
  decide +kernel
/-- The coverage subtree at node 158; `checked158` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert158 : Certificate 306 249 1817 := .split ⟨203, of_decide_eq_true rfl⟩ cert159 cert228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked158 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857215559792992781202325623877110081074302424017748627453774987760 cert158 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857215559792992781202325623877110081074302424017748627453774987760 97777726865478185333433534459609865776935993306198577496541369009488474374668535797065187328 1015057850259396212308857228415297346853124529959573848810375122601641698889796457398768 ⟨203, of_decide_eq_true rfl⟩ cert159 cert228 (by decide +kernel) checked159 checked228
/-- The coverage subtree at node 229; `checked229` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert229 : Certificate 306 249 1817 := (.reject ⟨896, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked229 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010278711903547457797233236027817269533485193229943117185024 1015057850259396212308857215559786862799038862068443676692965701187283273670965040579056 cert229 = true := by
  decide +kernel
/-- The coverage subtree at node 157; `checked157` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert157 : Certificate 306 249 1817 := .split ⟨182, of_decide_eq_true rfl⟩ cert158 cert229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked157 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857215559786862799038862068443676692965701187283273670965040579056 cert157 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857215559786862799038862068443676692965701187283273670965040579056 97777726865478185333433534459597010278711903547457797233236027817269533485193229943117185024 1015057850259396212308857215559792992781202325623877110081074302424017748627453774987760 ⟨182, of_decide_eq_true rfl⟩ cert158 cert229 (by decide +kernel) checked158 checked229
/-- The coverage subtree at node 230; `checked230` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert230 : Certificate 306 249 1817 := (.reject ⟨666, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked230 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010272581921383994242140085006629606760214092880886150987776 1015057850259396212308857215559786862799038862068103394326044762723819899063533272367600 cert230 = true := by
  decide +kernel
/-- The coverage subtree at node 156; `checked156` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert156 : Certificate 306 249 1817 := .split ⟨128, of_decide_eq_true rfl⟩ cert157 cert230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked156 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857215559786862799038862068103394326044762723819899063533272367600 cert156 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857215559786862799038862068103394326044762723819899063533272367600 97777726865478185333433534459597010272581921383994242140085006629606760214092880886150987776 1015057850259396212308857215559786862799038862068443676692965701187283273670965040579056 ⟨128, of_decide_eq_true rfl⟩ cert157 cert230 (by decide +kernel) checked157 checked230
/-- The coverage subtree at node 231; `checked231` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert231 : Certificate 306 249 1817 := (.reject ⟨662, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked231 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010272581921383994241969943823169137528482405577170266882048 1015057850259396212308857215559786862799038862067933253142584293492088211759817388261872 cert231 = true := by
  decide +kernel
/-- The coverage subtree at node 155; `checked155` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert155 : Certificate 306 249 1817 := .split ⟨127, of_decide_eq_true rfl⟩ cert156 cert231
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked155 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857215559786862799038862067933253142584293492088211759817388261872 cert155 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857215559786862799038862067933253142584293492088211759817388261872 97777726865478185333433534459597010272581921383994241969943823169137528482405577170266882048 1015057850259396212308857215559786862799038862068103394326044762723819899063533272367600 ⟨127, of_decide_eq_true rfl⟩ cert156 cert231 (by decide +kernel) checked156 checked231
/-- The coverage subtree at node 232; `checked232` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert232 : Certificate 306 249 1817 := (.reject ⟨619, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked232 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010272581921383994241799803288745775613604171839766423928832 1015057850259396212308857215559786862799038862067933252493547186175234758193505347109360 cert232 = true := by
  decide +kernel
/-- The coverage subtree at node 154; `checked154` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert154 : Certificate 306 249 1817 := .split ⟨109, of_decide_eq_true rfl⟩ cert155 cert232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked154 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857215559786862799038862067933252493547186175234758193505347109360 cert154 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857215559786862799038862067933252493547186175234758193505347109360 97777726865478185333433534459597010272581921383994241799803288745775613604171839766423928832 1015057850259396212308857215559786862799038862067933253142584293492088211759817388261872 ⟨109, of_decide_eq_true rfl⟩ cert155 cert232 (by decide +kernel) checked155 checked232
/-- The coverage subtree at node 233; `checked233` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert233 : Certificate 306 249 1817 := (.reject ⟨622, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked233 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010272581921383994241799803937782882930457625406078465081344 1015057850259396212308857215559786862799038862067933251195472971541527851060881264804336 cert233 = true := by
  decide +kernel
/-- The coverage subtree at node 153; `checked153` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert153 : Certificate 306 249 1817 := .split ⟨110, of_decide_eq_true rfl⟩ cert154 cert233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked153 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857215559786862799038862067933251195472971541527851060881264804336 cert153 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857215559786862799038862067933251195472971541527851060881264804336 97777726865478185333433534459597010272581921383994241799803937782882930457625406078465081344 1015057850259396212308857215559786862799038862067933252493547186175234758193505347109360 ⟨110, of_decide_eq_true rfl⟩ cert154 cert233 (by decide +kernel) checked154 checked233
/-- The coverage subtree at node 234; `checked234` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert234 : Certificate 306 249 1817 := (.reject ⟨30, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked234 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776576 1015057850259396212308857215559786862799038862067933251195472971541527851060881264804080 cert234 = true := by
  decide +kernel
/-- The coverage subtree at node 152; `checked152` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert152 : Certificate 306 249 1817 := .split ⟨8, of_decide_eq_true rfl⟩ cert153 cert234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked152 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857215559786862799038862067933251195472971541527851060881264804080 cert152 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857215559786862799038862067933251195472971541527851060881264804080 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776576 1015057850259396212308857215559786862799038862067933251195472971541527851060881264804336 ⟨8, of_decide_eq_true rfl⟩ cert153 cert234 (by decide +kernel) checked153 checked234
/-- The coverage subtree at node 235; `checked235` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert235 : Certificate 306 249 1817 := (.reject ⟨216, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked235 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718414191871131648 1015057850259396212308857215559786862799038862067933251195472971541527850920143776448752 cert235 = true := by
  decide +kernel
/-- The coverage subtree at node 151; `checked151` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert151 : Certificate 306 249 1817 := .split ⟨47, of_decide_eq_true rfl⟩ cert152 cert235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked151 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857215559786862799038862067933251195472971541527850920143776448752 cert151 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857215559786862799038862067933251195472971541527850920143776448752 97777726865478185333433534459597010272581921383994241799802639708668296750718414191871131648 1015057850259396212308857215559786862799038862067933251195472971541527851060881264804080 ⟨47, of_decide_eq_true rfl⟩ cert152 cert235 (by decide +kernel) checked152 checked235
/-- The coverage subtree at node 236; `checked236` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert236 : Certificate 306 249 1817 := (.reject ⟨136, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked236 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718274553894404096 1015057850259396212308857215559786862799038862067933251195472971541527850919044264820976 cert236 = true := by
  decide +kernel
/-- The coverage subtree at node 150; `checked150` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert150 : Certificate 306 249 1817 := .split ⟨40, of_decide_eq_true rfl⟩ cert151 cert236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked150 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857215559786862799038862067933251195472971541527850919044264820976 cert150 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857215559786862799038862067933251195472971541527850919044264820976 97777726865478185333433534459597010272581921383994241799802639708668296750718274553894404096 1015057850259396212308857215559786862799038862067933251195472971541527850920143776448752 ⟨40, of_decide_eq_true rfl⟩ cert151 cert236 (by decide +kernel) checked151 checked236
/-- The coverage subtree at node 237; `checked237` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert237 : Certificate 306 249 1817 := (.reject ⟨950, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked237 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010468741350614828015669671059183907872253916881093883854848 1015057850259396212308857215559590703369808028294063382775997731966024652311404763742448 cert237 = true := by
  decide +kernel
/-- The coverage subtree at node 149; `checked149` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert149 : Certificate 306 249 1817 := .split ⟨187, of_decide_eq_true rfl⟩ cert150 cert237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked149 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857215559590703369808028294063382775997731966024652311404763742448 cert149 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857215559590703369808028294063382775997731966024652311404763742448 97777726865478185333433534459597010468741350614828015669671059183907872253916881093883854848 1015057850259396212308857215559786862799038862067933251195472971541527850919044264820976 ⟨187, of_decide_eq_true rfl⟩ cert150 cert237 (by decide +kernel) checked150 checked237
/-- The coverage subtree at node 238; `checked238` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert238 : Certificate 306 249 1817 := (.reject ⟨657, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked238 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010272581921383994241810436463674947623733948729936625532928 1015057850259396212308857215559590703369808028294052748952031452639041421854922520985840 cert238 = true := by
  decide +kernel
/-- The coverage subtree at node 148; `checked148` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert148 : Certificate 306 249 1817 := .split ⟨123, of_decide_eq_true rfl⟩ cert149 cert238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked148 : Certificate.checkMask projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857215559590703369808028294052748952031452639041421854922520985840 cert148 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308857215559590703369808028294052748952031452639041421854922520985840 97777726865478185333433534459597010272581921383994241810436463674947623733948729936625532928 1015057850259396212308857215559590703369808028294063382775997731966024652311404763742448 ⟨123, of_decide_eq_true rfl⟩ cert149 cert238 (by decide +kernel) checked149 checked238
/-- The coverage subtree at node 146; `checked146` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert146 : Certificate 306 249 1817 := .split ⟨212, of_decide_eq_true rfl⟩ cert147 cert148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked146 : Certificate.checkMask projection candidates clauses 97777726865478185333433534453014992043297097215374365069573237688737353288183954000988340224 1015057850259396212308857215559590703369808028294052748952031452639041421854922520985840 cert146 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865478185333433534453014992043297097215374365069573237688737353288183954000988340224 1015057850259396212308857215559590703369808028294052748952031452639041421854922520985840 97777726865478185333433534459597010272581921383994241799802639708668296750718273454382776320 1015057850259396212308863797577819988193976648170782978354051383582503956174375915421936 ⟨212, of_decide_eq_true rfl⟩ cert147 cert148 (by decide +kernel) checked147 checked148
/-- The coverage subtree at node 239; `checked239` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert239 : Certificate 306 249 1817 := (.reject ⟨1073, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked239 : Certificate.checkMask projection candidates clauses 97777726865478185333433535295513325391754590798718586538936696239898116492576844035476160512 1015057850259396212308014717226242245876224684072583385493480291875837028964888033165552 cert239 = true := by
  decide +kernel
/-- The coverage subtree at node 145; `checked145` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert145 : Certificate 306 249 1817 := .split ⟨219, of_decide_eq_true rfl⟩ cert146 cert239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked145 : Certificate.checkMask projection candidates clauses 97777726865478185333433534453014992043297097215374365069573237688737353288183954000988340224 1015057850259396212308014717226242245876224684072583385493480291875837028964888033165552 cert145 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865478185333433534453014992043297097215374365069573237688737353288183954000988340224 1015057850259396212308014717226242245876224684072583385493480291875837028964888033165552 97777726865478185333433535295513325391754590798718586538936696239898116492576844035476160512 1015057850259396212308857215559590703369808028294052748952031452639041421854922520985840 ⟨219, of_decide_eq_true rfl⟩ cert146 cert239 (by decide +kernel) checked146 checked239
/-- The coverage subtree at node 240; `checked240` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert240 : Certificate 306 249 1817 := (.reject ⟨1056, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked240 : Certificate.checkMask projection candidates clauses 97777726865478185333433534558327283711854283913292392753243670007632448688733065255299317760 1015057850259396212307909404934573688689526766044899715061161396780436479853633722188016 cert240 = true := by
  decide +kernel
/-- The coverage subtree at node 144; `checked144` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert144 : Certificate 306 249 1817 := .split ⟨216, of_decide_eq_true rfl⟩ cert145 cert240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked144 : Certificate.checkMask projection candidates clauses 97777726865478185333433534453014992043297097215374365069573237688737353288183954000988340224 1015057850259396212307909404934573688689526766044899715061161396780436479853633722188016 cert144 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865478185333433534453014992043297097215374365069573237688737353288183954000988340224 1015057850259396212307909404934573688689526766044899715061161396780436479853633722188016 97777726865478185333433534558327283711854283913292392753243670007632448688733065255299317760 1015057850259396212308014717226242245876224684072583385493480291875837028964888033165552 ⟨216, of_decide_eq_true rfl⟩ cert145 cert240 (by decide +kernel) checked145 checked240
/-- The coverage subtree at node 241; `checked241` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert241 : Certificate 306 249 1817 := (.reject ⟨1048, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked241 : Certificate.checkMask projection candidates clauses 97777726865478185333433534466179028501866745552614118530032041728599240213252592907777212416 1015057850259396212307896240898115119041189526291439256257121534893511411214726933315824 cert241 = true := by
  decide +kernel
/-- The coverage subtree at node 143; `checked143` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert143 : Certificate 306 249 1817 := .split ⟨213, of_decide_eq_true rfl⟩ cert144 cert241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked143 : Certificate.checkMask projection candidates clauses 97777726865478185333433534453014992043297097215374365069573237688737353288183954000988340224 1015057850259396212307896240898115119041189526291439256257121534893511411214726933315824 cert143 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865478185333433534453014992043297097215374365069573237688737353288183954000988340224 1015057850259396212307896240898115119041189526291439256257121534893511411214726933315824 97777726865478185333433534466179028501866745552614118530032041728599240213252592907777212416 1015057850259396212307909404934573688689526766044899715061161396780436479853633722188016 ⟨213, of_decide_eq_true rfl⟩ cert144 cert241 (by decide +kernel) checked144 checked241
/-- The coverage subtree at node 242; `checked242` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert242 : Certificate 306 249 1817 := (.reject ⟨1036, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked242 : Certificate.checkMask projection candidates clauses 97777726865478185333433534453220680112962247970643736217392906501860195271388151483906916352 1015057850259396212307896035210045453890434256920291436588308412051528207017244014739696 cert242 = true := by
  decide +kernel
/-- The coverage subtree at node 142; `checked142` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert142 : Certificate 306 249 1817 := .split ⟨207, of_decide_eq_true rfl⟩ cert143 cert242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked142 : Certificate.checkMask projection candidates clauses 97777726865478185333433534453014992043297097215374365069573237688737353288183954000988340224 1015057850259396212307896035210045453890434256920291436588308412051528207017244014739696 cert142 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865478185333433534453014992043297097215374365069573237688737353288183954000988340224 1015057850259396212307896035210045453890434256920291436588308412051528207017244014739696 97777726865478185333433534453220680112962247970643736217392906501860195271388151483906916352 1015057850259396212307896240898115119041189526291439256257121534893511411214726933315824 ⟨207, of_decide_eq_true rfl⟩ cert143 cert242 (by decide +kernel) checked143 checked242
/-- The coverage subtree at node 243; `checked243` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert243 : Certificate 306 249 1817 := (.reject ⟨1032, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked243 : Certificate.checkMask projection candidates clauses 97777726865478185333433534453066414060713384904191707856528154892018063783985003371717984256 1015057850259396212307895983788028037602745439577504481671105131341032405967873285095664 cert243 = true := by
  decide +kernel
/-- The coverage subtree at node 141; `checked141` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert141 : Certificate 306 249 1817 := .split ⟨205, of_decide_eq_true rfl⟩ cert142 cert243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked141 : Certificate.checkMask projection candidates clauses 97777726865478185333433534453014992043297097215374365069573237688737353288183954000988340224 1015057850259396212307895983788028037602745439577504481671105131341032405967873285095664 cert141 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865478185333433534453014992043297097215374365069573237688737353288183954000988340224 1015057850259396212307895983788028037602745439577504481671105131341032405967873285095664 97777726865478185333433534453066414060713384904191707856528154892018063783985003371717984256 1015057850259396212307896035210045453890434256920291436588308412051528207017244014739696 ⟨205, of_decide_eq_true rfl⟩ cert142 cert243 (by decide +kernel) checked142 checked243
/-- The coverage subtree at node 244; `checked244` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert244 : Certificate 306 249 1817 := (.reject ⟨533, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked244 : Certificate.checkMask projection candidates clauses 97777726865478185333433534453014992043297097215374365069573237693689113445325475100584837120 1015057850259396212307895983788028037602745439577504481671100179580875264446773688598768 cert244 = true := by
  decide +kernel
/-- The coverage subtree at node 140; `checked140` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert140 : Certificate 306 249 1817 := .split ⟨92, of_decide_eq_true rfl⟩ cert141 cert244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked140 : Certificate.checkMask projection candidates clauses 97777726865478185333433534453014992043297097215374365069573237688737353288183954000988340224 1015057850259396212307895983788028037602745439577504481671100179580875264446773688598768 cert140 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865478185333433534453014992043297097215374365069573237688737353288183954000988340224 1015057850259396212307895983788028037602745439577504481671100179580875264446773688598768 97777726865478185333433534453014992043297097215374365069573237693689113445325475100584837120 1015057850259396212307895983788028037602745439577504481671105131341032405967873285095664 ⟨92, of_decide_eq_true rfl⟩ cert141 cert244 (by decide +kernel) checked141 checked244
/-- The coverage subtree at node 245; `checked245` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert245 : Certificate 306 249 1817 := (.reject ⟨448, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked245 : Certificate.checkMask projection candidates clauses 97777726865478185333433534453014992043297097215374365069573237688739771139823183259337752576 1015057850259396212307895983788028037602745439577504481671100177163023625217515339186416 cert245 = true := by
  decide +kernel
/-- The coverage subtree at node 139; `checked139` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert139 : Certificate 306 249 1817 := .split ⟨81, of_decide_eq_true rfl⟩ cert140 cert245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked139 : Certificate.checkMask projection candidates clauses 97777726865478185333433534453014992043297097215374365069573237688737353288183954000988340224 1015057850259396212307895983788028037602745439577504481671100177163023625217515339186416 cert139 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865478185333433534453014992043297097215374365069573237688737353288183954000988340224 1015057850259396212307895983788028037602745439577504481671100177163023625217515339186416 97777726865478185333433534453014992043297097215374365069573237688739771139823183259337752576 1015057850259396212307895983788028037602745439577504481671100179580875264446773688598768 ⟨81, of_decide_eq_true rfl⟩ cert140 cert245 (by decide +kernel) checked140 checked245
/-- The coverage subtree at node 246; `checked246` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert246 : Certificate 306 249 1817 := (.reject ⟨10, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked246 : Certificate.checkMask projection candidates clauses 97777726865478185333433534453014992043297097215374365069573237688737353288183954000988340240 1015057850259396212307895983788028037602745439577504481671100177163023625217515339186400 cert246 = true := by
  decide +kernel
/-- The coverage subtree at node 138; `checked138` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert138 : Certificate 306 249 1817 := .split ⟨4, of_decide_eq_true rfl⟩ cert139 cert246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked138 : Certificate.checkMask projection candidates clauses 97777726865478185333433534453014992043297097215374365069573237688737353288183954000988340224 1015057850259396212307895983788028037602745439577504481671100177163023625217515339186400 cert138 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865478185333433534453014992043297097215374365069573237688737353288183954000988340224 1015057850259396212307895983788028037602745439577504481671100177163023625217515339186400 97777726865478185333433534453014992043297097215374365069573237688737353288183954000988340240 1015057850259396212307895983788028037602745439577504481671100177163023625217515339186416 ⟨4, of_decide_eq_true rfl⟩ cert139 cert246 (by decide +kernel) checked139 checked246
/-- The coverage subtree at node 247; `checked247` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert247 : Certificate 306 249 1817 := (.reject ⟨223, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked247 : Certificate.checkMask projection candidates clauses 97777726865478185333433534453014992043297097215374365069573237688737353288184235475965050880 1015057850259396212307895983788028037602745439577504481671100177163023624936040362475744 cert247 = true := by
  decide +kernel
/-- The coverage subtree at node 137; `checked137` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert137 : Certificate 306 249 1817 := .split ⟨48, of_decide_eq_true rfl⟩ cert138 cert247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked137 : Certificate.checkMask projection candidates clauses 97777726865478185333433534453014992043297097215374365069573237688737353288183954000988340224 1015057850259396212307895983788028037602745439577504481671100177163023624936040362475744 cert137 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865478185333433534453014992043297097215374365069573237688737353288183954000988340224 1015057850259396212307895983788028037602745439577504481671100177163023624936040362475744 97777726865478185333433534453014992043297097215374365069573237688737353288184235475965050880 1015057850259396212307895983788028037602745439577504481671100177163023625217515339186400 ⟨48, of_decide_eq_true rfl⟩ cert138 cert247 (by decide +kernel) checked138 checked247
/-- The coverage subtree at node 135; `checked135` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert135 : Certificate 306 249 1817 := .split ⟨268, of_decide_eq_true rfl⟩ cert136 cert137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked135 : Certificate.checkMask projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431735024087541821983162368 1015057850259396212307895983788028037602745439577504481671100177163023624936040362475744 cert135 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431735024087541821983162368 1015057850259396212307895983788028037602745439577504481671100177163023624936040362475744 97777726865478185333433534453014992043297097215374365069573237688737353288183954000988340224 1015058324543793728355032438734782633188416006571361672134850482781287721348219367653600 ⟨268, of_decide_eq_true rfl⟩ cert136 cert137 (by decide +kernel) checked136 checked137
/-- The coverage subtree at node 133; `checked133` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert133 : Certificate 306 249 1817 := .split ⟨78, of_decide_eq_true rfl⟩ cert134 cert135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked133 : Certificate.checkMask projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431432792632638164689485824 1015057850259396212307895983788028037602745439577504481671100177163023624936040362475744 cert133 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431432792632638164689485824 1015057850259396212307895983788028037602745439577504481671100177163023624936040362475744 97777726865003900935917487316560045288701511544807371212382773938431735024087541821983162368 1015057850259396212307895983788028037602745439577504481671100177465255079839697656152288 ⟨78, of_decide_eq_true rfl⟩ cert134 cert135 (by decide +kernel) checked134 checked135
/-- The coverage subtree at node 248; `checked248` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert248 : Certificate 306 249 1817 := (.reject ⟨1006, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked248 : Certificate.checkMask projection candidates clauses 97777726865003900935917487316561652226745770535082913174475115101033954995626420957524787200 1015057850259396212307895982181089993343755164035542389329937574640820631153247527174368 cert248 = true := by
  decide +kernel
/-- The coverage subtree at node 132; `checked132` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert132 : Certificate 306 249 1817 := .split ⟨200, of_decide_eq_true rfl⟩ cert133 cert248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked132 : Certificate.checkMask projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431432792632638164689485824 1015057850259396212307895982181089993343755164035542389329937574640820631153247527174368 cert132 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431432792632638164689485824 1015057850259396212307895982181089993343755164035542389329937574640820631153247527174368 97777726865003900935917487316561652226745770535082913174475115101033954995626420957524787200 1015057850259396212307895983788028037602745439577504481671100177163023624936040362475744 ⟨200, of_decide_eq_true rfl⟩ cert133 cert248 (by decide +kernel) checked133 checked248
/-- The coverage subtree at node 249; `checked249` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert249 : Certificate 306 249 1817 := (.reject ⟨844, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked249 : Certificate.checkMask projection candidates clauses 97777726865003900935917487316560045288701517390813920535994446753170763657764716788419657728 1015057850259396212307895982181089993337909157486218777657122835309955499074623797002464 cert249 = true := by
  decide +kernel
/-- The coverage subtree at node 131; `checked131` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert131 : Certificate 306 249 1817 := .split ⟨162, of_decide_eq_true rfl⟩ cert132 cert249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked131 : Certificate.checkMask projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431432792632638164689485824 1015057850259396212307895982181089993337909157486218777657122835309955499074623797002464 cert131 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431432792632638164689485824 1015057850259396212307895982181089993337909157486218777657122835309955499074623797002464 97777726865003900935917487316560045288701517390813920535994446753170763657764716788419657728 1015057850259396212307895982181089993343755164035542389329937574640820631153247527174368 ⟨162, of_decide_eq_true rfl⟩ cert132 cert249 (by decide +kernel) checked132 checked249
/-- The coverage subtree at node 129; `checked129` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert129 : Certificate 306 249 1817 := .split ⟨19, of_decide_eq_true rfl⟩ cert130 cert131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked129 : Certificate.checkMask projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431432792632638164688961536 1015057850259396212307895982181089993337909157486218777657122835309955499074623797002464 cert129 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431432792632638164688961536 1015057850259396212307895982181089993337909157486218777657122835309955499074623797002464 97777726865003900935917487316560045288701511544807371212382773938431432792632638164689485824 1015057850259396212307895982181089993337909157486218777657122835309955499074623797526752 ⟨19, of_decide_eq_true rfl⟩ cert130 cert131 (by decide +kernel) checked130 checked131
/-- The coverage subtree at node 127; `checked127` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert127 : Certificate 306 249 1817 := .split ⟨18, of_decide_eq_true rfl⟩ cert128 cert129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked127 : Certificate.checkMask projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431432792632638164688699392 1015057850259396212307895982181089993337909157486218777657122835309955499074623797002464 cert127 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431432792632638164688699392 1015057850259396212307895982181089993337909157486218777657122835309955499074623797002464 97777726865003900935917487316560045288701511544807371212382773938431432792632638164688961536 1015057850259396212307895982181089993337909157486218777657122835309955499074623797264608 ⟨18, of_decide_eq_true rfl⟩ cert128 cert129 (by decide +kernel) checked128 checked129
/-- The coverage subtree at node 250; `checked250` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert250 : Certificate 306 249 1817 := (.reject ⟨730, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked250 : Certificate.checkMask projection candidates clauses 97777726865003900935917487316560045288701511544807458324668705698678079416532140697350832128 1015057850259396212307895982181089993337909157399106491725362588663331599572091134869728 cert250 = true := by
  decide +kernel
/-- The coverage subtree at node 126; `checked126` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert126 : Certificate 306 249 1817 := .split ⟨136, of_decide_eq_true rfl⟩ cert127 cert250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked126 : Certificate.checkMask projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431432792632638164688699392 1015057850259396212307895982181089993337909157399106491725362588663331599572091134869728 cert126 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431432792632638164688699392 1015057850259396212307895982181089993337909157399106491725362588663331599572091134869728 97777726865003900935917487316560045288701511544807458324668705698678079416532140697350832128 1015057850259396212307895982181089993337909157486218777657122835309955499074623797002464 ⟨136, of_decide_eq_true rfl⟩ cert127 cert250 (by decide +kernel) checked127 checked250
/-- The coverage subtree at node 251; `checked251` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert251 : Certificate 306 249 1817 := (.reject ⟨584, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked251 : Certificate.checkMask projection candidates clauses 97777726865003900935917487316560045288701511544807371212382794220841036444303062111939985408 1015057850259396212307895982181089993337909157399106491705080179059679929148143883583712 cert251 = true := by
  decide +kernel
/-- The coverage subtree at node 125; `checked125` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert125 : Certificate 306 249 1817 := .split ⟨104, of_decide_eq_true rfl⟩ cert126 cert251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked125 : Certificate.checkMask projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431432792632638164688699392 1015057850259396212307895982181089993337909157399106491705080179059679929148143883583712 cert125 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431432792632638164688699392 1015057850259396212307895982181089993337909157399106491705080179059679929148143883583712 97777726865003900935917487316560045288701511544807371212382794220841036444303062111939985408 1015057850259396212307895982181089993337909157399106491725362588663331599572091134869728 ⟨104, of_decide_eq_true rfl⟩ cert126 cert251 (by decide +kernel) checked126 checked251
/-- The coverage subtree at node 252; `checked252` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert252 : Certificate 306 249 1817 := (.reject ⟨557, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked252 : Certificate.checkMask projection candidates clauses 97777726865003900935917487316560045288701511544807371212382776473732633249091441158095110144 1015057850259396212307895982181089993337909157399106491702544877859223470345150477172960 cert252 = true := by
  decide +kernel
/-- The coverage subtree at node 124; `checked124` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert124 : Certificate 306 249 1817 := .split ⟨101, of_decide_eq_true rfl⟩ cert125 cert252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked124 : Certificate.checkMask projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431432792632638164688699392 1015057850259396212307895982181089993337909157399106491702544877859223470345150477172960 cert124 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431432792632638164688699392 1015057850259396212307895982181089993337909157399106491702544877859223470345150477172960 97777726865003900935917487316560045288701511544807371212382776473732633249091441158095110144 1015057850259396212307895982181089993337909157399106491705080179059679929148143883583712 ⟨101, of_decide_eq_true rfl⟩ cert125 cert252 (by decide +kernel) checked125 checked252
/-- The coverage subtree at node 253; `checked253` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert253 : Certificate 306 249 1817 := (.reject ⟨70, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked253 : Certificate.checkMask projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431432792632638164688764928 1015057850259396212307895982181089993337909157399106491702544877859223470345150477107424 cert253 = true := by
  decide +kernel
/-- The coverage subtree at node 123; `checked123` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert123 : Certificate 306 249 1817 := .split ⟨16, of_decide_eq_true rfl⟩ cert124 cert253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked123 : Certificate.checkMask projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431432792632638164688699392 1015057850259396212307895982181089993337909157399106491702544877859223470345150477107424 cert123 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431432792632638164688699392 1015057850259396212307895982181089993337909157399106491702544877859223470345150477107424 97777726865003900935917487316560045288701511544807371212382773938431432792632638164688764928 1015057850259396212307895982181089993337909157399106491702544877859223470345150477172960 ⟨16, of_decide_eq_true rfl⟩ cert124 cert253 (by decide +kernel) checked124 checked253
/-- The coverage subtree at node 254; `checked254` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert254 : Certificate 306 249 1817 := (.reject ⟨28, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked254 : Certificate.checkMask projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431432792632638164688699520 1015057850259396212307895982181089993337909157399106491702544877859223470345150477107296 cert254 = true := by
  decide +kernel
/-- The coverage subtree at node 122; `checked122` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert122 : Certificate 306 249 1817 := .split ⟨7, of_decide_eq_true rfl⟩ cert123 cert254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked122 : Certificate.checkMask projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431432792632638164688699392 1015057850259396212307895982181089993337909157399106491702544877859223470345150477107296 cert122 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726865003900935917487316560045288701511544807371212382773938431432792632638164688699392 1015057850259396212307895982181089993337909157399106491702544877859223470345150477107296 97777726865003900935917487316560045288701511544807371212382773938431432792632638164688699520 1015057850259396212307895982181089993337909157399106491702544877859223470345150477107424 ⟨7, of_decide_eq_true rfl⟩ cert123 cert254 (by decide +kernel) checked123 checked254
/-- The coverage subtree at node 48; `checked48` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert48 : Certificate 306 249 1817 := .split ⟨269, of_decide_eq_true rfl⟩ cert49 cert122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked48 : Certificate.checkMask projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015057850259396212307895982181089993337909157399106491702544877859223470345150477107296 cert48 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 1015057850259396212307895982181089993337909157399106491702544877859223470345150477107296 97777726865003900935917487316560045288701511544807371212382773938431432792632638164688699392 1015058798828191244402168892074599184509250291386820872630045489095751663169508487463008 ⟨269, of_decide_eq_true rfl⟩ cert49 cert122 (by decide +kernel) checked49 checked122
/-- The coverage subtree at node 46; `checked46` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert46 : Certificate 306 249 1817 := .split ⟨305, of_decide_eq_true rfl⟩ cert47 cert48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked46 : Certificate.checkMask projection candidates clauses 32592575621351777380295131014550050625863351606363423477645352058479994672013039208809627648 1015057850259396212307895982181089993337909157399106491702544877859223470345150477107296 cert46 = true := by
  exact Certificate.checkMask_split projection candidates clauses 32592575621351777380295131014550050625863351606363423477645352058479994672013039208809627648 1015057850259396212307895982181089993337909157399106491702544877859223470345150477107296 97777726864055332140885393043650151779510340203673383498001846437820196264439813806678343680 65186166300553814156802569925082282243640326506467359126848196924218060815897119748345823328 ⟨305, of_decide_eq_true rfl⟩ cert47 cert48 (by decide +kernel) checked47 checked48
/-- The coverage subtree at node 44; `checked44` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert44 : Certificate 306 249 1817 := .split ⟨304, of_decide_eq_true rfl⟩ cert45 cert46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked44 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651909875269632 1015057850259396212307895982181089993337909157399106491702544877859223470345150477107296 cert44 = true := by
  exact Certificate.checkMask_split projection candidates clauses 49039857307708443467467104868809893875799651909875269632 1015057850259396212307895982181089993337909157399106491702544877859223470345150477107296 32592575621351777380295131014550050625863351606363423477645352058479994672013039208809627648 32593590679202036776507438910532231666816832207812379116669949734547960019683732449411465312 ⟨304, of_decide_eq_true rfl⟩ cert45 cert46 (by decide +kernel) checked45 checked46
/-- The coverage subtree at node 255; `checked255` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert255 : Certificate 306 249 1817 := (.reject ⟨1154, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked255 : Certificate.checkMask projection candidates clauses 3450873173395330933574685639581980193330423295979069077233171987169280 1015057850259396208857022808785808099620531226260593765476990391774030192763888365207648 cert255 = true := by
  decide +kernel
/-- The coverage subtree at node 43; `checked43` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert43 : Certificate 306 249 1817 := .split ⟨231, of_decide_eq_true rfl⟩ cert44 cert255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked43 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651909875269632 1015057850259396208857022808785808099620531226260593765476990391774030192763888365207648 cert43 = true := by
  exact Certificate.checkMask_split projection candidates clauses 49039857307708443467467104868809893875799651909875269632 1015057850259396208857022808785808099620531226260593765476990391774030192763888365207648 3450873173395330933574685639581980193330423295979069077233171987169280 1015057850259396212307895982181089993337909157399106491702544877859223470345150477107296 ⟨231, of_decide_eq_true rfl⟩ cert44 cert255 (by decide +kernel) checked44 checked255
/-- The coverage subtree at node 256; `checked256` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert256 : Certificate 306 249 1817 := (.reject ⟨1275, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked256 : Certificate.checkMask projection candidates clauses 14821387422376473014217135120969359913662025504306861006944446552664790469181440 1015057835438008786480549794568722018508479021042035728274998194723459439751007771295840 cert256 = true := by
  decide +kernel
/-- The coverage subtree at node 42; `checked42` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert42 : Certificate 306 249 1817 := .split ⟨263, of_decide_eq_true rfl⟩ cert43 cert256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked42 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651909875269632 1015057835438008786480549794568722018508479021042035728274998194723459439751007771295840 cert42 = true := by
  exact Certificate.checkMask_split projection candidates clauses 49039857307708443467467104868809893875799651909875269632 1015057835438008786480549794568722018508479021042035728274998194723459439751007771295840 14821387422376473014217135120969359913662025504306861006944446552664790469181440 1015057850259396208857022808785808099620531226260593765476990391774030192763888365207648 ⟨263, of_decide_eq_true rfl⟩ cert43 cert256 (by decide +kernel) checked43 checked256
/-- The coverage subtree at node 257; `checked257` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert257 : Certificate 306 249 1817 := (.reject ⟨626, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked257 : Certificate.checkMask projection candidates clauses 49039857307708443467469701017239161289613917158039879680 1015057835438008786480549794568722018508479021042035725678849765456045625485759606685792 cert257 = true := by
  decide +kernel
/-- The coverage subtree at node 41; `checked41` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert41 : Certificate 306 249 1817 := .split ⟨111, of_decide_eq_true rfl⟩ cert42 cert257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked41 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651909875269632 1015057835438008786480549794568722018508479021042035725678849765456045625485759606685792 cert41 = true := by
  exact Certificate.checkMask_split projection candidates clauses 49039857307708443467467104868809893875799651909875269632 1015057835438008786480549794568722018508479021042035725678849765456045625485759606685792 49039857307708443467469701017239161289613917158039879680 1015057835438008786480549794568722018508479021042035728274998194723459439751007771295840 ⟨111, of_decide_eq_true rfl⟩ cert42 cert257 (by decide +kernel) checked42 checked257
/-- The coverage subtree at node 258; `checked258` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert258 : Certificate 306 249 1817 := (.reject ⟨1422, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked258 : Certificate.checkMask projection candidates clauses 994646472819573284310764496293690720058220010038162901985796763680194793676976626335744 20411362618435502169785298275080338307566719447340290797921811669726631460692855619680 cert258 = true := by
  decide +kernel
/-- The coverage subtree at node 40; `checked40` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert40 : Certificate 306 249 1817 := .split ⟨289, of_decide_eq_true rfl⟩ cert41 cert258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked40 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651909875269632 20411362618435502169785298275080338307566719447340290797921811669726631460692855619680 cert40 = true := by
  exact Certificate.checkMask_split projection candidates clauses 49039857307708443467467104868809893875799651909875269632 20411362618435502169785298275080338307566719447340290797921811669726631460692855619680 994646472819573284310764496293690720058220010038162901985796763680194793676976626335744 1015057835438008786480549794568722018508479021042035725678849765456045625485759606685792 ⟨289, of_decide_eq_true rfl⟩ cert41 cert258 (by decide +kernel) checked41 checked258
/-- The coverage subtree at node 259; `checked259` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert259 : Certificate 306 249 1817 := (.reject ⟨1408, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked259 : Certificate.checkMask projection candidates clauses 15541351137805832567355695254637191110446963155884583274883309171787033933551543255040 4870011480629669602429603020492187054427464734923174627907312391815397179051187634272 cert259 = true := by
  decide +kernel
/-- The coverage subtree at node 39; `checked39` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert39 : Certificate 306 249 1817 := .split ⟨283, of_decide_eq_true rfl⟩ cert40 cert259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked39 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651909875269632 4870011480629669602429603020492187054427464734923174627907312391815397179051187634272 cert39 = true := by
  exact Certificate.checkMask_split projection candidates clauses 49039857307708443467467104868809893875799651909875269632 4870011480629669602429603020492187054427464734923174627907312391815397179051187634272 15541351137805832567355695254637191110446963155884583274883309171787033933551543255040 20411362618435502169785298275080338307566719447340290797921811669726631460692855619680 ⟨283, of_decide_eq_true rfl⟩ cert40 cert259 (by decide +kernel) checked40 checked259
/-- The coverage subtree at node 260; `checked260` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert260 : Certificate 306 249 1817 := (.reject ⟨126, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked260 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651927055138816 4870011480629669602429603020492187054427464734923174627907312391815397179034007765088 cert260 = true := by
  decide +kernel
/-- The coverage subtree at node 38; `checked38` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert38 : Certificate 306 249 1817 := .split ⟨34, of_decide_eq_true rfl⟩ cert39 cert260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked38 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651909875269632 4870011480629669602429603020492187054427464734923174627907312391815397179034007765088 cert38 = true := by
  exact Certificate.checkMask_split projection candidates clauses 49039857307708443467467104868809893875799651909875269632 4870011480629669602429603020492187054427464734923174627907312391815397179034007765088 49039857307708443467467104868809893875799651927055138816 4870011480629669602429603020492187054427464734923174627907312391815397179051187634272 ⟨34, of_decide_eq_true rfl⟩ cert39 cert260 (by decide +kernel) checked39 checked260
/-- The coverage subtree at node 261; `checked261` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert261 : Certificate 306 249 1817 := (.reject ⟨1392, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked261 : Certificate.checkMask projection candidates clauses 3885337784451458141838923813696077670592522121571746147372434713353608222320292265984 984673696178211460590679206845149241142651056818895585403687572337588608623590768736 cert261 = true := by
  decide +kernel
/-- The coverage subtree at node 37; `checked37` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert37 : Certificate 306 249 1817 := .split ⟨281, of_decide_eq_true rfl⟩ cert38 cert261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked37 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651909875269632 984673696178211460590679206845149241142651056818895585403687572337588608623590768736 cert37 = true := by
  exact Certificate.checkMask_split projection candidates clauses 49039857307708443467467104868809893875799651909875269632 984673696178211460590679206845149241142651056818895585403687572337588608623590768736 3885337784451458141838923813696077670592522121571746147372434713353608222320292265984 4870011480629669602429603020492187054427464734923174627907312391815397179034007765088 ⟨281, of_decide_eq_true rfl⟩ cert38 cert261 (by decide +kernel) checked38 checked261
/-- The coverage subtree at node 262; `checked262` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert262 : Certificate 306 249 1817 := (.reject ⟨1388, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked262 : Certificate.checkMask projection candidates clauses 971334446112864535459730953460799310628911862993536865494716098745251794512479518720 13339250065346925130948253433389787821447637292825824777781367468136466020986519648 cert262 = true := by
  decide +kernel
/-- The coverage subtree at node 36; `checked36` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert36 : Certificate 306 249 1817 := .split ⟨279, of_decide_eq_true rfl⟩ cert37 cert262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked36 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651909875269632 13339250065346925130948253433389787821447637292825824777781367468136466020986519648 cert36 = true := by
  exact Certificate.checkMask_split projection candidates clauses 49039857307708443467467104868809893875799651909875269632 13339250065346925130948253433389787821447637292825824777781367468136466020986519648 971334446112864535459730953460799310628911862993536865494716098745251794512479518720 984673696178211460590679206845149241142651056818895585403687572337588608623590768736 ⟨279, of_decide_eq_true rfl⟩ cert37 cert262 (by decide +kernel) checked37 checked262
/-- The coverage subtree at node 263; `checked263` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert263 : Certificate 306 249 1817 := (.reject ⟨1366, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked263 : Certificate.checkMask projection candidates clauses 3794275180128377091639574085804542672244394324990814871254839988570949341916692480 9544974885218548039308679396625102456911686435302114775336421355365168588945096800 cert263 = true := by
  decide +kernel
/-- The coverage subtree at node 35; `checked35` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert35 : Certificate 306 249 1817 := .split ⟨271, of_decide_eq_true rfl⟩ cert36 cert263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked35 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651909875269632 9544974885218548039308679396625102456911686435302114775336421355365168588945096800 cert35 = true := by
  exact Certificate.checkMask_split projection candidates clauses 49039857307708443467467104868809893875799651909875269632 9544974885218548039308679396625102456911686435302114775336421355365168588945096800 3794275180128377091639574085804542672244394324990814871254839988570949341916692480 13339250065346925130948253433389787821447637292825824777781367468136466020986519648 ⟨271, of_decide_eq_true rfl⟩ cert36 cert263 (by decide +kernel) checked36 checked263
/-- The coverage subtree at node 264; `checked264` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert264 : Certificate 306 249 1817 := (.reject ⟨1363, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked264 : Certificate.checkMask projection candidates clauses 7588550360256754183279148122569228036780345182514524873699786101342246773958115328 1956424524961793856029531323095731727839784720254694770446529129822573724862251104 cert264 = true := by
  decide +kernel
/-- The coverage subtree at node 34; `checked34` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert34 : Certificate 306 249 1817 := .split ⟨272, of_decide_eq_true rfl⟩ cert35 cert264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked34 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651909875269632 1956424524961793856029531323095731727839784720254694770446529129822573724862251104 cert34 = true := by
  exact Certificate.checkMask_split projection candidates clauses 49039857307708443467467104868809893875799651909875269632 1956424524961793856029531323095731727839784720254694770446529129822573724862251104 7588550360256754183279148122569228036780345182514524873699786101342246773958115328 9544974885218548039308679396625102456911686435302114775336421355365168588945096800 ⟨272, of_decide_eq_true rfl⟩ cert35 cert264 (by decide +kernel) checked35 checked264
/-- The coverage subtree at node 32; `checked32` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert32 : Certificate 306 249 1817 := .split ⟨185, of_decide_eq_true rfl⟩ cert33 cert34
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked32 : Certificate.checkMask projection candidates clauses 0 1956424524961793856029531323095731727839784720254694770446529129822573724862251104 cert32 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1956424524961793856029531323095731727839784720254694770446529129822573724862251104 49039857307708443467467104868809893875799651909875269632 1956424524961793856029531372135589035548228187721799639256423005622225634737520736 ⟨185, of_decide_eq_true rfl⟩ cert33 cert34 (by decide +kernel) checked33 checked34
/-- The coverage subtree at node 265; `checked265` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert265 : Certificate 306 249 1817 := (.reject ⟨535, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked265 : Certificate.checkMask projection candidates clauses 9903520314283042199192993792 1956424524961793856029531323095731727839784720254694760543008815539531525669257312 cert265 = true := by
  decide +kernel
/-- The coverage subtree at node 31; `checked31` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert31 : Certificate 306 249 1817 := .split ⟨93, of_decide_eq_true rfl⟩ cert32 cert265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked31 : Certificate.checkMask projection candidates clauses 0 1956424524961793856029531323095731727839784720254694760543008815539531525669257312 cert31 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1956424524961793856029531323095731727839784720254694760543008815539531525669257312 9903520314283042199192993792 1956424524961793856029531323095731727839784720254694770446529129822573724862251104 ⟨93, of_decide_eq_true rfl⟩ cert32 cert265 (by decide +kernel) checked32 checked265
/-- The coverage subtree at node 266; `checked266` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert266 : Certificate 306 249 1817 := (.reject ⟨1293, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked266 : Certificate.checkMask projection candidates clauses 59285549689505892056868344324448208820874232148807968788202283012051522375647232 1897138975272287963972662978771283519018910488105886791754806532527480003293610080 cert266 = true := by
  decide +kernel
/-- The coverage subtree at node 30; `checked30` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert30 : Certificate 306 249 1817 := .split ⟨265, of_decide_eq_true rfl⟩ cert31 cert266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked30 : Certificate.checkMask projection candidates clauses 0 1897138975272287963972662978771283519018910488105886791754806532527480003293610080 cert30 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897138975272287963972662978771283519018910488105886791754806532527480003293610080 59285549689505892056868344324448208820874232148807968788202283012051522375647232 1956424524961793856029531323095731727839784720254694760543008815539531525669257312 ⟨265, of_decide_eq_true rfl⟩ cert31 cert266 (by decide +kernel) checked31 checked266
/-- The coverage subtree at node 267; `checked267` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert267 : Certificate 306 249 1817 := (.reject ⟨1248, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked267 : Certificate.checkMask projection candidates clauses 904625697166532776746648320380374280103671755200316906558262375061821325312 1897138070646590797439886232122963138644630384434131591437899974265104941472284768 cert267 = true := by
  decide +kernel
/-- The coverage subtree at node 29; `checked29` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert29 : Certificate 306 249 1817 := .split ⟨249, of_decide_eq_true rfl⟩ cert30 cert267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked29 : Certificate.checkMask projection candidates clauses 0 1897138070646590797439886232122963138644630384434131591437899974265104941472284768 cert29 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897138070646590797439886232122963138644630384434131591437899974265104941472284768 904625697166532776746648320380374280103671755200316906558262375061821325312 1897138975272287963972662978771283519018910488105886791754806532527480003293610080 ⟨249, of_decide_eq_true rfl⟩ cert30 cert267 (by decide +kernel) checked30 checked267
/-- The coverage subtree at node 268; `checked268` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert268 : Certificate 306 249 1817 := (.reject ⟨1244, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked268 : Certificate.checkMask projection candidates clauses 452312848583266388373324160190187140051835877600158453279131187530910662656 1897137618333742214173497858798802948457490332598253991279446695133917410561622112 cert268 = true := by
  decide +kernel
/-- The coverage subtree at node 28; `checked28` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert28 : Certificate 306 249 1817 := .split ⟨248, of_decide_eq_true rfl⟩ cert29 cert268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked28 : Certificate.checkMask projection candidates clauses 0 1897137618333742214173497858798802948457490332598253991279446695133917410561622112 cert28 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137618333742214173497858798802948457490332598253991279446695133917410561622112 452312848583266388373324160190187140051835877600158453279131187530910662656 1897138070646590797439886232122963138644630384434131591437899974265104941472284768 ⟨248, of_decide_eq_true rfl⟩ cert29 cert268 (by decide +kernel) checked29 checked268
/-- The coverage subtree at node 269; `checked269` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert269 : Certificate 306 249 1817 := (.reject ⟨1215, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked269 : Certificate.checkMask projection candidates clauses 28269553036454149273332760011886696253239742350009903329945699220681916416 1897137590064189177719348585466042936570794079358511641269543365188218189879705696 cert269 = true := by
  decide +kernel
/-- The coverage subtree at node 27; `checked27` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert27 : Certificate 306 249 1817 := .split ⟨244, of_decide_eq_true rfl⟩ cert28 cert269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked27 : Certificate.checkMask projection candidates clauses 0 1897137590064189177719348585466042936570794079358511641269543365188218189879705696 cert27 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064189177719348585466042936570794079358511641269543365188218189879705696 28269553036454149273332760011886696253239742350009903329945699220681916416 1897137618333742214173497858798802948457490332598253991279446695133917410561622112 ⟨244, of_decide_eq_true rfl⟩ cert28 cert269 (by decide +kernel) checked28 checked269
/-- The coverage subtree at node 270; `checked270` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert270 : Certificate 306 249 1817 := (.reject ⟨899, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked270 : Certificate.checkMask projection candidates clauses 12259964326927110866866776217202473468949912977468817408 1897137590064189177719348573206078609643683212491735424067069896238305212410888288 cert270 = true := by
  decide +kernel
/-- The coverage subtree at node 26; `checked26` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert26 : Certificate 306 249 1817 := .split ⟨183, of_decide_eq_true rfl⟩ cert27 cert270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked26 : Certificate.checkMask projection candidates clauses 0 1897137590064189177719348573206078609643683212491735424067069896238305212410888288 cert26 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064189177719348573206078609643683212491735424067069896238305212410888288 12259964326927110866866776217202473468949912977468817408 1897137590064189177719348585466042936570794079358511641269543365188218189879705696 ⟨183, of_decide_eq_true rfl⟩ cert27 cert270 (by decide +kernel) checked27 checked270
/-- The coverage subtree at node 271; `checked271` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert271 : Certificate 306 249 1817 := (.reject ⟨298, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked271 : Certificate.checkMask projection candidates clauses 72057594037927936 1897137590064189177719348573206078609643683212491735424067069896166247618372960352 cert271 = true := by
  decide +kernel
/-- The coverage subtree at node 25; `checked25` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert25 : Certificate 306 249 1817 := .split ⟨56, of_decide_eq_true rfl⟩ cert26 cert271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked25 : Certificate.checkMask projection candidates clauses 0 1897137590064189177719348573206078609643683212491735424067069896166247618372960352 cert25 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064189177719348573206078609643683212491735424067069896166247618372960352 72057594037927936 1897137590064189177719348573206078609643683212491735424067069896238305212410888288 ⟨56, of_decide_eq_true rfl⟩ cert26 cert271 (by decide +kernel) checked26 checked271
/-- The coverage subtree at node 272; `checked272` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert272 : Certificate 306 249 1817 := (.reject ⟨19, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked272 : Certificate.checkMask projection candidates clauses 64 1897137590064189177719348573206078609643683212491735424067069896166247618372960288 cert272 = true := by
  decide +kernel
/-- The coverage subtree at node 24; `checked24` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert24 : Certificate 306 249 1817 := .split ⟨6, of_decide_eq_true rfl⟩ cert25 cert272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked24 : Certificate.checkMask projection candidates clauses 0 1897137590064189177719348573206078609643683212491735424067069896166247618372960288 cert24 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064189177719348573206078609643683212491735424067069896166247618372960288 64 1897137590064189177719348573206078609643683212491735424067069896166247618372960352 ⟨6, of_decide_eq_true rfl⟩ cert25 cert272 (by decide +kernel) checked25 checked272
/-- The coverage subtree at node 273; `checked273` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert273 : Certificate 306 249 1817 := (.reject ⟨16, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked273 : Certificate.checkMask projection candidates clauses 32 1897137590064189177719348573206078609643683212491735424067069896166247618372960256 cert273 = true := by
  decide +kernel
/-- The coverage subtree at node 23; `checked23` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert23 : Certificate 306 249 1817 := .split ⟨5, of_decide_eq_true rfl⟩ cert24 cert273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked23 : Certificate.checkMask projection candidates clauses 0 1897137590064189177719348573206078609643683212491735424067069896166247618372960256 cert23 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064189177719348573206078609643683212491735424067069896166247618372960256 32 1897137590064189177719348573206078609643683212491735424067069896166247618372960288 ⟨5, of_decide_eq_true rfl⟩ cert24 cert273 (by decide +kernel) checked24 checked273
/-- The coverage subtree at node 274; `checked274` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert274 : Certificate 306 249 1817 := (.reject ⟨1067, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked274 : Certificate.checkMask projection candidates clauses 421249166674228746791672110734681729275580381602196445017243910144 1897137590064188756470181898977331817971572477810006148486688293969802601129050112 cert274 = true := by
  decide +kernel
/-- The coverage subtree at node 22; `checked22` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert22 : Certificate 306 249 1817 := .split ⟨218, of_decide_eq_true rfl⟩ cert23 cert274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked22 : Certificate.checkMask projection candidates clauses 0 1897137590064188756470181898977331817971572477810006148486688293969802601129050112 cert22 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188756470181898977331817971572477810006148486688293969802601129050112 421249166674228746791672110734681729275580381602196445017243910144 1897137590064189177719348573206078609643683212491735424067069896166247618372960256 ⟨218, of_decide_eq_true rfl⟩ cert23 cert274 (by decide +kernel) checked23 checked274
/-- The coverage subtree at node 275; `checked275` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert275 : Certificate 306 249 1817 := (.reject ⟨684, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked275 : Certificate.checkMask projection candidates clauses 2722258935367507707706996859454145691648 1897137590064188756470181898977331817971569755551070780978980586972943146983358464 cert275 = true := by
  decide +kernel
/-- The coverage subtree at node 21; `checked21` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert21 : Certificate 306 249 1817 := .split ⟨131, of_decide_eq_true rfl⟩ cert22 cert275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked21 : Certificate.checkMask projection candidates clauses 0 1897137590064188756470181898977331817971569755551070780978980586972943146983358464 cert21 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188756470181898977331817971569755551070780978980586972943146983358464 2722258935367507707706996859454145691648 1897137590064188756470181898977331817971572477810006148486688293969802601129050112 ⟨131, of_decide_eq_true rfl⟩ cert22 cert275 (by decide +kernel) checked22 checked275
/-- The coverage subtree at node 276; `checked276` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert276 : Certificate 306 249 1817 := (.reject ⟨1061, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked276 : Certificate.checkMask projection candidates clauses 210624583337114373395836055367340864637790190801098222508621955072 1897137590064188545845598561862958422135514388210206143188789785874720638361403392 cert276 = true := by
  decide +kernel
/-- The coverage subtree at node 20; `checked20` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert20 : Certificate 306 249 1817 := .split ⟨217, of_decide_eq_true rfl⟩ cert21 cert276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked20 : Certificate.checkMask projection candidates clauses 0 1897137590064188545845598561862958422135514388210206143188789785874720638361403392 cert20 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545845598561862958422135514388210206143188789785874720638361403392 210624583337114373395836055367340864637790190801098222508621955072 1897137590064188756470181898977331817971569755551070780978980586972943146983358464 ⟨217, of_decide_eq_true rfl⟩ cert21 cert276 (by decide +kernel) checked21 checked276
/-- The coverage subtree at node 277; `checked277` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert277 : Certificate 306 249 1817 := (.reject ⟨1029, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked277 : Certificate.checkMask projection candidates clauses 25711008708143844408671393477458601640355247900524685364822016 1897137590064188545819887553154814577726842994732747541548434537974195952996581376 cert277 = true := by
  decide +kernel
/-- The coverage subtree at node 19; `checked19` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert19 : Certificate 306 249 1817 := .split ⟨204, of_decide_eq_true rfl⟩ cert20 cert277
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked19 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819887553154814577726842994732747541548434537974195952996581376 cert19 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819887553154814577726842994732747541548434537974195952996581376 25711008708143844408671393477458601640355247900524685364822016 1897137590064188545845598561862958422135514388210206143188789785874720638361403392 ⟨204, of_decide_eq_true rfl⟩ cert20 cert277 (by decide +kernel) checked20 checked277
/-- The coverage subtree at node 278; `checked278` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert278 : Certificate 306 249 1817 := (.reject ⟨978, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked278 : Certificate.checkMask projection candidates clauses 100433627766186892221372630771322662657637687111424552206336 1897137590064188545819787119527048390834621622101976218885776900287084528444375040 cert278 = true := by
  decide +kernel
/-- The coverage subtree at node 18; `checked18` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert18 : Certificate 306 249 1817 := .split ⟨196, of_decide_eq_true rfl⟩ cert19 cert278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked18 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787119527048390834621622101976218885776900287084528444375040 cert18 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787119527048390834621622101976218885776900287084528444375040 100433627766186892221372630771322662657637687111424552206336 1897137590064188545819887553154814577726842994732747541548434537974195952996581376 ⟨196, of_decide_eq_true rfl⟩ cert19 cert278 (by decide +kernel) checked19 checked278
/-- The coverage subtree at node 279; `checked279` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert279 : Certificate 306 249 1817 := (.reject ⟨497, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked279 : Certificate.checkMask projection candidates clauses 77371252455336267181195264 1897137590064188545819787119527048390834621622101976218808405647831748261263179776 cert279 = true := by
  decide +kernel
/-- The coverage subtree at node 17; `checked17` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert17 : Certificate 306 249 1817 := .split ⟨86, of_decide_eq_true rfl⟩ cert18 cert279
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked17 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787119527048390834621622101976218808405647831748261263179776 cert17 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787119527048390834621622101976218808405647831748261263179776 77371252455336267181195264 1897137590064188545819787119527048390834621622101976218885776900287084528444375040 ⟨86, of_decide_eq_true rfl⟩ cert18 cert279 (by decide +kernel) checked18 checked279
/-- The coverage subtree at node 280; `checked280` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert280 : Certificate 306 249 1817 := (.reject ⟨940, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked280 : Certificate.checkMask projection candidates clauses 98079714615416886934934209737619787751599303819750539264 1897137590064188545819787021447333775417734687167766481188617896232444441512640512 cert280 = true := by
  decide +kernel
/-- The coverage subtree at node 16; `checked16` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert16 : Certificate 306 249 1817 := .split ⟨186, of_decide_eq_true rfl⟩ cert17 cert280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked16 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787021447333775417734687167766481188617896232444441512640512 cert16 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787021447333775417734687167766481188617896232444441512640512 98079714615416886934934209737619787751599303819750539264 1897137590064188545819787119527048390834621622101976218808405647831748261263179776 ⟨186, of_decide_eq_true rfl⟩ cert17 cert280 (by decide +kernel) checked17 checked280
/-- The coverage subtree at node 281; `checked281` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert281 : Certificate 306 249 1817 := (.reject ⟨522, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked281 : Certificate.checkMask projection candidates clauses 1237940039285380274899124224 1897137590064188545819787021447333775417734687167766479950677856947064166613516288 cert281 = true := by
  decide +kernel
/-- The coverage subtree at node 15; `checked15` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert15 : Certificate 306 249 1817 := .split ⟨90, of_decide_eq_true rfl⟩ cert16 cert281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked15 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787021447333775417734687167766479950677856947064166613516288 cert15 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787021447333775417734687167766479950677856947064166613516288 1237940039285380274899124224 1897137590064188545819787021447333775417734687167766481188617896232444441512640512 ⟨90, of_decide_eq_true rfl⟩ cert16 cert281 (by decide +kernel) checked16 checked281
/-- The coverage subtree at node 282; `checked282` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert282 : Certificate 306 249 1817 := (.reject ⟨512, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked282 : Certificate.checkMask projection candidates clauses 618970019642690137449562112 1897137590064188545819787021447333775417734687167766479331707837304374029163954176 cert282 = true := by
  decide +kernel
/-- The coverage subtree at node 14; `checked14` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert14 : Certificate 306 249 1817 := .split ⟨89, of_decide_eq_true rfl⟩ cert15 cert282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked14 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787021447333775417734687167766479331707837304374029163954176 cert14 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787021447333775417734687167766479331707837304374029163954176 618970019642690137449562112 1897137590064188545819787021447333775417734687167766479950677856947064166613516288 ⟨89, of_decide_eq_true rfl⟩ cert15 cert282 (by decide +kernel) checked15 checked282
/-- The coverage subtree at node 283; `checked283` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert283 : Certificate 306 249 1817 := (.reject ⟨210, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked283 : Certificate.checkMask projection candidates clauses 35184372088832 1897137590064188545819787021447333775417734687167766479331707837304338844791865344 cert283 = true := by
  decide +kernel
/-- The coverage subtree at node 13; `checked13` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert13 : Certificate 306 249 1817 := .split ⟨45, of_decide_eq_true rfl⟩ cert14 cert283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked13 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787021447333775417734687167766479331707837304338844791865344 cert13 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787021447333775417734687167766479331707837304338844791865344 35184372088832 1897137590064188545819787021447333775417734687167766479331707837304374029163954176 ⟨45, of_decide_eq_true rfl⟩ cert14 cert283 (by decide +kernel) checked14 checked283
/-- The coverage subtree at node 284; `checked284` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert284 : Certificate 306 249 1817 := (.reject ⟨893, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked284 : Certificate.checkMask projection candidates clauses 3064991081731777716716694054300618367237478244367204352 1897137590064188545819787018382342693685956970451072425031089470066860600424660992 cert284 = true := by
  decide +kernel
/-- The coverage subtree at node 12; `checked12` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert12 : Certificate 306 249 1817 := .split ⟨181, of_decide_eq_true rfl⟩ cert13 cert284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked12 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787018382342693685956970451072425031089470066860600424660992 cert12 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787018382342693685956970451072425031089470066860600424660992 3064991081731777716716694054300618367237478244367204352 1897137590064188545819787021447333775417734687167766479331707837304338844791865344 ⟨181, of_decide_eq_true rfl⟩ cert13 cert284 (by decide +kernel) checked13 checked284
/-- The coverage subtree at node 285; `checked285` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert285 : Certificate 306 249 1817 := (.reject ⟨205, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked285 : Certificate.checkMask projection candidates clauses 17592186044416 1897137590064188545819787018382342693685956970451072425031089470066843008238616576 cert285 = true := by
  decide +kernel
/-- The coverage subtree at node 11; `checked11` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert11 : Certificate 306 249 1817 := .split ⟨44, of_decide_eq_true rfl⟩ cert12 cert285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked11 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787018382342693685956970451072425031089470066843008238616576 cert11 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787018382342693685956970451072425031089470066843008238616576 17592186044416 1897137590064188545819787018382342693685956970451072425031089470066860600424660992 ⟨44, of_decide_eq_true rfl⟩ cert12 cert285 (by decide +kernel) checked12 checked285
/-- The coverage subtree at node 286; `checked286` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert286 : Certificate 306 249 1817 := (.reject ⟨803, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked286 : Certificate.checkMask projection candidates clauses 11417981541647679048466287755595961091061972992 1897137590064188545819787018382342682267975428803393376564801714470881917176643584 cert286 = true := by
  decide +kernel
/-- The coverage subtree at node 10; `checked10` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert10 : Certificate 306 249 1817 := .split ⟨153, of_decide_eq_true rfl⟩ cert11 cert286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked10 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787018382342682267975428803393376564801714470881917176643584 cert10 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787018382342682267975428803393376564801714470881917176643584 11417981541647679048466287755595961091061972992 1897137590064188545819787018382342693685956970451072425031089470066843008238616576 ⟨153, of_decide_eq_true rfl⟩ cert11 cert286 (by decide +kernel) checked11 checked286
/-- The coverage subtree at node 287; `checked287` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert287 : Certificate 306 249 1817 := (.reject ⟨634, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked287 : Certificate.checkMask projection candidates clauses 41538374868278621028243970633760768 1897137590064188545819787018382342682267975428761855001696523093442637946542882816 cert287 = true := by
  decide +kernel
/-- The coverage subtree at node 9; `checked9` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert9 : Certificate 306 249 1817 := .split ⟨115, of_decide_eq_true rfl⟩ cert10 cert287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked9 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001696523093442637946542882816 cert9 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001696523093442637946542882816 41538374868278621028243970633760768 1897137590064188545819787018382342682267975428803393376564801714470881917176643584 ⟨115, of_decide_eq_true rfl⟩ cert10 cert287 (by decide +kernel) checked10 checked287
/-- The coverage subtree at node 288; `checked288` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert288 : Certificate 306 249 1817 := (.reject ⟨511, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked288 : Certificate.checkMask projection candidates clauses 309485009821345068724781056 1897137590064188545819787018382342682267975428761855001387038083621292877818101760 cert288 = true := by
  decide +kernel
/-- The coverage subtree at node 8; `checked8` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert8 : Certificate 306 249 1817 := .split ⟨88, of_decide_eq_true rfl⟩ cert9 cert288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked8 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001387038083621292877818101760 cert8 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001387038083621292877818101760 309485009821345068724781056 1897137590064188545819787018382342682267975428761855001696523093442637946542882816 ⟨88, of_decide_eq_true rfl⟩ cert9 cert288 (by decide +kernel) checked9 checked288
/-- The coverage subtree at node 289; `checked289` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert289 : Certificate 306 249 1817 := (.reject ⟨504, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked289 : Certificate.checkMask projection candidates clauses 154742504910672534362390528 1897137590064188545819787018382342682267975428761855001232295578710620343455711232 cert289 = true := by
  decide +kernel
/-- The coverage subtree at node 7; `checked7` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert7 : Certificate 306 249 1817 := .split ⟨87, of_decide_eq_true rfl⟩ cert8 cert289
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked7 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001232295578710620343455711232 cert7 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001232295578710620343455711232 154742504910672534362390528 1897137590064188545819787018382342682267975428761855001387038083621292877818101760 ⟨87, of_decide_eq_true rfl⟩ cert8 cert289 (by decide +kernel) checked8 checked289
/-- The coverage subtree at node 290; `checked290` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert290 : Certificate 306 249 1817 := (.reject ⟨462, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked290 : Certificate.checkMask projection candidates clauses 9671406556917033397649408 1897137590064188545819787018382342682267975428761855001222624172153703310058061824 cert290 = true := by
  decide +kernel
/-- The coverage subtree at node 6; `checked6` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert6 : Certificate 306 249 1817 := .split ⟨83, of_decide_eq_true rfl⟩ cert7 cert290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked6 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001222624172153703310058061824 cert6 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001222624172153703310058061824 9671406556917033397649408 1897137590064188545819787018382342682267975428761855001232295578710620343455711232 ⟨83, of_decide_eq_true rfl⟩ cert7 cert290 (by decide +kernel) checked7 checked290
/-- The coverage subtree at node 291; `checked291` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert291 : Certificate 306 249 1817 := (.reject ⟨434, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked291 : Certificate.checkMask projection candidates clauses 151115727451828646838272 1897137590064188545819787018382342682267975428761855001222473056426251481411223552 cert291 = true := by
  decide +kernel
/-- The coverage subtree at node 5; `checked5` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert5 : Certificate 306 249 1817 := .split ⟨77, of_decide_eq_true rfl⟩ cert6 cert291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked5 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001222473056426251481411223552 cert5 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001222473056426251481411223552 151115727451828646838272 1897137590064188545819787018382342682267975428761855001222624172153703310058061824 ⟨77, of_decide_eq_true rfl⟩ cert6 cert291 (by decide +kernel) checked6 checked291
/-- The coverage subtree at node 292; `checked292` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert292 : Certificate 306 249 1817 := (.reject ⟨292, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked292 : Certificate.checkMask projection candidates clauses 36028797018963968 1897137590064188545819787018382342682267975428761855001222473056390222684392259584 cert292 = true := by
  decide +kernel
/-- The coverage subtree at node 4; `checked4` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert4 : Certificate 306 249 1817 := .split ⟨55, of_decide_eq_true rfl⟩ cert5 cert292
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked4 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001222473056390222684392259584 cert4 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001222473056390222684392259584 36028797018963968 1897137590064188545819787018382342682267975428761855001222473056426251481411223552 ⟨55, of_decide_eq_true rfl⟩ cert5 cert292 (by decide +kernel) checked5 checked292
/-- The coverage subtree at node 293; `checked293` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert293 : Certificate 306 249 1817 := (.reject ⟨279, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked293 : Certificate.checkMask projection candidates clauses 4503599627370496 1897137590064188545819787018382342682267975428761855001222473056385719084764889088 cert293 = true := by
  decide +kernel
/-- The coverage subtree at node 3; `checked3` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert3 : Certificate 306 249 1817 := .split ⟨52, of_decide_eq_true rfl⟩ cert4 cert293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked3 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001222473056385719084764889088 cert3 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001222473056385719084764889088 4503599627370496 1897137590064188545819787018382342682267975428761855001222473056390222684392259584 ⟨52, of_decide_eq_true rfl⟩ cert4 cert293 (by decide +kernel) checked4 checked293
/-- The coverage subtree at node 294; `checked294` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert294 : Certificate 306 249 1817 := (.reject ⟨215, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked294 : Certificate.checkMask projection candidates clauses 70368744177664 1897137590064188545819787018382342682267975428761855001222473056385648716020711424 cert294 = true := by
  decide +kernel
/-- The coverage subtree at node 2; `checked2` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert2 : Certificate 306 249 1817 := .split ⟨46, of_decide_eq_true rfl⟩ cert3 cert294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked2 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001222473056385648716020711424 cert2 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001222473056385648716020711424 70368744177664 1897137590064188545819787018382342682267975428761855001222473056385719084764889088 ⟨46, of_decide_eq_true rfl⟩ cert3 cert294 (by decide +kernel) checked3 checked294
/-- The coverage subtree at node 296; `checked296` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert296 : Certificate 306 249 1817 := (.reject ⟨1348, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked296 : Certificate.checkMask projection candidates clauses 1897137590064188545819787018382342682267975428761855001222473056385648716020711424 137438953472 cert296 = true := by
  decide +kernel
/-- The coverage subtree at node 298; `checked298` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert298 : Certificate 306 249 1817 := (.reject ⟨133, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked298 : Certificate.checkMask projection candidates clauses 1897137590064188545819787018382342682267975428761855001222473056385648853459664896 948568795032094272909893509191171341133987714380927500611236528192824358010355712 cert298 = true := by
  decide +kernel
/-- The coverage subtree at node 300; `checked300` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert300 : Certificate 306 249 1817 := (.reject ⟨1333, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked300 : Certificate.checkMask projection candidates clauses 2845706385096282818729680527573514023401963143142782501833709584578473211470020608 302231454903657293676544 cert300 = true := by
  decide +kernel
/-- The coverage subtree at node 302; `checked302` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert302 : Certificate 306 249 1817 := (.reject ⟨444, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked302 : Certificate.checkMask projection candidates clauses 2845706385096282818729680527573514023401963143142782501834011816033376868763697152 474284397516047136454946754595585670566993857190463750305618264096412179005177856 cert302 = true := by
  decide +kernel
/-- The coverage subtree at node 304; `checked304` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert304 : Certificate 306 249 1817 := (.reject ⟨1334, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked304 : Certificate.checkMask projection candidates clauses 3319990782612329955184627282169099693968957000333246252139630080129789047768875008 6582018229284824168619876730229402019930943462534319453394436096 cert304 = true := by
  decide +kernel
/-- The coverage subtree at node 306; `checked306` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert306 : Certificate 306 249 1817 := (.reject ⟨1335, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked306 : Certificate.checkMask projection candidates clauses 3319990782612329961766645511453923862588833730562648272070573542664108501163311104 237142198758023568227473377297792835283496928595231875152809132048206089502588928 cert306 = true := by
  decide +kernel
/-- The coverage subtree at node 308; `checked308` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert308 : Certificate 306 249 1817 := (.reject ⟨1349, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked308 : Certificate.checkMask projection candidates clauses 3557132981370353529994118888751716697872330659157880147223382674712314590665900032 5575186299632655785383929568162090376495104 cert308 = true := by
  decide +kernel
/-- The coverage subtree at node 310; `checked310` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert310 : Certificate 306 249 1817 := (.reject ⟨760, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked310 : Certificate.checkMask projection candidates clauses 3557132981370353529994118888751716697877905845457512803008766604280476681042395136 22300745198530623141535718272648361505980416 cert310 = true := by
  decide +kernel
/-- The coverage subtree at node 312; `checked312` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert312 : Certificate 306 249 1817 := (.reject ⟨761, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked312 : Certificate.checkMask projection candidates clauses 3557132981370353529994118888751716697900206590656043426150302322553125042548375552 178405961588244985132285746181186892047843328 cert312 = true := by
  decide +kernel
/-- The coverage subtree at node 314; `checked314` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert314 : Certificate 306 249 1817 := (.reject ⟨766, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked314 : Certificate.checkMask projection candidates clauses 3557132981370353529994118888751716698078612552244288411282588068734311934596218880 248661618204893321077691124073410420050228075398673858720231988446579748506266687766528 cert314 = true := by
  decide +kernel
/-- The coverage subtree at node 316; `checked316` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert316 : Certificate 306 249 1817 := (.reject ⟨771, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked316 : Certificate.checkMask projection candidates clauses 248665175337874691431221118192299171766926154011226103008643271034648482818201283985408 274877906944 cert316 = true := by
  decide +kernel
/-- The coverage subtree at node 318; `checked318` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert318 : Certificate 306 249 1817 := (.reject ⟨773, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked318 : Certificate.checkMask projection candidates clauses 248665175337874691431221118192299171766926154011226103008643271034648482818476161892352 4074071952668972172536891376818756322102936787331872501272280898708762599526673412366794752 cert318 = true := by
  decide +kernel
/-- The coverage subtree at node 320; `checked320` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert320 : Certificate 306 249 1817 := (.reject ⟨775, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked320 : Certificate.checkMask projection candidates clauses 4074320617844310047228322597936948621274703713485883727375289541979797248009491888528687104 3978585891278293137243057985174566720803649206378781739523711815145275976100267004264448 cert320 = true := by
  decide +kernel
/-- The coverage subtree at node 322; `checked322` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert322 : Certificate 306 249 1817 := (.reject ⟨1350, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked322 : Certificate.checkMask projection candidates clauses 4078299203735588340365565655922123187995507362692262509114813253794942523985592155532951552 356811923176489970264571492362373784095686656 cert322 = true := by
  decide +kernel
/-- The coverage subtree at node 324; `checked324` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert324 : Certificate 306 249 1817 := (.reject ⟨1352, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked324 : Certificate.checkMask projection candidates clauses 4078299203735588340365565655922123187995507363049074432291303224059514016347965939628638208 23384026197294446691258957323460528314494920687616 cert324 = true := by
  decide +kernel
/-- The coverage subtree at node 326; `checked326` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert326 : Certificate 306 249 1817 := (.reject ⟨849, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked326 : Certificate.checkMask projection candidates clauses 4078299203735588340365565655922123187995530747075271726737994483016837476876280434549325824 3291009114642412084309938365114701009965471731267159726697218048 cert326 = true := by
  decide +kernel
/-- The coverage subtree at node 328; `checked328` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert328 : Certificate 306 249 1817 := (.reject ⟨1045, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked328 : Certificate.checkMask projection candidates clauses 4078299203735588340365565659213132302637942831385210091852695492982309208143440161246543872 113078212145816597093331040047546785012958969400039613319782796882727665664 cert328 = true := by
  decide +kernel
/-- The coverage subtree at node 330; `checked330` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert330 : Certificate 306 249 1817 := (.reject ⟨1353, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked330 : Certificate.checkMask projection candidates clauses 4078299203735588453443777805029729395968982878931995104811664893021922527926237043974209536 13164036458569648337239753460458804039861886925068638906788872192 cert330 = true := by
  decide +kernel
/-- The coverage subtree at node 332; `checked332` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert332 : Certificate 306 249 1817 := (.reject ⟨1354, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked332 : Certificate.checkMask projection candidates clauses 4078299203735588453443777818193765854538631216171748565270468932883809452994875950763081728 107839786668602559178668060348078522694548577690162289924414440996864 cert332 = true := by
  decide +kernel
/-- The coverage subtree at node 346; `checked346` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert346 : Certificate 306 249 1817 := (.reject ⟨748, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked346 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 87128236690527840668721646990584696864768 cert346 = true := by
  decide +kernel
/-- The coverage subtree at node 348; `checked348` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert348 : Certificate 306 249 1817 := (.reject ⟨75, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked348 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204340736 87128236690527840668721646990584697126912 cert348 = true := by
  decide +kernel
/-- The coverage subtree at node 356; `checked356` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert356 : Certificate 306 249 1817 := (.reject ⟨958, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked356 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204865024 59285549689505892056868417884234170383670458343795609755247876191872634247512064 cert356 = true := by
  decide +kernel
/-- The coverage subtree at node 362; `checked362` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert362 : Certificate 306 249 1817 := (.reject ⟨1728, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked362 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434506137667191940540111260268350271393491084452275080134656 32592583392086633415995890625886905546378058396612553391038594538419680229181905202327912448 cert362 = true := by
  decide +kernel
/-- The coverage subtree at node 364; `checked364` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert364 : Certificate 306 249 1817 := (.reject ⟨1340, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked364 : Certificate.checkMask projection candidates clauses 36670874825087365833739016672530485082961161490595520121438515539941494287297839574014492672 7770734856035700759611336854969554564097957573381026500848222693917081493785928597504 cert364 = true := by
  decide +kernel
/-- The coverage subtree at node 366; `checked366` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert366 : Certificate 306 249 1817 := (.reject ⟨1776, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked366 : Certificate.checkMask projection candidates clauses 36670874825087365833739016672530485082961161490595520121604669039414608771410815456549535744 65185159013438410796291021640436956123201552695267533401216841728089781025395292501262270464 cert366 = true := by
  decide +kernel
/-- The coverage subtree at node 368; `checked368` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert368 : Certificate 306 249 1817 := (.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨162, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨165, of_decide_eq_true rfl⟩
(.split ⟨160, of_decide_eq_true rfl⟩
(.split ⟨161, of_decide_eq_true rfl⟩
(.split ⟨166, of_decide_eq_true rfl⟩
(.split ⟨163, of_decide_eq_true rfl⟩
(.split ⟨167, of_decide_eq_true rfl⟩
(.split ⟨168, of_decide_eq_true rfl⟩
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨181, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨183, of_decide_eq_true rfl⟩
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨204, of_decide_eq_true rfl⟩
(.split ⟨207, of_decide_eq_true rfl⟩
(.split ⟨225, of_decide_eq_true rfl⟩
(.split ⟨229, of_decide_eq_true rfl⟩
(.split ⟨240, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨223, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨283, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨189, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.accept ⟨208, of_decide_eq_true rfl⟩)
(.accept ⟨210, of_decide_eq_true rfl⟩))
(.reject ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨297, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.accept ⟨209, of_decide_eq_true rfl⟩)
(.accept ⟨211, of_decide_eq_true rfl⟩))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.reject ⟨978, of_decide_eq_true rfl⟩))
(.reject ⟨798, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩)))
(.reject ⟨1313, of_decide_eq_true rfl⟩))
(.reject ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨1033, of_decide_eq_true rfl⟩))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨618, of_decide_eq_true rfl⟩))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1172, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1173, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨767, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨768, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1174, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1175, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨212, of_decide_eq_true rfl⟩)
(.accept ⟨213, of_decide_eq_true rfl⟩))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨541, of_decide_eq_true rfl⟩))
(.reject ⟨1176, of_decide_eq_true rfl⟩))))))))
(.reject ⟨978, of_decide_eq_true rfl⟩))
(.reject ⟨798, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩))))
(.reject ⟨991, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨173, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨954, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1183, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1376, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1377, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1378, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨551, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1379, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1381, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨1382, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨1383, of_decide_eq_true rfl⟩)
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨222, of_decide_eq_true rfl⟩)
(.accept ⟨223, of_decide_eq_true rfl⟩))
(.reject ⟨1313, of_decide_eq_true rfl⟩))
(.reject ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨1033, of_decide_eq_true rfl⟩))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩)))
(.reject ⟨1055, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1375, of_decide_eq_true rfl⟩))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨1222, of_decide_eq_true rfl⟩))
(.reject ⟨1208, of_decide_eq_true rfl⟩))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.reject ⟨618, of_decide_eq_true rfl⟩))
(.reject ⟨1173, of_decide_eq_true rfl⟩))
(.reject ⟨1057, of_decide_eq_true rfl⟩)))))))
(.reject ⟨834, of_decide_eq_true rfl⟩))
(.reject ⟨867, of_decide_eq_true rfl⟩))
(.reject ⟨865, of_decide_eq_true rfl⟩))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨781, of_decide_eq_true rfl⟩))
(.reject ⟨769, of_decide_eq_true rfl⟩))
(.reject ⟨129, of_decide_eq_true rfl⟩))
(.reject ⟨767, of_decide_eq_true rfl⟩))
(.reject ⟨756, of_decide_eq_true rfl⟩))
(.reject ⟨753, of_decide_eq_true rfl⟩))
(.reject ⟨762, of_decide_eq_true rfl⟩))
(.reject ⟨282, of_decide_eq_true rfl⟩))
(.reject ⟨660, of_decide_eq_true rfl⟩))
(.reject ⟨430, of_decide_eq_true rfl⟩))
(.reject ⟨659, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨265, of_decide_eq_true rfl⟩))
(.reject ⟨61, of_decide_eq_true rfl⟩)))
(.reject ⟨54, of_decide_eq_true rfl⟩))
(.reject ⟨52, of_decide_eq_true rfl⟩))
(.reject ⟨47, of_decide_eq_true rfl⟩)))
(.reject ⟨1231, of_decide_eq_true rfl⟩))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨816, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨817, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨820, of_decide_eq_true rfl⟩)
(.split ⟨224, of_decide_eq_true rfl⟩
(.reject ⟨87, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.reject ⟨1360, of_decide_eq_true rfl⟩)
(.split ⟨218, of_decide_eq_true rfl⟩
(.reject ⟨230, of_decide_eq_true rfl⟩)
(.split ⟨230, of_decide_eq_true rfl⟩
(.reject ⟨1074, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨1092, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨223, of_decide_eq_true rfl⟩)
(.split ⟨281, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨289, of_decide_eq_true rfl⟩
(.reject ⟨626, of_decide_eq_true rfl⟩)
(.split ⟨172, of_decide_eq_true rfl⟩
(.reject ⟨1094, of_decide_eq_true rfl⟩)
(.split ⟨257, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨255, of_decide_eq_true rfl⟩
(.reject ⟨1434, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨953, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨244, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨1439, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1440, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨767, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨768, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.accept ⟨215, of_decide_eq_true rfl⟩)
(.accept ⟨217, of_decide_eq_true rfl⟩))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.accept ⟨216, of_decide_eq_true rfl⟩)
(.accept ⟨218, of_decide_eq_true rfl⟩))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.reject ⟨978, of_decide_eq_true rfl⟩))
(.reject ⟨798, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩)))
(.reject ⟨1313, of_decide_eq_true rfl⟩))
(.reject ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨1033, of_decide_eq_true rfl⟩))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨618, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1172, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1174, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1175, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨303, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨219, of_decide_eq_true rfl⟩)
(.accept ⟨220, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.reject ⟨1466, of_decide_eq_true rfl⟩))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1176, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩))
(.reject ⟨544, of_decide_eq_true rfl⟩))))
(.reject ⟨978, of_decide_eq_true rfl⟩))
(.reject ⟨798, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨1154, of_decide_eq_true rfl⟩))
(.reject ⟨1276, of_decide_eq_true rfl⟩))
(.reject ⟨1216, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))
(.reject ⟨1211, of_decide_eq_true rfl⟩))
(.reject ⟨1088, of_decide_eq_true rfl⟩))
(.reject ⟨839, of_decide_eq_true rfl⟩))
(.reject ⟨633, of_decide_eq_true rfl⟩))
(.reject ⟨627, of_decide_eq_true rfl⟩))
(.reject ⟨1438, of_decide_eq_true rfl⟩)))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨1436, of_decide_eq_true rfl⟩)))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨297, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨1070, of_decide_eq_true rfl⟩))
(.reject ⟨1022, of_decide_eq_true rfl⟩))
(.reject ⟨432, of_decide_eq_true rfl⟩))
(.reject ⟨1433, of_decide_eq_true rfl⟩))
(.reject ⟨1263, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨991, of_decide_eq_true rfl⟩))
(.reject ⟨932, of_decide_eq_true rfl⟩))))
(.reject ⟨61, of_decide_eq_true rfl⟩))))
(.reject ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))
(.reject ⟨343, of_decide_eq_true rfl⟩)))
(.reject ⟨1338, of_decide_eq_true rfl⟩))
(.reject ⟨1179, of_decide_eq_true rfl⟩))
(.reject ⟨966, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨262, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨386, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨783, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨217, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨221, of_decide_eq_true rfl⟩
(.split ⟨237, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨244, of_decide_eq_true rfl⟩
(.split ⟨252, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨176, of_decide_eq_true rfl⟩
(.split ⟨177, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨260, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨264, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨955, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨225, of_decide_eq_true rfl⟩)
(.accept ⟨226, of_decide_eq_true rfl⟩)))
(.reject ⟨541, of_decide_eq_true rfl⟩))
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨954, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1183, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1376, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1377, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1378, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨551, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1379, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1381, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨1382, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨1383, of_decide_eq_true rfl⟩)
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨173, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨227, of_decide_eq_true rfl⟩)
(.accept ⟨228, of_decide_eq_true rfl⟩))
(.reject ⟨834, of_decide_eq_true rfl⟩))
(.reject ⟨867, of_decide_eq_true rfl⟩))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨811, of_decide_eq_true rfl⟩))
(.reject ⟨781, of_decide_eq_true rfl⟩))
(.reject ⟨1384, of_decide_eq_true rfl⟩)))
(.reject ⟨1055, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1375, of_decide_eq_true rfl⟩))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨1222, of_decide_eq_true rfl⟩))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.reject ⟨978, of_decide_eq_true rfl⟩))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.reject ⟨1180, of_decide_eq_true rfl⟩))
(.reject ⟨1057, of_decide_eq_true rfl⟩)))))))
(.reject ⟨282, of_decide_eq_true rfl⟩))
(.reject ⟨660, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.reject ⟨1182, of_decide_eq_true rfl⟩)))
(.reject ⟨1231, of_decide_eq_true rfl⟩))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨816, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨817, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨820, of_decide_eq_true rfl⟩)
(.split ⟨224, of_decide_eq_true rfl⟩
(.reject ⟨87, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.reject ⟨1360, of_decide_eq_true rfl⟩)
(.split ⟨218, of_decide_eq_true rfl⟩
(.reject ⟨230, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨230, of_decide_eq_true rfl⟩
(.reject ⟨1074, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨1092, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨223, of_decide_eq_true rfl⟩)
(.split ⟨281, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨289, of_decide_eq_true rfl⟩
(.reject ⟨626, of_decide_eq_true rfl⟩)
(.split ⟨172, of_decide_eq_true rfl⟩
(.reject ⟨1094, of_decide_eq_true rfl⟩)
(.split ⟨257, of_decide_eq_true rfl⟩
(.split ⟨255, of_decide_eq_true rfl⟩
(.reject ⟨1434, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨953, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨1439, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1440, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨767, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨768, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨955, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨303, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨232, of_decide_eq_true rfl⟩)
(.accept ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.reject ⟨1466, of_decide_eq_true rfl⟩))
(.reject ⟨544, of_decide_eq_true rfl⟩)))
(.reject ⟨541, of_decide_eq_true rfl⟩))
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨954, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1183, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1376, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1377, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1378, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨551, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1379, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1381, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨1382, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨1383, of_decide_eq_true rfl⟩)
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨173, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨234, of_decide_eq_true rfl⟩)
(.accept ⟨235, of_decide_eq_true rfl⟩))
(.reject ⟨834, of_decide_eq_true rfl⟩))
(.reject ⟨867, of_decide_eq_true rfl⟩))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨811, of_decide_eq_true rfl⟩))
(.reject ⟨781, of_decide_eq_true rfl⟩))
(.reject ⟨1384, of_decide_eq_true rfl⟩)))
(.reject ⟨1055, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1375, of_decide_eq_true rfl⟩))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨1222, of_decide_eq_true rfl⟩))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.reject ⟨978, of_decide_eq_true rfl⟩))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.reject ⟨1180, of_decide_eq_true rfl⟩))
(.reject ⟨1057, of_decide_eq_true rfl⟩)))))))
(.reject ⟨282, of_decide_eq_true rfl⟩))
(.reject ⟨660, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.reject ⟨1182, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨1436, of_decide_eq_true rfl⟩)))
(.reject ⟨1263, of_decide_eq_true rfl⟩))))))))
(.reject ⟨839, of_decide_eq_true rfl⟩))
(.reject ⟨633, of_decide_eq_true rfl⟩))
(.reject ⟨627, of_decide_eq_true rfl⟩))
(.reject ⟨378, of_decide_eq_true rfl⟩))))
(.reject ⟨932, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1313, of_decide_eq_true rfl⟩))
(.reject ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨1033, of_decide_eq_true rfl⟩))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨618, of_decide_eq_true rfl⟩))
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1171, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1172, of_decide_eq_true rfl⟩)
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1173, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨767, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨768, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1174, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1175, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨229, of_decide_eq_true rfl⟩)
(.accept ⟨230, of_decide_eq_true rfl⟩))
(.reject ⟨1231, of_decide_eq_true rfl⟩))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨816, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨817, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨820, of_decide_eq_true rfl⟩)
(.split ⟨224, of_decide_eq_true rfl⟩
(.reject ⟨87, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.reject ⟨1360, of_decide_eq_true rfl⟩)
(.split ⟨218, of_decide_eq_true rfl⟩
(.reject ⟨230, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨230, of_decide_eq_true rfl⟩
(.reject ⟨1074, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨1092, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨223, of_decide_eq_true rfl⟩)
(.split ⟨281, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨289, of_decide_eq_true rfl⟩
(.reject ⟨626, of_decide_eq_true rfl⟩)
(.split ⟨172, of_decide_eq_true rfl⟩
(.reject ⟨1094, of_decide_eq_true rfl⟩)
(.split ⟨257, of_decide_eq_true rfl⟩
(.split ⟨255, of_decide_eq_true rfl⟩
(.reject ⟨1434, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨953, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨1439, of_decide_eq_true rfl⟩)
(.split ⟨303, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨236, of_decide_eq_true rfl⟩)
(.accept ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.reject ⟨1466, of_decide_eq_true rfl⟩))))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨1436, of_decide_eq_true rfl⟩)))
(.reject ⟨1263, of_decide_eq_true rfl⟩))))
(.reject ⟨544, of_decide_eq_true rfl⟩))))))
(.reject ⟨839, of_decide_eq_true rfl⟩))
(.reject ⟨633, of_decide_eq_true rfl⟩))
(.reject ⟨627, of_decide_eq_true rfl⟩))
(.reject ⟨378, of_decide_eq_true rfl⟩))))
(.reject ⟨932, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨541, of_decide_eq_true rfl⟩))
(.reject ⟨1176, of_decide_eq_true rfl⟩))))))))
(.reject ⟨978, of_decide_eq_true rfl⟩))
(.reject ⟨798, of_decide_eq_true rfl⟩)))
(.reject ⟨276, of_decide_eq_true rfl⟩))))
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨173, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨954, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1183, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1376, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1377, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1378, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨551, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1379, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1381, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨1382, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨1383, of_decide_eq_true rfl⟩)
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨239, of_decide_eq_true rfl⟩)
(.accept ⟨240, of_decide_eq_true rfl⟩))
(.reject ⟨1313, of_decide_eq_true rfl⟩))
(.reject ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨1033, of_decide_eq_true rfl⟩))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩)))
(.reject ⟨1055, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨1375, of_decide_eq_true rfl⟩))
(.reject ⟨1231, of_decide_eq_true rfl⟩))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨1222, of_decide_eq_true rfl⟩))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.reject ⟨618, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩))
(.reject ⟨1057, of_decide_eq_true rfl⟩))
(.reject ⟨978, of_decide_eq_true rfl⟩)))))))
(.reject ⟨834, of_decide_eq_true rfl⟩))
(.reject ⟨867, of_decide_eq_true rfl⟩))
(.reject ⟨865, of_decide_eq_true rfl⟩))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.reject ⟨817, of_decide_eq_true rfl⟩))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.reject ⟨781, of_decide_eq_true rfl⟩))
(.reject ⟨769, of_decide_eq_true rfl⟩))
(.reject ⟨129, of_decide_eq_true rfl⟩))
(.reject ⟨767, of_decide_eq_true rfl⟩))
(.reject ⟨762, of_decide_eq_true rfl⟩))
(.reject ⟨282, of_decide_eq_true rfl⟩))
(.reject ⟨660, of_decide_eq_true rfl⟩))
(.reject ⟨659, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨265, of_decide_eq_true rfl⟩))
(.reject ⟨61, of_decide_eq_true rfl⟩)))
(.reject ⟨55, of_decide_eq_true rfl⟩))
(.reject ⟨54, of_decide_eq_true rfl⟩))
(.reject ⟨52, of_decide_eq_true rfl⟩))
(.reject ⟨47, of_decide_eq_true rfl⟩)))
(.reject ⟨1412, of_decide_eq_true rfl⟩))
(.reject ⟨1280, of_decide_eq_true rfl⟩))
(.reject ⟨1154, of_decide_eq_true rfl⟩))
(.reject ⟨1274, of_decide_eq_true rfl⟩))
(.reject ⟨1272, of_decide_eq_true rfl⟩))
(.reject ⟨1253, of_decide_eq_true rfl⟩))
(.reject ⟨1214, of_decide_eq_true rfl⟩))
(.reject ⟨874, of_decide_eq_true rfl⟩))
(.reject ⟨872, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨1252, of_decide_eq_true rfl⟩))
(.reject ⟨1216, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))
(.reject ⟨1211, of_decide_eq_true rfl⟩))
(.reject ⟨1207, of_decide_eq_true rfl⟩))
(.reject ⟨756, of_decide_eq_true rfl⟩))
(.reject ⟨755, of_decide_eq_true rfl⟩))
(.reject ⟨661, of_decide_eq_true rfl⟩))
(.reject ⟨1190, of_decide_eq_true rfl⟩))
(.reject ⟨1101, of_decide_eq_true rfl⟩))
(.reject ⟨684, of_decide_eq_true rfl⟩))
(.reject ⟨1062, of_decide_eq_true rfl⟩))
(.reject ⟨1022, of_decide_eq_true rfl⟩))
(.reject ⟨496, of_decide_eq_true rfl⟩))
(.reject ⟨33, of_decide_eq_true rfl⟩))
(.reject ⟨681, of_decide_eq_true rfl⟩))
(.reject ⟨995, of_decide_eq_true rfl⟩))
(.reject ⟨993, of_decide_eq_true rfl⟩))
(.reject ⟨982, of_decide_eq_true rfl⟩))
(.reject ⟨878, of_decide_eq_true rfl⟩))
(.reject ⟨877, of_decide_eq_true rfl⟩))
(.reject ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨297, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨675, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))
(.reject ⟨334, of_decide_eq_true rfl⟩))
(.reject ⟨784, of_decide_eq_true rfl⟩))
(.reject ⟨132, of_decide_eq_true rfl⟩)))
(.reject ⟨619, of_decide_eq_true rfl⟩))
(.reject ⟨498, of_decide_eq_true rfl⟩))
(.reject ⟨432, of_decide_eq_true rfl⟩)))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨376, of_decide_eq_true rfl⟩)))))
(.reject ⟨372, of_decide_eq_true rfl⟩)))
(.reject ⟨1408, of_decide_eq_true rfl⟩))
(.reject ⟨1364, of_decide_eq_true rfl⟩))
(.reject ⟨1361, of_decide_eq_true rfl⟩))
(.reject ⟨1316, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.reject ⟨1314, of_decide_eq_true rfl⟩))
(.reject ⟨1209, of_decide_eq_true rfl⟩))
(.reject ⟨1147, of_decide_eq_true rfl⟩))
(.reject ⟨1132, of_decide_eq_true rfl⟩))
(.reject ⟨1037, of_decide_eq_true rfl⟩))
(.reject ⟨1029, of_decide_eq_true rfl⟩))
(.reject ⟨1006, of_decide_eq_true rfl⟩))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨522, of_decide_eq_true rfl⟩))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨210, of_decide_eq_true rfl⟩))
(.reject ⟨882, of_decide_eq_true rfl⟩))
(.reject ⟨862, of_decide_eq_true rfl⟩))
(.reject ⟨858, of_decide_eq_true rfl⟩))
(.reject ⟨856, of_decide_eq_true rfl⟩))
(.reject ⟨848, of_decide_eq_true rfl⟩))
(.reject ⟨854, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩))
(.reject ⟨842, of_decide_eq_true rfl⟩))
(.reject ⟨851, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨446, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked368 : Certificate.checkMask projection candidates clauses 101856026067790920594329278701630586236608150087905480141961163418754810363837590054418251776 7770734856035700759611336854969554564097957573380860428478387994039650213692398698496 cert368 = true := by
  decide +kernel
/-- The coverage subtree at node 369; `checked369` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert369 : Certificate 306 249 1817 := (.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨594, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨595, of_decide_eq_true rfl⟩)
(.split ⟨290, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨293, of_decide_eq_true rfl⟩
(.reject ⟨597, of_decide_eq_true rfl⟩)
(.split ⟨300, of_decide_eq_true rfl⟩
(.reject ⟨598, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨606, of_decide_eq_true rfl⟩)
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨617, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.reject ⟨618, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1051, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1172, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1173, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨767, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨768, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨162, of_decide_eq_true rfl⟩
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨223, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.accept ⟨214, of_decide_eq_true rfl⟩)
(.accept ⟨231, of_decide_eq_true rfl⟩))
(.reject ⟨1316, of_decide_eq_true rfl⟩))
(.reject ⟨541, of_decide_eq_true rfl⟩))
(.reject ⟨1176, of_decide_eq_true rfl⟩))
(.reject ⟨1006, of_decide_eq_true rfl⟩))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨52, of_decide_eq_true rfl⟩)))
(.reject ⟨591, of_decide_eq_true rfl⟩))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨428, of_decide_eq_true rfl⟩))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.reject ⟨22, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨816, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨817, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨820, of_decide_eq_true rfl⟩)
(.split ⟨224, of_decide_eq_true rfl⟩
(.reject ⟨87, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.reject ⟨1360, of_decide_eq_true rfl⟩)
(.split ⟨218, of_decide_eq_true rfl⟩
(.reject ⟨230, of_decide_eq_true rfl⟩)
(.split ⟨230, of_decide_eq_true rfl⟩
(.reject ⟨1074, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨1092, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨223, of_decide_eq_true rfl⟩)
(.split ⟨281, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨289, of_decide_eq_true rfl⟩
(.reject ⟨626, of_decide_eq_true rfl⟩)
(.split ⟨172, of_decide_eq_true rfl⟩
(.reject ⟨1094, of_decide_eq_true rfl⟩)
(.split ⟨257, of_decide_eq_true rfl⟩
(.split ⟨255, of_decide_eq_true rfl⟩
(.reject ⟨1434, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨953, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨1439, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨189, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨602, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨162, of_decide_eq_true rfl⟩
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.accept ⟨221, of_decide_eq_true rfl⟩)
(.reject ⟨1176, of_decide_eq_true rfl⟩))
(.reject ⟨1006, of_decide_eq_true rfl⟩))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.reject ⟨464, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩))
(.reject ⟨544, of_decide_eq_true rfl⟩)))
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.accept ⟨224, of_decide_eq_true rfl⟩))
(.reject ⟨52, of_decide_eq_true rfl⟩))
(.reject ⟨48, of_decide_eq_true rfl⟩)))
(.reject ⟨1338, of_decide_eq_true rfl⟩))
(.reject ⟨1179, of_decide_eq_true rfl⟩))
(.reject ⟨966, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨262, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨386, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨783, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨162, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨181, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨204, of_decide_eq_true rfl⟩
(.split ⟨207, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨217, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨240, of_decide_eq_true rfl⟩
(.split ⟨225, of_decide_eq_true rfl⟩
(.split ⟨221, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1171, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.accept ⟨238, of_decide_eq_true rfl⟩)
(.reject ⟨1176, of_decide_eq_true rfl⟩)))
(.reject ⟨1101, of_decide_eq_true rfl⟩))
(.reject ⟨1090, of_decide_eq_true rfl⟩))
(.reject ⟨1086, of_decide_eq_true rfl⟩))
(.reject ⟨684, of_decide_eq_true rfl⟩))
(.reject ⟨1062, of_decide_eq_true rfl⟩))
(.reject ⟨1056, of_decide_eq_true rfl⟩))
(.reject ⟨1038, of_decide_eq_true rfl⟩))
(.reject ⟨1029, of_decide_eq_true rfl⟩))
(.reject ⟨1006, of_decide_eq_true rfl⟩))
(.reject ⟨605, of_decide_eq_true rfl⟩))
(.reject ⟨522, of_decide_eq_true rfl⟩))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨210, of_decide_eq_true rfl⟩))
(.reject ⟨884, of_decide_eq_true rfl⟩))
(.reject ⟨496, of_decide_eq_true rfl⟩))
(.reject ⟨33, of_decide_eq_true rfl⟩))
(.reject ⟨681, of_decide_eq_true rfl⟩))
(.reject ⟨431, of_decide_eq_true rfl⟩))
(.reject ⟨995, of_decide_eq_true rfl⟩))
(.reject ⟨993, of_decide_eq_true rfl⟩))
(.reject ⟨878, of_decide_eq_true rfl⟩))
(.reject ⟨877, of_decide_eq_true rfl⟩))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨297, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨675, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))
(.reject ⟨334, of_decide_eq_true rfl⟩))
(.reject ⟨784, of_decide_eq_true rfl⟩))
(.reject ⟨132, of_decide_eq_true rfl⟩)))
(.reject ⟨619, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩))
(.reject ⟨544, of_decide_eq_true rfl⟩)))
(.reject ⟨498, of_decide_eq_true rfl⟩))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.reject ⟨61, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.reject ⟨466, of_decide_eq_true rfl⟩)))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨376, of_decide_eq_true rfl⟩)))))
(.reject ⟨372, of_decide_eq_true rfl⟩)))))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨1436, of_decide_eq_true rfl⟩)))
(.reject ⟨1263, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨932, of_decide_eq_true rfl⟩))))))))))))))
(.reject ⟨273, of_decide_eq_true rfl⟩))))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked369 : Certificate.checkMask projection candidates clauses 101856026067790920594329278701630586236608150087905480141961244548393224970519285843423395840 7770734856035700759611336854969554564097957573380860347348749579432968517903393554432 cert369 = true := by
  decide +kernel
/-- The coverage subtree at node 367; `checked367` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert367 : Certificate 306 249 1817 := .split ⟨106, of_decide_eq_true rfl⟩ cert368 cert369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked367 : Certificate.checkMask projection candidates clauses 101856026067790920594329278701630586236608150087905480141961163418754810363837590054418251776 7770734856035700759611336854969554564097957573380860347348749579432968517903393554432 cert367 = true := by
  exact Certificate.checkMask_split projection candidates clauses 101856026067790920594329278701630586236608150087905480141961163418754810363837590054418251776 7770734856035700759611336854969554564097957573380860347348749579432968517903393554432 101856026067790920594329278701630586236608150087905480141961244548393224970519285843423395840 7770734856035700759611336854969554564097957573380860428478387994039650213692398698496 ⟨106, of_decide_eq_true rfl⟩ cert368 cert369 (by decide +kernel) checked368 checked369
/-- The coverage subtree at node 365; `checked365` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert365 : Certificate 306 249 1817 := .split ⟨305, of_decide_eq_true rfl⟩ cert366 cert367
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked365 : Certificate.checkMask projection candidates clauses 36670874825087365833739016672530485082961161490595520121604669039414608771410815456549535744 7770734856035700759611336854969554564097957573380860347348749579432968517903393554432 cert365 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36670874825087365833739016672530485082961161490595520121604669039414608771410815456549535744 7770734856035700759611336854969554564097957573380860347348749579432968517903393554432 101856026067790920594329278701630586236608150087905480141961163418754810363837590054418251776 65185159013438410796291021640436956123201552695267533401216841728089781025395292501262270464 ⟨305, of_decide_eq_true rfl⟩ cert366 cert367 (by decide +kernel) checked366 checked367
/-- The coverage subtree at node 363; `checked363` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert363 : Certificate 306 249 1817 := .split ⟨117, of_decide_eq_true rfl⟩ cert364 cert365
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked363 : Certificate.checkMask projection candidates clauses 36670874825087365833739016672530485082961161490595520121438515539941494287297839574014492672 7770734856035700759611336854969554564097957573380860347348749579432968517903393554432 cert363 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36670874825087365833739016672530485082961161490595520121438515539941494287297839574014492672 7770734856035700759611336854969554564097957573380860347348749579432968517903393554432 36670874825087365833739016672530485082961161490595520121604669039414608771410815456549535744 7770734856035700759611336854969554564097957573381026500848222693917081493785928597504 ⟨117, of_decide_eq_true rfl⟩ cert364 cert365 (by decide +kernel) checked364 checked365
/-- The coverage subtree at node 361; `checked361` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert361 : Certificate 306 249 1817 := .split ⟨304, of_decide_eq_true rfl⟩ cert362 cert363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked361 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434506137667191940540111260268350271393491084452275080134656 7770734856035700759611336854969554564097957573380860347348749579432968517903393554432 cert361 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434506137667191940540111260268350271393491084452275080134656 7770734856035700759611336854969554564097957573380860347348749579432968517903393554432 36670874825087365833739016672530485082961161490595520121438515539941494287297839574014492672 32592583392086633415995890625886905546378058396612553391038594538419680229181905202327912448 ⟨304, of_decide_eq_true rfl⟩ cert362 cert363 (by decide +kernel) checked362 checked363
/-- The coverage subtree at node 370; `checked370` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert370 : Certificate 306 249 1817 := (.reject ⟨1407, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked370 : Certificate.checkMask projection candidates clauses 4078306974411157356360169335828061800213293761567896319818353357521032446701593095914127360 59287132784475933489227675478937528330217172302262341499940477351377082559561728 cert370 = true := by
  decide +kernel
/-- The coverage subtree at node 360; `checked360` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert360 : Certificate 306 249 1817 := .split ⟨282, of_decide_eq_true rfl⟩ cert361 cert370
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked360 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434506137667191940540111260268350271393491084452275080134656 59287132784475933489227675478937528330217172302262341499940477351377082559561728 cert360 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434506137667191940540111260268350271393491084452275080134656 59287132784475933489227675478937528330217172302262341499940477351377082559561728 4078306974411157356360169335828061800213293761567896319818353357521032446701593095914127360 7770734856035700759611336854969554564097957573380860347348749579432968517903393554432 ⟨282, of_decide_eq_true rfl⟩ cert361 cert370 (by decide +kernel) checked361 checked370
/-- The coverage subtree at node 371; `checked371` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert371 : Certificate 306 249 1817 := (.reject ⟨1246, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked371 : Certificate.checkMask projection candidates clauses 4078299203735589358069582824513211252785987572314820214932023550588300049346827336901459968 59286228158778766956450928830617147955937068630507141183033919089002020738236416 cert371 = true := by
  decide +kernel
/-- The coverage subtree at node 359; `checked359` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert359 : Certificate 306 249 1817 := .split ⟨249, of_decide_eq_true rfl⟩ cert360 cert371
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked359 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434506137667191940540111260268350271393491084452275080134656 59286228158778766956450928830617147955937068630507141183033919089002020738236416 cert359 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434506137667191940540111260268350271393491084452275080134656 59286228158778766956450928830617147955937068630507141183033919089002020738236416 4078299203735589358069582824513211252785987572314820214932023550588300049346827336901459968 59287132784475933489227675478937528330217172302262341499940477351377082559561728 ⟨249, of_decide_eq_true rfl⟩ cert360 cert371 (by decide +kernel) checked360 checked371
/-- The coverage subtree at node 372; `checked372` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert372 : Certificate 306 249 1817 := (.reject ⟨1242, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked372 : Certificate.checkMask projection candidates clauses 4078299203735588905756734241246822879461827382127680163096145950429846770215639805990797312 59285775845930183690062555506456957768797016794629541024580639957814489827573760 cert372 = true := by
  decide +kernel
/-- The coverage subtree at node 358; `checked358` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert358 : Certificate 306 249 1817 := .split ⟨248, of_decide_eq_true rfl⟩ cert359 cert372
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked358 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434506137667191940540111260268350271393491084452275080134656 59285775845930183690062555506456957768797016794629541024580639957814489827573760 cert358 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434506137667191940540111260268350271393491084452275080134656 59285775845930183690062555506456957768797016794629541024580639957814489827573760 4078299203735588905756734241246822879461827382127680163096145950429846770215639805990797312 59286228158778766956450928830617147955937068630507141183033919089002020738236416 ⟨248, of_decide_eq_true rfl⟩ cert359 cert372 (by decide +kernel) checked359 checked372
/-- The coverage subtree at node 373; `checked373` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert373 : Certificate 306 249 1817 := (.reject ⟨1240, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked373 : Certificate.checkMask projection candidates clauses 4078299203735588679600309949613628692799747287034110137178207150350620130650046040535465984 59285549689505892056868368844376862675226990876690740945354000392220724372242432 cert373 = true := by
  decide +kernel
/-- The coverage subtree at node 357; `checked357` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert357 : Certificate 306 249 1817 := .split ⟨247, of_decide_eq_true rfl⟩ cert358 cert373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked357 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434506137667191940540111260268350271393491084452275080134656 59285549689505892056868368844376862675226990876690740945354000392220724372242432 cert357 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434506137667191940540111260268350271393491084452275080134656 59285549689505892056868368844376862675226990876690740945354000392220724372242432 4078299203735588679600309949613628692799747287034110137178207150350620130650046040535465984 59285775845930183690062555506456957768797016794629541024580639957814489827573760 ⟨247, of_decide_eq_true rfl⟩ cert358 cert373 (by decide +kernel) checked358 checked373
/-- The coverage subtree at node 355; `checked355` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert355 : Certificate 306 249 1817 := .split ⟨185, of_decide_eq_true rfl⟩ cert356 cert357
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked355 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204865024 59285549689505892056868368844376862675226990876690740945354000392220724372242432 cert355 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204865024 59285549689505892056868368844376862675226990876690740945354000392220724372242432 4078299203735588453443885657980434506137667191940540111260268350271393491084452275080134656 59285549689505892056868417884234170383670458343795609755247876191872634247512064 ⟨185, of_decide_eq_true rfl⟩ cert356 cert357 (by decide +kernel) checked356 checked357
/-- The coverage subtree at node 374; `checked374` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert374 : Certificate 306 249 1817 := (.reject ⟨911, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked374 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434481617738538086318377526715915866446553184626320142499840 59285549689505892056868344324448208821005257143138306540407062492394769434607616 cert374 = true := by
  decide +kernel
/-- The coverage subtree at node 354; `checked354` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert354 : Certificate 306 249 1817 := .split ⟨184, of_decide_eq_true rfl⟩ cert355 cert374
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked354 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204865024 59285549689505892056868344324448208821005257143138306540407062492394769434607616 cert354 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204865024 59285549689505892056868344324448208821005257143138306540407062492394769434607616 4078299203735588453443885657980434481617738538086318377526715915866446553184626320142499840 59285549689505892056868368844376862675226990876690740945354000392220724372242432 ⟨184, of_decide_eq_true rfl⟩ cert355 cert374 (by decide +kernel) checked355 checked374
/-- The coverage subtree at node 375; `checked375` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert375 : Certificate 306 249 1817 := (.reject ⟨668, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked375 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096984075530402399963078659407796973076480 59285549689505892056868344324448208821004916860771385601943599117787337666396160 cert375 = true := by
  decide +kernel
/-- The coverage subtree at node 353; `checked353` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert353 : Certificate 306 249 1817 := .split ⟨128, of_decide_eq_true rfl⟩ cert354 cert375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked353 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204865024 59285549689505892056868344324448208821004916860771385601943599117787337666396160 cert353 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204865024 59285549689505892056868344324448208821004916860771385601943599117787337666396160 4078299203735588453443885657980434457097809884232096984075530402399963078659407796973076480 59285549689505892056868344324448208821005257143138306540407062492394769434607616 ⟨128, of_decide_eq_true rfl⟩ cert354 cert375 (by decide +kernel) checked354 checked375
/-- The coverage subtree at node 376; `checked376` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert376 : Certificate 306 249 1817 := (.reject ⟨642, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked376 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096644125470480407728583510752130274951168 59285549689505892056868344324448208821004916528464386655714630891835572596310016 cert376 = true := by
  decide +kernel
/-- The coverage subtree at node 352; `checked352` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert352 : Certificate 306 249 1817 := .split ⟨118, of_decide_eq_true rfl⟩ cert353 cert376
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked352 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204865024 59285549689505892056868344324448208821004916528464386655714630891835572596310016 cert352 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204865024 59285549689505892056868344324448208821004916528464386655714630891835572596310016 4078299203735588453443885657980434457097809884232096644125470480407728583510752130274951168 59285549689505892056868344324448208821004916860771385601943599117787337666396160 ⟨118, of_decide_eq_true rfl⟩ cert353 cert376 (by decide +kernel) checked353 checked376
/-- The coverage subtree at node 377; `checked377` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert377 : Certificate 306 249 1817 := (.reject ⟨725, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked377 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232140199936129361584822927234551631535931392 59285549689505892056868344324448208820961360385498506532391318942084306265243648 cert377 = true := by
  decide +kernel
/-- The coverage subtree at node 351; `checked351` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert351 : Certificate 306 249 1817 := .split ⟨135, of_decide_eq_true rfl⟩ cert352 cert377
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked351 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204865024 59285549689505892056868344324448208820961360385498506532391318942084306265243648 cert351 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204865024 59285549689505892056868344324448208820961360385498506532391318942084306265243648 4078299203735588453443885657980434457097809884232140199936129361584822927234551631535931392 59285549689505892056868344324448208821004916528464386655714630891835572596310016 ⟨135, of_decide_eq_true rfl⟩ cert352 cert377 (by decide +kernel) checked352 checked377
/-- The coverage subtree at node 378; `checked378` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert378 : Certificate 306 249 1817 := (.reject ⟨535, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked378 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163491365019929567842564397858816 59285549689505892056868344324448208820961360385498496628871004659042107072249856 cert378 = true := by
  decide +kernel
/-- The coverage subtree at node 350; `checked350` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert350 : Certificate 306 249 1817 := .split ⟨93, of_decide_eq_true rfl⟩ cert351 cert378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked350 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204865024 59285549689505892056868344324448208820961360385498496628871004659042107072249856 cert350 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204865024 59285549689505892056868344324448208820961360385498496628871004659042107072249856 4078299203735588453443885657980434457097809884232096643793163491365019929567842564397858816 59285549689505892056868344324448208820961360385498506532391318942084306265243648 ⟨93, of_decide_eq_true rfl⟩ cert351 cert378 (by decide +kernel) checked351 checked378
/-- The coverage subtree at node 379; `checked379` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert379 : Certificate 306 249 1817 := (.reject ⟨76, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked379 : Certificate.checkMask projection candidates clauses 4078299203794874003133391550037302801422258093052970875941971450249701898296851887580512256 87128236690527840668721646990584696602624 cert379 = true := by
  decide +kernel
/-- The coverage subtree at node 349; `checked349` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert349 : Certificate 306 249 1817 := .split ⟨265, of_decide_eq_true rfl⟩ cert350 cert379
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked349 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204865024 87128236690527840668721646990584696602624 cert349 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204865024 87128236690527840668721646990584696602624 4078299203794874003133391550037302801422258093052970875941971450249701898296851887580512256 59285549689505892056868344324448208820961360385498496628871004659042107072249856 ⟨265, of_decide_eq_true rfl⟩ cert350 cert379 (by decide +kernel) checked350 checked379
/-- The coverage subtree at node 347; `checked347` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert347 : Certificate 306 249 1817 := .split ⟨19, of_decide_eq_true rfl⟩ cert348 cert349
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked347 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204340736 87128236690527840668721646990584696602624 cert347 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204340736 87128236690527840668721646990584696602624 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204865024 87128236690527840668721646990584697126912 ⟨19, of_decide_eq_true rfl⟩ cert348 cert349 (by decide +kernel) checked348 checked349
/-- The coverage subtree at node 345; `checked345` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert345 : Certificate 306 249 1817 := .split ⟨18, of_decide_eq_true rfl⟩ cert346 cert347
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked345 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 87128236690527840668721646990584696602624 cert345 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 87128236690527840668721646990584696602624 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204340736 87128236690527840668721646990584696864768 ⟨18, of_decide_eq_true rfl⟩ cert346 cert347 (by decide +kernel) checked346 checked347
/-- The coverage subtree at node 380; `checked380` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert380 : Certificate 306 249 1817 := (.reject ⟨657, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked380 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096654426987447740826598515256847446835200 87117602866561561341738416534102453846016 cert380 = true := by
  decide +kernel
/-- The coverage subtree at node 344; `checked344` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert344 : Certificate 306 249 1817 := .split ⟨123, of_decide_eq_true rfl⟩ cert345 cert380
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked344 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 87117602866561561341738416534102453846016 cert344 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 87117602866561561341738416534102453846016 4078299203735588453443885657980434457097809884232096654426987447740826598515256847446835200 87128236690527840668721646990584696602624 ⟨123, of_decide_eq_true rfl⟩ cert345 cert380 (by decide +kernel) checked345 checked380
/-- The coverage subtree at node 381; `checked381` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert381 : Certificate 306 249 1817 := (.reject ⟨729, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked381 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232183756079095241708146239184302897866211328 5316934801314695114517031569791713280 cert381 = true := by
  decide +kernel
/-- The coverage subtree at node 343; `checked343` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert343 : Certificate 306 249 1817 := .split ⟨136, of_decide_eq_true rfl⟩ cert344 cert381
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked343 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 5316934801314695114517031569791713280 cert343 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 5316934801314695114517031569791713280 4078299203735588453443885657980434457097809884232183756079095241708146239184302897866211328 87117602866561561341738416534102453846016 ⟨136, of_decide_eq_true rfl⟩ cert344 cert381 (by decide +kernel) checked344 checked381
/-- The coverage subtree at node 382; `checked382` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert382 : Certificate 306 249 1817 := (.reject ⟨648, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked382 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096649110075464601163106900028606325456896 22818175031622901803328670334976 cert382 = true := by
  decide +kernel
/-- The coverage subtree at node 342; `checked342` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert342 : Certificate 306 249 1817 := .split ⟨122, of_decide_eq_true rfl⟩ cert343 cert382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked342 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 22818175031622901803328670334976 cert342 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 22818175031622901803328670334976 4078299203735588453443885657980434457097809884232096649110075464601163106900028606325456896 5316934801314695114517031569791713280 ⟨122, of_decide_eq_true rfl⟩ cert343 cert382 (by decide +kernel) checked343 checked382
/-- The coverage subtree at node 383; `checked383` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert383 : Certificate 306 249 1817 := (.reject ⟨584, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked383 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793183763871103266955224312455364608 2535765427971231379381419048960 cert383 = true := by
  decide +kernel
/-- The coverage subtree at node 341; `checked341` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert341 : Certificate 306 249 1817 := .split ⟨104, of_decide_eq_true rfl⟩ cert342 cert383
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked341 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 2535765427971231379381419048960 cert341 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 2535765427971231379381419048960 4078299203735588453443885657980434457097809884232096643793183763871103266955224312455364608 22818175031622901803328670334976 ⟨104, of_decide_eq_true rfl⟩ cert342 cert383 (by decide +kernel) checked342 checked383
/-- The coverage subtree at node 384; `checked384` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert384 : Certificate 306 249 1817 := (.reject ⟨74, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked384 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204144128 2535765427971231379381418983424 cert384 = true := by
  decide +kernel
/-- The coverage subtree at node 340; `checked340` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert340 : Certificate 306 249 1817 := .split ⟨16, of_decide_eq_true rfl⟩ cert341 cert384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked340 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 2535765427971231379381418983424 cert340 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 2535765427971231379381418983424 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204144128 2535765427971231379381419048960 ⟨16, of_decide_eq_true rfl⟩ cert341 cert384 (by decide +kernel) checked341 checked384
/-- The coverage subtree at node 385; `checked385` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert385 : Certificate 306 249 1817 := (.reject ⟨561, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked385 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793166016762700071743603358610489344 464227514772576388012572672 cert385 = true := by
  decide +kernel
/-- The coverage subtree at node 339; `checked339` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert339 : Certificate 306 249 1817 := .split ⟨101, of_decide_eq_true rfl⟩ cert340 cert385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked339 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 464227514772576388012572672 cert339 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 464227514772576388012572672 4078299203735588453443885657980434457097809884232096643793166016762700071743603358610489344 2535765427971231379381418983424 ⟨101, of_decide_eq_true rfl⟩ cert340 cert385 (by decide +kernel) checked340 checked385
/-- The coverage subtree at node 386; `checked386` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert386 : Certificate 306 249 1817 := (.reject ⟨511, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked386 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481770984625106145433928859648 154742504951231319287791616 cert386 = true := by
  decide +kernel
/-- The coverage subtree at node 338; `checked338` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert338 : Certificate 306 249 1817 := .split ⟨88, of_decide_eq_true rfl⟩ cert339 cert386
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked338 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 154742504951231319287791616 cert338 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 154742504951231319287791616 4078299203735588453443885657980434457097809884232096643793163481770984625106145433928859648 464227514772576388012572672 ⟨88, of_decide_eq_true rfl⟩ cert339 cert386 (by decide +kernel) checked339 checked386
/-- The coverage subtree at node 387; `checked387` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert387 : Certificate 306 249 1817 := (.reject ⟨503, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked387 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481616242120195472899566469120 40558784925401088 cert387 = true := by
  decide +kernel
/-- The coverage subtree at node 337; `checked337` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert337 : Certificate 306 249 1817 := .split ⟨87, of_decide_eq_true rfl⟩ cert338 cert387
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked337 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 40558784925401088 cert337 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 40558784925401088 4078299203735588453443885657980434457097809884232096643793163481616242120195472899566469120 154742504951231319287791616 ⟨87, of_decide_eq_true rfl⟩ cert338 cert387 (by decide +kernel) checked338 checked387
/-- The coverage subtree at node 388; `checked388` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert388 : Certificate 306 249 1817 := (.reject ⟨288, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked388 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615320829162223042560 4529987906437120 cert388 = true := by
  decide +kernel
/-- The coverage subtree at node 336; `checked336` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert336 : Certificate 306 249 1817 := .split ⟨55, of_decide_eq_true rfl⟩ cert337 cert388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked336 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 4529987906437120 cert336 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 4529987906437120 4078299203735588453443885657980434457097809884232096643793163481461499615320829162223042560 40558784925401088 ⟨55, of_decide_eq_true rfl⟩ cert337 cert388 (by decide +kernel) checked337 checked388
/-- The coverage subtree at node 389; `checked389` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert389 : Certificate 306 249 1817 := (.reject ⟨277, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked389 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615289303964831449088 26388279066624 cert389 = true := by
  decide +kernel
/-- The coverage subtree at node 335; `checked335` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert335 : Certificate 306 249 1817 := .split ⟨52, of_decide_eq_true rfl⟩ cert336 cert389
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked335 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 26388279066624 cert335 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 26388279066624 4078299203735588453443885657980434457097809884232096643793163481461499615289303964831449088 4529987906437120 ⟨52, of_decide_eq_true rfl⟩ cert336 cert389 (by decide +kernel) checked336 checked389
/-- The coverage subtree at node 390; `checked390` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert390 : Certificate 306 249 1817 := (.reject ⟨203, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked390 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284817957390123008 8796093022208 cert390 = true := by
  decide +kernel
/-- The coverage subtree at node 334; `checked334` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert334 : Certificate 306 249 1817 := .split ⟨44, of_decide_eq_true rfl⟩ cert335 cert390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked334 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 8796093022208 cert334 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 8796093022208 4078299203735588453443885657980434457097809884232096643793163481461499615284817957390123008 26388279066624 ⟨44, of_decide_eq_true rfl⟩ cert335 cert390 (by decide +kernel) checked335 checked390
/-- The coverage subtree at node 391; `checked391` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert391 : Certificate 306 249 1817 := (.split ⟨217, of_decide_eq_true rfl⟩
(.reject ⟨147, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨149, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨150, of_decide_eq_true rfl⟩)
(.split ⟨172, of_decide_eq_true rfl⟩
(.reject ⟨151, of_decide_eq_true rfl⟩)
(.split ⟨189, of_decide_eq_true rfl⟩
(.reject ⟨152, of_decide_eq_true rfl⟩)
(.split ⟨199, of_decide_eq_true rfl⟩
(.reject ⟨153, of_decide_eq_true rfl⟩)
(.split ⟨237, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨155, of_decide_eq_true rfl⟩)
(.split ⟨42, of_decide_eq_true rfl⟩
(.reject ⟨188, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨187, of_decide_eq_true rfl⟩
(.reject ⟨190, of_decide_eq_true rfl⟩)
(.split ⟨186, of_decide_eq_true rfl⟩
(.reject ⟨227, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨386, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨140, of_decide_eq_true rfl⟩
(.reject ⟨754, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨758, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨769, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨768, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨783, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨208, of_decide_eq_true rfl⟩
(.reject ⟨943, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨947, of_decide_eq_true rfl⟩)
(.split ⟨256, of_decide_eq_true rfl⟩
(.reject ⟨624, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨625, of_decide_eq_true rfl⟩)
(.split ⟨236, of_decide_eq_true rfl⟩
(.reject ⟨948, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨950, of_decide_eq_true rfl⟩)
(.split ⟨219, of_decide_eq_true rfl⟩
(.reject ⟨220, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨223, of_decide_eq_true rfl⟩)
(.split ⟨218, of_decide_eq_true rfl⟩
(.reject ⟨230, of_decide_eq_true rfl⟩)
(.split ⟨281, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨379, of_decide_eq_true rfl⟩)
(.split ⟨289, of_decide_eq_true rfl⟩
(.reject ⟨626, of_decide_eq_true rfl⟩)
(.split ⟨180, of_decide_eq_true rfl⟩
(.reject ⟨998, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.reject ⟨880, of_decide_eq_true rfl⟩)
(.split ⟨262, of_decide_eq_true rfl⟩
(.reject ⟨881, of_decide_eq_true rfl⟩)
(.split ⟨198, of_decide_eq_true rfl⟩
(.reject ⟨999, of_decide_eq_true rfl⟩)
(.split ⟨260, of_decide_eq_true rfl⟩
(.reject ⟨1005, of_decide_eq_true rfl⟩)
(.split ⟨81, of_decide_eq_true rfl⟩
(.reject ⟨1060, of_decide_eq_true rfl⟩)
(.split ⟨230, of_decide_eq_true rfl⟩
(.reject ⟨1074, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.reject ⟨1093, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨816, of_decide_eq_true rfl⟩)
(.split ⟨152, of_decide_eq_true rfl⟩
(.reject ⟨1190, of_decide_eq_true rfl⟩)
(.split ⟨295, of_decide_eq_true rfl⟩
(.reject ⟨789, of_decide_eq_true rfl⟩)
(.split ⟨243, of_decide_eq_true rfl⟩
(.reject ⟨1191, of_decide_eq_true rfl⟩)
(.split ⟨239, of_decide_eq_true rfl⟩
(.reject ⟨1205, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.reject ⟨1214, of_decide_eq_true rfl⟩)
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨872, of_decide_eq_true rfl⟩)
(.split ⟨252, of_decide_eq_true rfl⟩
(.reject ⟨0, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨1252, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨1262, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.reject ⟨135, of_decide_eq_true rfl⟩)
(.split ⟨255, of_decide_eq_true rfl⟩
(.reject ⟨1434, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨1439, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨748, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨75, of_decide_eq_true rfl⟩)
(.split ⟨265, of_decide_eq_true rfl⟩
(.split ⟨224, of_decide_eq_true rfl⟩
(.reject ⟨88, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨162, of_decide_eq_true rfl⟩
(.split ⟨165, of_decide_eq_true rfl⟩
(.split ⟨160, of_decide_eq_true rfl⟩
(.split ⟨161, of_decide_eq_true rfl⟩
(.split ⟨166, of_decide_eq_true rfl⟩
(.split ⟨163, of_decide_eq_true rfl⟩
(.split ⟨167, of_decide_eq_true rfl⟩
(.split ⟨168, of_decide_eq_true rfl⟩
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨181, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨183, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨953, of_decide_eq_true rfl⟩)
(.split ⟨185, of_decide_eq_true rfl⟩
(.reject ⟨958, of_decide_eq_true rfl⟩)
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨204, of_decide_eq_true rfl⟩
(.split ⟨207, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨240, of_decide_eq_true rfl⟩
(.split ⟨225, of_decide_eq_true rfl⟩
(.split ⟨229, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨244, of_decide_eq_true rfl⟩
(.split ⟨257, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨223, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨282, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨283, of_decide_eq_true rfl⟩
(.split ⟨304, of_decide_eq_true rfl⟩
(.reject ⟨1722, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨173, of_decide_eq_true rfl⟩)
(.split ⟨305, of_decide_eq_true rfl⟩
(.reject ⟨1770, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.accept ⟨241, of_decide_eq_true rfl⟩)
(.accept ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨249, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨303, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.accept ⟨242, of_decide_eq_true rfl⟩)
(.accept ⟨244, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.reject ⟨1466, of_decide_eq_true rfl⟩))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1247, of_decide_eq_true rfl⟩))
(.reject ⟨1050, of_decide_eq_true rfl⟩))
(.reject ⟨978, of_decide_eq_true rfl⟩))
(.reject ⟨205, of_decide_eq_true rfl⟩))
(.reject ⟨798, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩))
(.reject ⟨543, of_decide_eq_true rfl⟩))
(.reject ⟨500, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩)))
(.reject ⟨1313, of_decide_eq_true rfl⟩))
(.reject ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨1033, of_decide_eq_true rfl⟩))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨496, of_decide_eq_true rfl⟩))
(.reject ⟨290, of_decide_eq_true rfl⟩))
(.reject ⟨33, of_decide_eq_true rfl⟩))
(.reject ⟨182, of_decide_eq_true rfl⟩))
(.reject ⟨618, of_decide_eq_true rfl⟩))
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1171, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1172, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1174, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1175, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨249, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨303, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨245, of_decide_eq_true rfl⟩)
(.accept ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.reject ⟨1466, of_decide_eq_true rfl⟩))
(.reject ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨1247, of_decide_eq_true rfl⟩))
(.reject ⟨1176, of_decide_eq_true rfl⟩))))
(.reject ⟨978, of_decide_eq_true rfl⟩))
(.reject ⟨205, of_decide_eq_true rfl⟩))
(.reject ⟨798, of_decide_eq_true rfl⟩))
(.reject ⟨500, of_decide_eq_true rfl⟩)))
(.reject ⟨539, of_decide_eq_true rfl⟩))
(.reject ⟨543, of_decide_eq_true rfl⟩))
(.reject ⟨276, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1408, of_decide_eq_true rfl⟩))
(.reject ⟨650, of_decide_eq_true rfl⟩))
(.reject ⟨1404, of_decide_eq_true rfl⟩))
(.reject ⟨1364, of_decide_eq_true rfl⟩))
(.reject ⟨1361, of_decide_eq_true rfl⟩))
(.reject ⟨1316, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.reject ⟨1314, of_decide_eq_true rfl⟩))
(.reject ⟨1263, of_decide_eq_true rfl⟩))
(.reject ⟨1216, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))
(.reject ⟨1211, of_decide_eq_true rfl⟩))
(.reject ⟨1193, of_decide_eq_true rfl⟩))
(.reject ⟨1154, of_decide_eq_true rfl⟩))
(.reject ⟨1147, of_decide_eq_true rfl⟩))
(.reject ⟨1090, of_decide_eq_true rfl⟩))
(.reject ⟨1079, of_decide_eq_true rfl⟩))
(.reject ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨297, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨1070, of_decide_eq_true rfl⟩))
(.reject ⟨1037, of_decide_eq_true rfl⟩))
(.reject ⟨1029, of_decide_eq_true rfl⟩))
(.reject ⟨1022, of_decide_eq_true rfl⟩))
(.reject ⟨1006, of_decide_eq_true rfl⟩))
(.reject ⟨982, of_decide_eq_true rfl⟩))))
(.reject ⟨916, of_decide_eq_true rfl⟩))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨522, of_decide_eq_true rfl⟩))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨210, of_decide_eq_true rfl⟩))
(.reject ⟨127, of_decide_eq_true rfl⟩))
(.reject ⟨882, of_decide_eq_true rfl⟩))
(.reject ⟨862, of_decide_eq_true rfl⟩))
(.reject ⟨858, of_decide_eq_true rfl⟩))
(.reject ⟨856, of_decide_eq_true rfl⟩))
(.reject ⟨848, of_decide_eq_true rfl⟩))
(.reject ⟨854, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩))
(.reject ⟨842, of_decide_eq_true rfl⟩))
(.reject ⟨851, of_decide_eq_true rfl⟩))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨837, of_decide_eq_true rfl⟩))
(.reject ⟨535, of_decide_eq_true rfl⟩))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩)))
(.reject ⟨76, of_decide_eq_true rfl⟩))))
(.reject ⟨668, of_decide_eq_true rfl⟩))
(.reject ⟨642, of_decide_eq_true rfl⟩))
(.reject ⟨721, of_decide_eq_true rfl⟩))
(.reject ⟨657, of_decide_eq_true rfl⟩))
(.reject ⟨730, of_decide_eq_true rfl⟩))
(.reject ⟨633, of_decide_eq_true rfl⟩))
(.reject ⟨627, of_decide_eq_true rfl⟩))
(.reject ⟨584, of_decide_eq_true rfl⟩))
(.reject ⟨557, of_decide_eq_true rfl⟩))
(.reject ⟨455, of_decide_eq_true rfl⟩))
(.reject ⟨446, of_decide_eq_true rfl⟩))
(.reject ⟨432, of_decide_eq_true rfl⟩))
(.reject ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨378, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩))
(.reject ⟨128, of_decide_eq_true rfl⟩))
(.reject ⟨70, of_decide_eq_true rfl⟩))
(.reject ⟨62, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨68, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨77, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨115, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨114, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨116, of_decide_eq_true rfl⟩)
(.split ⟨299, of_decide_eq_true rfl⟩
(.reject ⟨176, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨44, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨594, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨595, of_decide_eq_true rfl⟩)
(.split ⟨290, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨293, of_decide_eq_true rfl⟩
(.reject ⟨597, of_decide_eq_true rfl⟩)
(.split ⟨300, of_decide_eq_true rfl⟩
(.reject ⟨598, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨606, of_decide_eq_true rfl⟩)
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨617, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.reject ⟨618, of_decide_eq_true rfl⟩)
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1049, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1051, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1172, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨748, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨75, of_decide_eq_true rfl⟩)
(.split ⟨265, of_decide_eq_true rfl⟩
(.split ⟨224, of_decide_eq_true rfl⟩
(.reject ⟨88, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨162, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨953, of_decide_eq_true rfl⟩)
(.split ⟨185, of_decide_eq_true rfl⟩
(.reject ⟨958, of_decide_eq_true rfl⟩)
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.accept ⟨247, of_decide_eq_true rfl⟩)
(.reject ⟨1176, of_decide_eq_true rfl⟩))
(.reject ⟨1006, of_decide_eq_true rfl⟩))))
(.reject ⟨916, of_decide_eq_true rfl⟩))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨535, of_decide_eq_true rfl⟩))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩)))
(.reject ⟨76, of_decide_eq_true rfl⟩))))
(.reject ⟨730, of_decide_eq_true rfl⟩))
(.reject ⟨668, of_decide_eq_true rfl⟩))
(.reject ⟨653, of_decide_eq_true rfl⟩))
(.reject ⟨642, of_decide_eq_true rfl⟩))
(.reject ⟨712, of_decide_eq_true rfl⟩)))
(.reject ⟨584, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩))
(.reject ⟨543, of_decide_eq_true rfl⟩))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨74, of_decide_eq_true rfl⟩))
(.reject ⟨558, of_decide_eq_true rfl⟩))
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨49, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨56, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.accept ⟨248, of_decide_eq_true rfl⟩)))
(.reject ⟨52, of_decide_eq_true rfl⟩))))))))))))))))))))
(.reject ⟨266, of_decide_eq_true rfl⟩))))))))))))))))))))))))))))))))))))))))))
(.reject ⟨132, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨498, of_decide_eq_true rfl⟩))))))))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked391 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284809161297100800 0 cert391 = true := by
  decide +kernel
/-- The coverage subtree at node 333; `checked333` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert333 : Certificate 306 249 1817 := .split ⟨43, of_decide_eq_true rfl⟩ cert334 cert391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked333 : Certificate.checkMask projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 0 cert333 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 0 4078299203735588453443885657980434457097809884232096643793163481461499615284809161297100800 8796093022208 ⟨43, of_decide_eq_true rfl⟩ cert334 cert391 (by decide +kernel) checked334 checked391
/-- The coverage subtree at node 331; `checked331` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert331 : Certificate 306 249 1817 := .split ⟨226, of_decide_eq_true rfl⟩ cert332 cert333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked331 : Certificate.checkMask projection candidates clauses 4078299203735588453443777818193765854538631216171748565270468932883809452994875950763081728 0 cert331 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443777818193765854538631216171748565270468932883809452994875950763081728 0 4078299203735588453443885657980434457097809884232096643793163481461499615284800365204078592 107839786668602559178668060348078522694548577690162289924414440996864 ⟨226, of_decide_eq_true rfl⟩ cert332 cert333 (by decide +kernel) checked332 checked333
/-- The coverage subtree at node 329; `checked329` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert329 : Certificate 306 249 1817 := .split ⟨213, of_decide_eq_true rfl⟩ cert330 cert331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked329 : Certificate.checkMask projection candidates clauses 4078299203735588453443777805029729395968982878931995104811664893021922527926237043974209536 0 cert329 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588453443777805029729395968982878931995104811664893021922527926237043974209536 0 4078299203735588453443777818193765854538631216171748565270468932883809452994875950763081728 13164036458569648337239753460458804039861886925068638906788872192 ⟨213, of_decide_eq_true rfl⟩ cert330 cert331 (by decide +kernel) checked330 checked331
/-- The coverage subtree at node 327; `checked327` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert327 : Certificate 306 249 1817 := .split ⟨246, of_decide_eq_true rfl⟩ cert328 cert329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked327 : Certificate.checkMask projection candidates clauses 4078299203735588340365565659213132302637942831385210091852695492982309208143440161246543872 0 cert327 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588340365565659213132302637942831385210091852695492982309208143440161246543872 0 4078299203735588453443777805029729395968982878931995104811664893021922527926237043974209536 113078212145816597093331040047546785012958969400039613319782796882727665664 ⟨246, of_decide_eq_true rfl⟩ cert328 cert329 (by decide +kernel) checked328 checked329
/-- The coverage subtree at node 325; `checked325` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert325 : Certificate 306 249 1817 := .split ⟨211, of_decide_eq_true rfl⟩ cert326 cert327
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked325 : Certificate.checkMask projection candidates clauses 4078299203735588340365565655922123187995530747075271726737994483016837476876280434549325824 0 cert325 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588340365565655922123187995530747075271726737994483016837476876280434549325824 0 4078299203735588340365565659213132302637942831385210091852695492982309208143440161246543872 3291009114642412084309938365114701009965471731267159726697218048 ⟨211, of_decide_eq_true rfl⟩ cert326 cert327 (by decide +kernel) checked326 checked327
/-- The coverage subtree at node 323; `checked323` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert323 : Certificate 306 249 1817 := .split ⟨164, of_decide_eq_true rfl⟩ cert324 cert325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked323 : Certificate.checkMask projection candidates clauses 4078299203735588340365565655922123187995507363049074432291303224059514016347965939628638208 0 cert323 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588340365565655922123187995507363049074432291303224059514016347965939628638208 0 4078299203735588340365565655922123187995530747075271726737994483016837476876280434549325824 23384026197294446691258957323460528314494920687616 ⟨164, of_decide_eq_true rfl⟩ cert324 cert325 (by decide +kernel) checked324 checked325
/-- The coverage subtree at node 321; `checked321` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert321 : Certificate 306 249 1817 := .split ⟨148, of_decide_eq_true rfl⟩ cert322 cert323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked321 : Certificate.checkMask projection candidates clauses 4078299203735588340365565655922123187995507362692262509114813253794942523985592155532951552 0 cert321 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4078299203735588340365565655922123187995507362692262509114813253794942523985592155532951552 0 4078299203735588340365565655922123187995507363049074432291303224059514016347965939628638208 356811923176489970264571492362373784095686656 ⟨148, of_decide_eq_true rfl⟩ cert322 cert323 (by decide +kernel) checked322 checked323
/-- The coverage subtree at node 319; `checked319` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert319 : Certificate 306 249 1817 := .split ⟨291, of_decide_eq_true rfl⟩ cert320 cert321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked319 : Certificate.checkMask projection candidates clauses 4074320617844310047228322597936948621274703713485883727375289541979797248009491888528687104 0 cert319 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4074320617844310047228322597936948621274703713485883727375289541979797248009491888528687104 0 4078299203735588340365565655922123187995507362692262509114813253794942523985592155532951552 3978585891278293137243057985174566720803649206378781739523711815145275976100267004264448 ⟨291, of_decide_eq_true rfl⟩ cert320 cert321 (by decide +kernel) checked320 checked321
/-- The coverage subtree at node 317; `checked317` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert317 : Certificate 306 249 1817 := .split ⟨301, of_decide_eq_true rfl⟩ cert318 cert319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked317 : Certificate.checkMask projection candidates clauses 248665175337874691431221118192299171766926154011226103008643271034648482818476161892352 0 cert317 = true := by
  exact Certificate.checkMask_split projection candidates clauses 248665175337874691431221118192299171766926154011226103008643271034648482818476161892352 0 4074320617844310047228322597936948621274703713485883727375289541979797248009491888528687104 4074071952668972172536891376818756322102936787331872501272280898708762599526673412366794752 ⟨301, of_decide_eq_true rfl⟩ cert318 cert319 (by decide +kernel) checked318 checked319
/-- The coverage subtree at node 315; `checked315` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert315 : Certificate 306 249 1817 := .split ⟨38, of_decide_eq_true rfl⟩ cert316 cert317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked315 : Certificate.checkMask projection candidates clauses 248665175337874691431221118192299171766926154011226103008643271034648482818201283985408 0 cert315 = true := by
  exact Certificate.checkMask_split projection candidates clauses 248665175337874691431221118192299171766926154011226103008643271034648482818201283985408 0 248665175337874691431221118192299171766926154011226103008643271034648482818476161892352 274877906944 ⟨38, of_decide_eq_true rfl⟩ cert316 cert317 (by decide +kernel) checked316 checked317
/-- The coverage subtree at node 313; `checked313` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert313 : Certificate 306 249 1817 := .split ⟨287, of_decide_eq_true rfl⟩ cert314 cert315
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked313 : Certificate.checkMask projection candidates clauses 3557132981370353529994118888751716698078612552244288411282588068734311934596218880 0 cert313 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3557132981370353529994118888751716698078612552244288411282588068734311934596218880 0 248665175337874691431221118192299171766926154011226103008643271034648482818201283985408 248661618204893321077691124073410420050228075398673858720231988446579748506266687766528 ⟨287, of_decide_eq_true rfl⟩ cert314 cert315 (by decide +kernel) checked314 checked315
/-- The coverage subtree at node 311; `checked311` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert311 : Certificate 306 249 1817 := .split ⟨147, of_decide_eq_true rfl⟩ cert312 cert313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked311 : Certificate.checkMask projection candidates clauses 3557132981370353529994118888751716697900206590656043426150302322553125042548375552 0 cert311 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3557132981370353529994118888751716697900206590656043426150302322553125042548375552 0 3557132981370353529994118888751716698078612552244288411282588068734311934596218880 178405961588244985132285746181186892047843328 ⟨147, of_decide_eq_true rfl⟩ cert312 cert313 (by decide +kernel) checked312 checked313
/-- The coverage subtree at node 309; `checked309` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert309 : Certificate 306 249 1817 := .split ⟨144, of_decide_eq_true rfl⟩ cert310 cert311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked309 : Certificate.checkMask projection candidates clauses 3557132981370353529994118888751716697877905845457512803008766604280476681042395136 0 cert309 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3557132981370353529994118888751716697877905845457512803008766604280476681042395136 0 3557132981370353529994118888751716697900206590656043426150302322553125042548375552 22300745198530623141535718272648361505980416 ⟨144, of_decide_eq_true rfl⟩ cert310 cert311 (by decide +kernel) checked310 checked311
/-- The coverage subtree at node 307; `checked307` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert307 : Certificate 306 249 1817 := .split ⟨142, of_decide_eq_true rfl⟩ cert308 cert309
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked307 : Certificate.checkMask projection candidates clauses 3557132981370353529994118888751716697872330659157880147223382674712314590665900032 0 cert307 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3557132981370353529994118888751716697872330659157880147223382674712314590665900032 0 3557132981370353529994118888751716697877905845457512803008766604280476681042395136 5575186299632655785383929568162090376495104 ⟨142, of_decide_eq_true rfl⟩ cert308 cert309 (by decide +kernel) checked308 checked309
/-- The coverage subtree at node 305; `checked305` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert305 : Certificate 306 249 1817 := .split ⟨267, of_decide_eq_true rfl⟩ cert306 cert307
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked305 : Certificate.checkMask projection candidates clauses 3319990782612329961766645511453923862588833730562648272070573542664108501163311104 0 cert305 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3319990782612329961766645511453923862588833730562648272070573542664108501163311104 0 3557132981370353529994118888751716697872330659157880147223382674712314590665900032 237142198758023568227473377297792835283496928595231875152809132048206089502588928 ⟨267, of_decide_eq_true rfl⟩ cert306 cert307 (by decide +kernel) checked306 checked307
/-- The coverage subtree at node 303; `checked303` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert303 : Certificate 306 249 1817 := .split ⟨212, of_decide_eq_true rfl⟩ cert304 cert305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked303 : Certificate.checkMask projection candidates clauses 3319990782612329955184627282169099693968957000333246252139630080129789047768875008 0 cert303 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3319990782612329955184627282169099693968957000333246252139630080129789047768875008 0 3319990782612329961766645511453923862588833730562648272070573542664108501163311104 6582018229284824168619876730229402019930943462534319453394436096 ⟨212, of_decide_eq_true rfl⟩ cert304 cert305 (by decide +kernel) checked304 checked305
/-- The coverage subtree at node 301; `checked301` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert301 : Certificate 306 249 1817 := .split ⟨268, of_decide_eq_true rfl⟩ cert302 cert303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked301 : Certificate.checkMask projection candidates clauses 2845706385096282818729680527573514023401963143142782501834011816033376868763697152 0 cert301 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2845706385096282818729680527573514023401963143142782501834011816033376868763697152 0 3319990782612329955184627282169099693968957000333246252139630080129789047768875008 474284397516047136454946754595585670566993857190463750305618264096412179005177856 ⟨268, of_decide_eq_true rfl⟩ cert302 cert303 (by decide +kernel) checked302 checked303
/-- The coverage subtree at node 299; `checked299` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert299 : Certificate 306 249 1817 := .split ⟨78, of_decide_eq_true rfl⟩ cert300 cert301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked299 : Certificate.checkMask projection candidates clauses 2845706385096282818729680527573514023401963143142782501833709584578473211470020608 0 cert299 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2845706385096282818729680527573514023401963143142782501833709584578473211470020608 0 2845706385096282818729680527573514023401963143142782501834011816033376868763697152 302231454903657293676544 ⟨78, of_decide_eq_true rfl⟩ cert300 cert301 (by decide +kernel) checked300 checked301
/-- The coverage subtree at node 297; `checked297` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert297 : Certificate 306 249 1817 := .split ⟨269, of_decide_eq_true rfl⟩ cert298 cert299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked297 : Certificate.checkMask projection candidates clauses 1897137590064188545819787018382342682267975428761855001222473056385648853459664896 0 cert297 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1897137590064188545819787018382342682267975428761855001222473056385648853459664896 0 2845706385096282818729680527573514023401963143142782501833709584578473211470020608 948568795032094272909893509191171341133987714380927500611236528192824358010355712 ⟨269, of_decide_eq_true rfl⟩ cert298 cert299 (by decide +kernel) checked298 checked299
/-- The coverage subtree at node 295; `checked295` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert295 : Certificate 306 249 1817 := .split ⟨37, of_decide_eq_true rfl⟩ cert296 cert297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked295 : Certificate.checkMask projection candidates clauses 1897137590064188545819787018382342682267975428761855001222473056385648716020711424 0 cert295 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1897137590064188545819787018382342682267975428761855001222473056385648716020711424 0 1897137590064188545819787018382342682267975428761855001222473056385648853459664896 137438953472 ⟨37, of_decide_eq_true rfl⟩ cert296 cert297 (by decide +kernel) checked296 checked297
/-- The coverage subtree at node 1; `checked1` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert1 : Certificate 306 249 1817 := .split ⟨270, of_decide_eq_true rfl⟩ cert2 cert295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked1 : Certificate.checkMask projection candidates clauses 0 0 cert1 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 0 1897137590064188545819787018382342682267975428761855001222473056385648716020711424 1897137590064188545819787018382342682267975428761855001222473056385648716020711424 ⟨270, of_decide_eq_true rfl⟩ cert2 cert295 (by decide +kernel) checked2 checked295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem coverage (r : Row 306) (h : ∀ i, Satisfies (clauses i) r) :
    ∃ j, (fun i ↦ r (projection i)) = candidates j :=
  Certificate.coversMask projection candidates clauses cert1 checked1 r h
end TopologyByExample.Slices.WeakSeparation.Candidates
