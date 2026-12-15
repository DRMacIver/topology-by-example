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
def projection (i : Fin 15) : Fin 307 := (if i.val < 7 then (if i.val < 3 then (if i.val < 1 then ⟨269, of_decide_eq_true rfl⟩ else (if i.val < 2 then ⟨287, of_decide_eq_true rfl⟩ else ⟨147, of_decide_eq_true rfl⟩)) else (if i.val < 5 then (if i.val < 4 then ⟨148, of_decide_eq_true rfl⟩ else ⟨270, of_decide_eq_true rfl⟩) else (if i.val < 6 then ⟨43, of_decide_eq_true rfl⟩ else ⟨71, of_decide_eq_true rfl⟩))) else (if i.val < 11 then (if i.val < 9 then (if i.val < 8 then ⟨14, of_decide_eq_true rfl⟩ else ⟨155, of_decide_eq_true rfl⟩) else (if i.val < 10 then ⟨38, of_decide_eq_true rfl⟩ else ⟨233, of_decide_eq_true rfl⟩)) else (if i.val < 13 then (if i.val < 12 then ⟨108, of_decide_eq_true rfl⟩ else ⟨106, of_decide_eq_true rfl⟩) else (if i.val < 14 then ⟨235, of_decide_eq_true rfl⟩ else ⟨69, of_decide_eq_true rfl⟩))))
end
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The clauses of the encoded Boolean theory, indexed in certificate order. -/
@[expose]
noncomputable def clauses (i : Fin 2458) : List (Literal 307) := (if i.val < 1229 then (if i.val < 614 then (if i.val < 307 then (if i.val < 153 then (if i.val < 76 then (if i.val < 38 then (if i.val < 19 then (if i.val < 9 then (if i.val < 4 then (if i.val < 2 then (if i.val < 1 then [(⟨0, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)]) else (if i.val < 3 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])) else (if i.val < 6 then (if i.val < 5 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)]) else (if i.val < 7 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 8 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 14 then (if i.val < 11 then (if i.val < 10 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 12 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else (if i.val < 13 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 16 then (if i.val < 15 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]) else (if i.val < 17 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 18 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 28 then (if i.val < 23 then (if i.val < 21 then (if i.val < 20 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)]) else (if i.val < 22 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])) else (if i.val < 25 then (if i.val < 24 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]) else (if i.val < 26 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else (if i.val < 27 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 33 then (if i.val < 30 then (if i.val < 29 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]) else (if i.val < 31 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 32 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 35 then (if i.val < 34 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)]) else (if i.val < 36 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 37 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 57 then (if i.val < 47 then (if i.val < 42 then (if i.val < 40 then (if i.val < 39 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]) else (if i.val < 41 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)])) else (if i.val < 44 then (if i.val < 43 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 45 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false)] else (if i.val < 46 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 52 then (if i.val < 49 then (if i.val < 48 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)]) else (if i.val < 50 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else (if i.val < 51 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 54 then (if i.val < 53 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)]) else (if i.val < 55 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] else (if i.val < 56 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 66 then (if i.val < 61 then (if i.val < 59 then (if i.val < 58 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]) else (if i.val < 60 then [(⟨9, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)])) else (if i.val < 63 then (if i.val < 62 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨12, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)]) else (if i.val < 64 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 65 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 71 then (if i.val < 68 then (if i.val < 67 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 69 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)] else (if i.val < 70 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 73 then (if i.val < 72 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 74 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else (if i.val < 75 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 114 then (if i.val < 95 then (if i.val < 85 then (if i.val < 80 then (if i.val < 78 then (if i.val < 77 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)]) else (if i.val < 79 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)])) else (if i.val < 82 then (if i.val < 81 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)]) else (if i.val < 83 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 84 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 90 then (if i.val < 87 then (if i.val < 86 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 88 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 89 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 92 then (if i.val < 91 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]) else (if i.val < 93 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 94 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 104 then (if i.val < 99 then (if i.val < 97 then (if i.val < 96 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]) else (if i.val < 98 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)])) else (if i.val < 101 then (if i.val < 100 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)]) else (if i.val < 102 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 103 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨17, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 109 then (if i.val < 106 then (if i.val < 105 then [(⟨17, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨17, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)]) else (if i.val < 107 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else (if i.val < 108 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 111 then (if i.val < 110 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨20, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)]) else (if i.val < 112 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 113 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 133 then (if i.val < 123 then (if i.val < 118 then (if i.val < 116 then (if i.val < 115 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]) else (if i.val < 117 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)])) else (if i.val < 120 then (if i.val < 119 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]) else (if i.val < 121 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else (if i.val < 122 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 128 then (if i.val < 125 then (if i.val < 124 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]) else (if i.val < 126 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else (if i.val < 127 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 130 then (if i.val < 129 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]) else (if i.val < 131 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else (if i.val < 132 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 143 then (if i.val < 138 then (if i.val < 135 then (if i.val < 134 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)]) else (if i.val < 136 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 137 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 140 then (if i.val < 139 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 141 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else (if i.val < 142 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨222, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨222, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 148 then (if i.val < 145 then (if i.val < 144 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 146 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else (if i.val < 147 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 150 then (if i.val < 149 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 151 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else (if i.val < 152 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else [(⟨25, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 230 then (if i.val < 191 then (if i.val < 172 then (if i.val < 162 then (if i.val < 157 then (if i.val < 155 then (if i.val < 154 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)]) else (if i.val < 156 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)])) else (if i.val < 159 then (if i.val < 158 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 160 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 161 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 167 then (if i.val < 164 then (if i.val < 163 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)]) else (if i.val < 165 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 166 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 169 then (if i.val < 168 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)]) else (if i.val < 170 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 171 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨31, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 181 then (if i.val < 176 then (if i.val < 174 then (if i.val < 173 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]) else (if i.val < 175 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false)] else [(⟨32, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])) else (if i.val < 178 then (if i.val < 177 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨33, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]) else (if i.val < 179 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false)] else (if i.val < 180 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 186 then (if i.val < 183 then (if i.val < 182 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨58, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 184 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else (if i.val < 185 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 188 then (if i.val < 187 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)]) else (if i.val < 189 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else (if i.val < 190 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 210 then (if i.val < 200 then (if i.val < 195 then (if i.val < 193 then (if i.val < 192 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)]) else (if i.val < 194 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false)] else [(⟨37, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)])) else (if i.val < 197 then (if i.val < 196 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)]) else (if i.val < 198 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else (if i.val < 199 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 205 then (if i.val < 202 then (if i.val < 201 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true), (⟨293, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]) else (if i.val < 203 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 204 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 207 then (if i.val < 206 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)]) else (if i.val < 208 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 209 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 220 then (if i.val < 215 then (if i.val < 212 then (if i.val < 211 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)]) else (if i.val < 213 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 214 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 217 then (if i.val < 216 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]) else (if i.val < 218 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 219 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 225 then (if i.val < 222 then (if i.val < 221 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)]) else (if i.val < 223 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] else (if i.val < 224 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 227 then (if i.val < 226 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)]) else (if i.val < 228 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else (if i.val < 229 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 268 then (if i.val < 249 then (if i.val < 239 then (if i.val < 234 then (if i.val < 232 then (if i.val < 231 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 233 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 236 then (if i.val < 235 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]) else (if i.val < 237 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 238 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 244 then (if i.val < 241 then (if i.val < 240 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]) else (if i.val < 242 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else (if i.val < 243 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 246 then (if i.val < 245 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)]) else (if i.val < 247 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)] else (if i.val < 248 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 258 then (if i.val < 253 then (if i.val < 251 then (if i.val < 250 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 252 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true), (⟨300, of_decide_eq_true rfl⟩, true)])) else (if i.val < 255 then (if i.val < 254 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]) else (if i.val < 256 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else (if i.val < 257 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 263 then (if i.val < 260 then (if i.val < 259 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]) else (if i.val < 261 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else (if i.val < 262 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 265 then (if i.val < 264 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]) else (if i.val < 266 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else (if i.val < 267 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 287 then (if i.val < 277 then (if i.val < 272 then (if i.val < 270 then (if i.val < 269 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 271 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)])) else (if i.val < 274 then (if i.val < 273 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]) else (if i.val < 275 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 276 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 282 then (if i.val < 279 then (if i.val < 278 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 280 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 281 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 284 then (if i.val < 283 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]) else (if i.val < 285 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 286 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 297 then (if i.val < 292 then (if i.val < 289 then (if i.val < 288 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)]) else (if i.val < 290 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, false)] else (if i.val < 291 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 294 then (if i.val < 293 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 295 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 296 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 302 then (if i.val < 299 then (if i.val < 298 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)]) else (if i.val < 300 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else (if i.val < 301 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 304 then (if i.val < 303 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]) else (if i.val < 305 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 306 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 460 then (if i.val < 383 then (if i.val < 345 then (if i.val < 326 then (if i.val < 316 then (if i.val < 311 then (if i.val < 309 then (if i.val < 308 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)]) else (if i.val < 310 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)])) else (if i.val < 313 then (if i.val < 312 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)]) else (if i.val < 314 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)] else (if i.val < 315 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 321 then (if i.val < 318 then (if i.val < 317 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)]) else (if i.val < 319 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else (if i.val < 320 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 323 then (if i.val < 322 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)]) else (if i.val < 324 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else (if i.val < 325 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 335 then (if i.val < 330 then (if i.val < 328 then (if i.val < 327 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨115, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)]) else (if i.val < 329 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)])) else (if i.val < 332 then (if i.val < 331 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]) else (if i.val < 333 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else (if i.val < 334 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 340 then (if i.val < 337 then (if i.val < 336 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)]) else (if i.val < 338 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else (if i.val < 339 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 342 then (if i.val < 341 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, true)]) else (if i.val < 343 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else (if i.val < 344 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 364 then (if i.val < 354 then (if i.val < 349 then (if i.val < 347 then (if i.val < 346 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 348 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 351 then (if i.val < 350 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 352 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else (if i.val < 353 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 359 then (if i.val < 356 then (if i.val < 355 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false)]) else (if i.val < 357 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false)] else (if i.val < 358 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 361 then (if i.val < 360 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false)]) else (if i.val < 362 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false)] else (if i.val < 363 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 373 then (if i.val < 368 then (if i.val < 366 then (if i.val < 365 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false)]) else (if i.val < 367 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false)])) else (if i.val < 370 then (if i.val < 369 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, false)]) else (if i.val < 371 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false)] else (if i.val < 372 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 378 then (if i.val < 375 then (if i.val < 374 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]) else (if i.val < 376 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else (if i.val < 377 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 380 then (if i.val < 379 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true)]) else (if i.val < 381 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)] else (if i.val < 382 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 421 then (if i.val < 402 then (if i.val < 392 then (if i.val < 387 then (if i.val < 385 then (if i.val < 384 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)]) else (if i.val < 386 then [(⟨54, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨54, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)])) else (if i.val < 389 then (if i.val < 388 then [(⟨54, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] else [(⟨54, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)]) else (if i.val < 390 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 391 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 397 then (if i.val < 394 then (if i.val < 393 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)]) else (if i.val < 395 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] else (if i.val < 396 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 399 then (if i.val < 398 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)]) else (if i.val < 400 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 401 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 411 then (if i.val < 406 then (if i.val < 404 then (if i.val < 403 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]) else (if i.val < 405 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 408 then (if i.val < 407 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)]) else (if i.val < 409 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 410 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 416 then (if i.val < 413 then (if i.val < 412 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]) else (if i.val < 414 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 415 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 418 then (if i.val < 417 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]) else (if i.val < 419 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 420 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 440 then (if i.val < 430 then (if i.val < 425 then (if i.val < 423 then (if i.val < 422 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)]) else (if i.val < 424 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)])) else (if i.val < 427 then (if i.val < 426 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨268, of_decide_eq_true rfl⟩, true)]) else (if i.val < 428 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true), (⟨184, of_decide_eq_true rfl⟩, true)] else (if i.val < 429 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨61, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 435 then (if i.val < 432 then (if i.val < 431 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]) else (if i.val < 433 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else (if i.val < 434 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 437 then (if i.val < 436 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]) else (if i.val < 438 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 439 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 450 then (if i.val < 445 then (if i.val < 442 then (if i.val < 441 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]) else (if i.val < 443 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 444 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 447 then (if i.val < 446 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)]) else (if i.val < 448 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else (if i.val < 449 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 455 then (if i.val < 452 then (if i.val < 451 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)]) else (if i.val < 453 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨72, of_decide_eq_true rfl⟩, true)] else (if i.val < 454 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨63, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 457 then (if i.val < 456 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]) else (if i.val < 458 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else (if i.val < 459 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 537 then (if i.val < 498 then (if i.val < 479 then (if i.val < 469 then (if i.val < 464 then (if i.val < 462 then (if i.val < 461 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)]) else (if i.val < 463 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 466 then (if i.val < 465 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, false)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]) else (if i.val < 467 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 468 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 474 then (if i.val < 471 then (if i.val < 470 then [(⟨66, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨66, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)]) else (if i.val < 472 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else (if i.val < 473 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else [(⟨67, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 476 then (if i.val < 475 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 477 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 478 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨68, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 488 then (if i.val < 483 then (if i.val < 481 then (if i.val < 480 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨68, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]) else (if i.val < 482 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])) else (if i.val < 485 then (if i.val < 484 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)]) else (if i.val < 486 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else (if i.val < 487 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 493 then (if i.val < 490 then (if i.val < 489 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 491 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 492 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 495 then (if i.val < 494 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]) else (if i.val < 496 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 497 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 517 then (if i.val < 507 then (if i.val < 502 then (if i.val < 500 then (if i.val < 499 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 501 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 504 then (if i.val < 503 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 505 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else (if i.val < 506 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 512 then (if i.val < 509 then (if i.val < 508 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 510 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 511 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 514 then (if i.val < 513 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false)]) else (if i.val < 515 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 516 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 527 then (if i.val < 522 then (if i.val < 519 then (if i.val < 518 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)]) else (if i.val < 520 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else (if i.val < 521 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 524 then (if i.val < 523 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false)]) else (if i.val < 525 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false)] else (if i.val < 526 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 532 then (if i.val < 529 then (if i.val < 528 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)]) else (if i.val < 530 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, true)] else (if i.val < 531 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 534 then (if i.val < 533 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)]) else (if i.val < 535 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else (if i.val < 536 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 575 then (if i.val < 556 then (if i.val < 546 then (if i.val < 541 then (if i.val < 539 then (if i.val < 538 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨245, of_decide_eq_true rfl⟩, false)]) else (if i.val < 540 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)])) else (if i.val < 543 then (if i.val < 542 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 544 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)] else (if i.val < 545 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 551 then (if i.val < 548 then (if i.val < 547 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]) else (if i.val < 549 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else (if i.val < 550 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 553 then (if i.val < 552 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)]) else (if i.val < 554 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 555 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 565 then (if i.val < 560 then (if i.val < 558 then (if i.val < 557 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)]) else (if i.val < 559 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)])) else (if i.val < 562 then (if i.val < 561 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]) else (if i.val < 563 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else (if i.val < 564 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 570 then (if i.val < 567 then (if i.val < 566 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)]) else (if i.val < 568 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else (if i.val < 569 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 572 then (if i.val < 571 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)]) else (if i.val < 573 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else (if i.val < 574 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 594 then (if i.val < 584 then (if i.val < 579 then (if i.val < 577 then (if i.val < 576 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨102, of_decide_eq_true rfl⟩, true)]) else (if i.val < 578 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨245, of_decide_eq_true rfl⟩, true)])) else (if i.val < 581 then (if i.val < 580 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨280, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨245, of_decide_eq_true rfl⟩, true)]) else (if i.val < 582 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 583 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 589 then (if i.val < 586 then (if i.val < 585 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 587 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else (if i.val < 588 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 591 then (if i.val < 590 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 592 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else (if i.val < 593 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 604 then (if i.val < 599 then (if i.val < 596 then (if i.val < 595 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 597 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 598 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 601 then (if i.val < 600 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 602 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 603 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 609 then (if i.val < 606 then (if i.val < 605 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]) else (if i.val < 607 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else (if i.val < 608 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 611 then (if i.val < 610 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)]) else (if i.val < 612 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else (if i.val < 613 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)])))))))))) else (if i.val < 921 then (if i.val < 767 then (if i.val < 690 then (if i.val < 652 then (if i.val < 633 then (if i.val < 623 then (if i.val < 618 then (if i.val < 616 then (if i.val < 615 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)]) else (if i.val < 617 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])) else (if i.val < 620 then (if i.val < 619 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)]) else (if i.val < 621 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else (if i.val < 622 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 628 then (if i.val < 625 then (if i.val < 624 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)]) else (if i.val < 626 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else (if i.val < 627 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 630 then (if i.val < 629 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 631 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else (if i.val < 632 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 642 then (if i.val < 637 then (if i.val < 635 then (if i.val < 634 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]) else (if i.val < 636 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])) else (if i.val < 639 then (if i.val < 638 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]) else (if i.val < 640 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨136, of_decide_eq_true rfl⟩, true)] else (if i.val < 641 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 647 then (if i.val < 644 then (if i.val < 643 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 645 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else (if i.val < 646 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 649 then (if i.val < 648 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]) else (if i.val < 650 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else (if i.val < 651 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 671 then (if i.val < 661 then (if i.val < 656 then (if i.val < 654 then (if i.val < 653 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)]) else (if i.val < 655 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, true)])) else (if i.val < 658 then (if i.val < 657 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false)]) else (if i.val < 659 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 660 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 666 then (if i.val < 663 then (if i.val < 662 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 664 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 665 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨125, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true), (⟨51, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 668 then (if i.val < 667 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 669 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 670 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 680 then (if i.val < 675 then (if i.val < 673 then (if i.val < 672 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)]) else (if i.val < 674 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)])) else (if i.val < 677 then (if i.val < 676 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, true)]) else (if i.val < 678 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 679 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨43, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 685 then (if i.val < 682 then (if i.val < 681 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)]) else (if i.val < 683 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else (if i.val < 684 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 687 then (if i.val < 686 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]) else (if i.val < 688 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false)] else (if i.val < 689 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 728 then (if i.val < 709 then (if i.val < 699 then (if i.val < 694 then (if i.val < 692 then (if i.val < 691 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]) else (if i.val < 693 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)])) else (if i.val < 696 then (if i.val < 695 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)]) else (if i.val < 697 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else (if i.val < 698 then [(⟨93, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] else [(⟨93, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 704 then (if i.val < 701 then (if i.val < 700 then [(⟨93, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨93, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)]) else (if i.val < 702 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] else (if i.val < 703 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 706 then (if i.val < 705 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]) else (if i.val < 707 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else (if i.val < 708 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨51, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 718 then (if i.val < 713 then (if i.val < 711 then (if i.val < 710 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 712 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)])) else (if i.val < 715 then (if i.val < 714 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]) else (if i.val < 716 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] else (if i.val < 717 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 723 then (if i.val < 720 then (if i.val < 719 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]) else (if i.val < 721 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 722 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 725 then (if i.val < 724 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]) else (if i.val < 726 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 727 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 747 then (if i.val < 737 then (if i.val < 732 then (if i.val < 730 then (if i.val < 729 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 731 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 734 then (if i.val < 733 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 735 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 736 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 742 then (if i.val < 739 then (if i.val < 738 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)]) else (if i.val < 740 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)] else (if i.val < 741 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 744 then (if i.val < 743 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 745 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 746 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 757 then (if i.val < 752 then (if i.val < 749 then (if i.val < 748 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)]) else (if i.val < 750 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else (if i.val < 751 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 754 then (if i.val < 753 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]) else (if i.val < 755 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] else (if i.val < 756 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 762 then (if i.val < 759 then (if i.val < 758 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)]) else (if i.val < 760 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else (if i.val < 761 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 764 then (if i.val < 763 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)]) else (if i.val < 765 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else (if i.val < 766 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 844 then (if i.val < 805 then (if i.val < 786 then (if i.val < 776 then (if i.val < 771 then (if i.val < 769 then (if i.val < 768 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)]) else (if i.val < 770 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 773 then (if i.val < 772 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)]) else (if i.val < 774 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else (if i.val < 775 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 781 then (if i.val < 778 then (if i.val < 777 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)]) else (if i.val < 779 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 780 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 783 then (if i.val < 782 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨14, of_decide_eq_true rfl⟩, true)]) else (if i.val < 784 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 785 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 795 then (if i.val < 790 then (if i.val < 788 then (if i.val < 787 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 789 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 792 then (if i.val < 791 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]) else (if i.val < 793 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else (if i.val < 794 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 800 then (if i.val < 797 then (if i.val < 796 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 798 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else (if i.val < 799 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 802 then (if i.val < 801 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)]) else (if i.val < 803 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else (if i.val < 804 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 824 then (if i.val < 814 then (if i.val < 809 then (if i.val < 807 then (if i.val < 806 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)]) else (if i.val < 808 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)])) else (if i.val < 811 then (if i.val < 810 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)]) else (if i.val < 812 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else (if i.val < 813 then [(⟨112, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨112, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 819 then (if i.val < 816 then (if i.val < 815 then [(⟨112, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]) else (if i.val < 817 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else (if i.val < 818 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 821 then (if i.val < 820 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)]) else (if i.val < 822 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else (if i.val < 823 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 834 then (if i.val < 829 then (if i.val < 826 then (if i.val < 825 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)]) else (if i.val < 827 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else (if i.val < 828 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 831 then (if i.val < 830 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]) else (if i.val < 832 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 833 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 839 then (if i.val < 836 then (if i.val < 835 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 837 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 838 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 841 then (if i.val < 840 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 842 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else (if i.val < 843 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 882 then (if i.val < 863 then (if i.val < 853 then (if i.val < 848 then (if i.val < 846 then (if i.val < 845 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)]) else (if i.val < 847 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)])) else (if i.val < 850 then (if i.val < 849 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨135, of_decide_eq_true rfl⟩, true)]) else (if i.val < 851 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else (if i.val < 852 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 858 then (if i.val < 855 then (if i.val < 854 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)]) else (if i.val < 856 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else (if i.val < 857 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 860 then (if i.val < 859 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)]) else (if i.val < 861 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] else (if i.val < 862 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 872 then (if i.val < 867 then (if i.val < 865 then (if i.val < 864 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 866 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])) else (if i.val < 869 then (if i.val < 868 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)]) else (if i.val < 870 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 871 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 877 then (if i.val < 874 then (if i.val < 873 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false)]) else (if i.val < 875 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else (if i.val < 876 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨175, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 879 then (if i.val < 878 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)]) else (if i.val < 880 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 881 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 901 then (if i.val < 891 then (if i.val < 886 then (if i.val < 884 then (if i.val < 883 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 885 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)])) else (if i.val < 888 then (if i.val < 887 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)]) else (if i.val < 889 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false)] else (if i.val < 890 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 896 then (if i.val < 893 then (if i.val < 892 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 894 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else (if i.val < 895 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨125, of_decide_eq_true rfl⟩, true), (⟨129, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 898 then (if i.val < 897 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 899 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else (if i.val < 900 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 911 then (if i.val < 906 then (if i.val < 903 then (if i.val < 902 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 904 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else (if i.val < 905 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 908 then (if i.val < 907 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)]) else (if i.val < 909 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else (if i.val < 910 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 916 then (if i.val < 913 then (if i.val < 912 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, true)]) else (if i.val < 914 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, true)] else (if i.val < 915 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 918 then (if i.val < 917 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 919 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 920 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 1075 then (if i.val < 998 then (if i.val < 959 then (if i.val < 940 then (if i.val < 930 then (if i.val < 925 then (if i.val < 923 then (if i.val < 922 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]) else (if i.val < 924 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)])) else (if i.val < 927 then (if i.val < 926 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 928 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 929 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 935 then (if i.val < 932 then (if i.val < 931 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, false)]) else (if i.val < 933 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else (if i.val < 934 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 937 then (if i.val < 936 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 938 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else (if i.val < 939 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 949 then (if i.val < 944 then (if i.val < 942 then (if i.val < 941 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)]) else (if i.val < 943 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])) else (if i.val < 946 then (if i.val < 945 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true), (⟨117, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, false)]) else (if i.val < 947 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else (if i.val < 948 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 954 then (if i.val < 951 then (if i.val < 950 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 952 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 953 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 956 then (if i.val < 955 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)]) else (if i.val < 957 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else (if i.val < 958 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 978 then (if i.val < 968 then (if i.val < 963 then (if i.val < 961 then (if i.val < 960 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)]) else (if i.val < 962 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)])) else (if i.val < 965 then (if i.val < 964 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)]) else (if i.val < 966 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else (if i.val < 967 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 973 then (if i.val < 970 then (if i.val < 969 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]) else (if i.val < 971 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨117, of_decide_eq_true rfl⟩, false)] else (if i.val < 972 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 975 then (if i.val < 974 then [(⟨101, of_decide_eq_true rfl⟩, true), (⟨18, of_decide_eq_true rfl⟩, true)] else [(⟨273, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨104, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)]) else (if i.val < 976 then [(⟨101, of_decide_eq_true rfl⟩, true), (⟨273, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false)] else (if i.val < 977 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 988 then (if i.val < 983 then (if i.val < 980 then (if i.val < 979 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false)] else [(⟨137, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)]) else (if i.val < 981 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else (if i.val < 982 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 985 then (if i.val < 984 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)]) else (if i.val < 986 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else (if i.val < 987 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 993 then (if i.val < 990 then (if i.val < 989 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)]) else (if i.val < 991 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else (if i.val < 992 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 995 then (if i.val < 994 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)]) else (if i.val < 996 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else (if i.val < 997 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1036 then (if i.val < 1017 then (if i.val < 1007 then (if i.val < 1002 then (if i.val < 1000 then (if i.val < 999 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1001 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else [(⟨144, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1004 then (if i.val < 1003 then [(⟨145, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨145, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1005 then [(⟨145, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else (if i.val < 1006 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1012 then (if i.val < 1009 then (if i.val < 1008 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨147, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1010 then [(⟨147, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 1011 then [(⟨147, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] else [(⟨147, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1014 then (if i.val < 1013 then [(⟨147, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else [(⟨147, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1015 then [(⟨148, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else (if i.val < 1016 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1026 then (if i.val < 1021 then (if i.val < 1019 then (if i.val < 1018 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1020 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false)] else [(⟨149, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1023 then (if i.val < 1022 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1024 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 1025 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1031 then (if i.val < 1028 then (if i.val < 1027 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1029 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else (if i.val < 1030 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1033 then (if i.val < 1032 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1034 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else (if i.val < 1035 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1055 then (if i.val < 1045 then (if i.val < 1040 then (if i.val < 1038 then (if i.val < 1037 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1039 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1042 then (if i.val < 1041 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true), (⟨279, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1043 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else (if i.val < 1044 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1050 then (if i.val < 1047 then (if i.val < 1046 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1048 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 1049 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1052 then (if i.val < 1051 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1053 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else (if i.val < 1054 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1065 then (if i.val < 1060 then (if i.val < 1057 then (if i.val < 1056 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1058 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else (if i.val < 1059 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1062 then (if i.val < 1061 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1063 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 1064 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1070 then (if i.val < 1067 then (if i.val < 1066 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1068 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else (if i.val < 1069 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1072 then (if i.val < 1071 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1073 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 1074 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1152 then (if i.val < 1113 then (if i.val < 1094 then (if i.val < 1084 then (if i.val < 1079 then (if i.val < 1077 then (if i.val < 1076 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1078 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1081 then (if i.val < 1080 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1082 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else (if i.val < 1083 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1089 then (if i.val < 1086 then (if i.val < 1085 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1087 then [(⟨157, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1088 then [(⟨157, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] else [(⟨157, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1091 then (if i.val < 1090 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨158, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1092 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else (if i.val < 1093 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨158, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1103 then (if i.val < 1098 then (if i.val < 1096 then (if i.val < 1095 then [(⟨125, of_decide_eq_true rfl⟩, true), (⟨158, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨158, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1097 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨159, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1100 then (if i.val < 1099 then [(⟨159, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨160, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1101 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else (if i.val < 1102 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else [(⟨160, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1108 then (if i.val < 1105 then (if i.val < 1104 then [(⟨161, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] else [(⟨161, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1106 then [(⟨162, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 1107 then [(⟨162, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨162, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1110 then (if i.val < 1109 then [(⟨162, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨162, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1111 then [(⟨162, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else (if i.val < 1112 then [(⟨162, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else [(⟨162, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1132 then (if i.val < 1122 then (if i.val < 1117 then (if i.val < 1115 then (if i.val < 1114 then [(⟨163, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨163, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1116 then [(⟨163, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else [(⟨163, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1119 then (if i.val < 1118 then [(⟨163, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false)] else [(⟨164, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1120 then [(⟨164, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else (if i.val < 1121 then [(⟨164, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)] else [(⟨165, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1127 then (if i.val < 1124 then (if i.val < 1123 then [(⟨165, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else [(⟨165, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1125 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] else (if i.val < 1126 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨166, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1129 then (if i.val < 1128 then [(⟨167, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, true)] else [(⟨167, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1130 then [(⟨167, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else (if i.val < 1131 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨168, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1142 then (if i.val < 1137 then (if i.val < 1134 then (if i.val < 1133 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)] else [(⟨168, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1135 then [(⟨169, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else (if i.val < 1136 then [(⟨169, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else [(⟨169, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1139 then (if i.val < 1138 then [(⟨169, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨169, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1140 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else (if i.val < 1141 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else [(⟨171, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1147 then (if i.val < 1144 then (if i.val < 1143 then [(⟨171, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else [(⟨171, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1145 then [(⟨171, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else (if i.val < 1146 then [(⟨171, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨172, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1149 then (if i.val < 1148 then [(⟨172, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨173, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1150 then [(⟨173, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 1151 then [(⟨174, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else [(⟨174, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1190 then (if i.val < 1171 then (if i.val < 1161 then (if i.val < 1156 then (if i.val < 1154 then (if i.val < 1153 then [(⟨175, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨175, of_decide_eq_true rfl⟩, false), (⟨174, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1155 then [(⟨175, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else [(⟨176, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1158 then (if i.val < 1157 then [(⟨176, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨177, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1159 then [(⟨177, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] else (if i.val < 1160 then [(⟨177, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨177, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1166 then (if i.val < 1163 then (if i.val < 1162 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨178, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1164 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 1165 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨180, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1168 then (if i.val < 1167 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1169 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else (if i.val < 1170 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1180 then (if i.val < 1175 then (if i.val < 1173 then (if i.val < 1172 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1174 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1177 then (if i.val < 1176 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1178 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else (if i.val < 1179 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1185 then (if i.val < 1182 then (if i.val < 1181 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨182, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1183 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else (if i.val < 1184 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨183, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1187 then (if i.val < 1186 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1188 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1189 then [(⟨117, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1209 then (if i.val < 1199 then (if i.val < 1194 then (if i.val < 1192 then (if i.val < 1191 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1193 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1196 then (if i.val < 1195 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1197 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else (if i.val < 1198 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1204 then (if i.val < 1201 then (if i.val < 1200 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1202 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 1203 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1206 then (if i.val < 1205 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1207 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 1208 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1219 then (if i.val < 1214 then (if i.val < 1211 then (if i.val < 1210 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1212 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 1213 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1216 then (if i.val < 1215 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1217 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 1218 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1224 then (if i.val < 1221 then (if i.val < 1220 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1222 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, false)] else (if i.val < 1223 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1226 then (if i.val < 1225 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1227 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else (if i.val < 1228 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨216, of_decide_eq_true rfl⟩, true)]))))))))))) else (if i.val < 1843 then (if i.val < 1536 then (if i.val < 1382 then (if i.val < 1305 then (if i.val < 1267 then (if i.val < 1248 then (if i.val < 1238 then (if i.val < 1233 then (if i.val < 1231 then (if i.val < 1230 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨285, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1232 then [(⟨286, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨245, of_decide_eq_true rfl⟩, true)] else [(⟨290, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨117, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1235 then (if i.val < 1234 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨303, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1236 then [(⟨224, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 1237 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1243 then (if i.val < 1240 then (if i.val < 1239 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1241 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else (if i.val < 1242 then [(⟨186, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨186, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1245 then (if i.val < 1244 then [(⟨186, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1246 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] else (if i.val < 1247 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1257 then (if i.val < 1252 then (if i.val < 1250 then (if i.val < 1249 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1251 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1254 then (if i.val < 1253 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1255 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else (if i.val < 1256 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1262 then (if i.val < 1259 then (if i.val < 1258 then [(⟨18, of_decide_eq_true rfl⟩, true), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨18, of_decide_eq_true rfl⟩, true), (⟨82, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1260 then [(⟨18, of_decide_eq_true rfl⟩, true), (⟨99, of_decide_eq_true rfl⟩, true)] else (if i.val < 1261 then [(⟨18, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, true), (⟨39, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1264 then (if i.val < 1263 then [(⟨117, of_decide_eq_true rfl⟩, true), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, true), (⟨84, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1265 then [(⟨125, of_decide_eq_true rfl⟩, true), (⟨10, of_decide_eq_true rfl⟩, true)] else (if i.val < 1266 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨235, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1286 then (if i.val < 1276 then (if i.val < 1271 then (if i.val < 1269 then (if i.val < 1268 then [(⟨232, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, true), (⟨185, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1270 then [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1273 then (if i.val < 1272 then [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1274 then [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 1275 then [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨201, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨201, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1281 then (if i.val < 1278 then (if i.val < 1277 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨189, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1279 then [(⟨190, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else (if i.val < 1280 then [(⟨191, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)] else [(⟨191, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1283 then (if i.val < 1282 then [(⟨192, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else [(⟨192, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1284 then [(⟨193, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else (if i.val < 1285 then [(⟨193, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1295 then (if i.val < 1290 then (if i.val < 1288 then (if i.val < 1287 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1289 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1292 then (if i.val < 1291 then [(⟨303, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else [(⟨195, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1293 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] else (if i.val < 1294 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1300 then (if i.val < 1297 then (if i.val < 1296 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1298 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 1299 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1302 then (if i.val < 1301 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1303 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)] else (if i.val < 1304 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1343 then (if i.val < 1324 then (if i.val < 1314 then (if i.val < 1309 then (if i.val < 1307 then (if i.val < 1306 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1308 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1311 then (if i.val < 1310 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1312 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1313 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1319 then (if i.val < 1316 then (if i.val < 1315 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1317 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨14, of_decide_eq_true rfl⟩, true)] else (if i.val < 1318 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1321 then (if i.val < 1320 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1322 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 1323 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1333 then (if i.val < 1328 then (if i.val < 1326 then (if i.val < 1325 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1327 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1330 then (if i.val < 1329 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1331 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else (if i.val < 1332 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1338 then (if i.val < 1335 then (if i.val < 1334 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1336 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else (if i.val < 1337 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1340 then (if i.val < 1339 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1341 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)] else (if i.val < 1342 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨201, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)])))))) else (if i.val < 1362 then (if i.val < 1352 then (if i.val < 1347 then (if i.val < 1345 then (if i.val < 1344 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1346 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1349 then (if i.val < 1348 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1350 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true), (⟨282, of_decide_eq_true rfl⟩, true)] else (if i.val < 1351 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true), (⟨282, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1357 then (if i.val < 1354 then (if i.val < 1353 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1355 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else (if i.val < 1356 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1359 then (if i.val < 1358 then [(⟨202, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨202, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1360 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else (if i.val < 1361 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1372 then (if i.val < 1367 then (if i.val < 1364 then (if i.val < 1363 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1365 then [(⟨204, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 1366 then [(⟨204, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1369 then (if i.val < 1368 then [(⟨205, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨205, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1370 then [(⟨205, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 1371 then [(⟨205, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] else [(⟨205, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1377 then (if i.val < 1374 then (if i.val < 1373 then [(⟨205, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1375 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else (if i.val < 1376 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨207, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1379 then (if i.val < 1378 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨207, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1380 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else (if i.val < 1381 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else [(⟨207, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1459 then (if i.val < 1420 then (if i.val < 1401 then (if i.val < 1391 then (if i.val < 1386 then (if i.val < 1384 then (if i.val < 1383 then [(⟨208, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨208, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1385 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1388 then (if i.val < 1387 then [(⟨211, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else [(⟨211, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1389 then [(⟨211, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else (if i.val < 1390 then [(⟨212, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨212, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1396 then (if i.val < 1393 then (if i.val < 1392 then [(⟨213, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨213, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1394 then [(⟨213, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else (if i.val < 1395 then [(⟨213, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨214, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1398 then (if i.val < 1397 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨214, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1399 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else (if i.val < 1400 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨215, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1410 then (if i.val < 1405 then (if i.val < 1403 then (if i.val < 1402 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false)] else [(⟨215, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1404 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1407 then (if i.val < 1406 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1408 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else (if i.val < 1409 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1415 then (if i.val < 1412 then (if i.val < 1411 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1413 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 1414 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1417 then (if i.val < 1416 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨218, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1418 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else (if i.val < 1419 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else [(⟨218, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1439 then (if i.val < 1429 then (if i.val < 1424 then (if i.val < 1422 then (if i.val < 1421 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨218, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1423 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1426 then (if i.val < 1425 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1427 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)] else (if i.val < 1428 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1434 then (if i.val < 1431 then (if i.val < 1430 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1432 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else (if i.val < 1433 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1436 then (if i.val < 1435 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1437 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] else (if i.val < 1438 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1449 then (if i.val < 1444 then (if i.val < 1441 then (if i.val < 1440 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1442 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else (if i.val < 1443 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1446 then (if i.val < 1445 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1447 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else (if i.val < 1448 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1454 then (if i.val < 1451 then (if i.val < 1450 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1452 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else (if i.val < 1453 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1456 then (if i.val < 1455 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨220, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1457 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 1458 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨220, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)]))))))) else (if i.val < 1497 then (if i.val < 1478 then (if i.val < 1468 then (if i.val < 1463 then (if i.val < 1461 then (if i.val < 1460 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨221, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1462 then [(⟨221, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1465 then (if i.val < 1464 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1466 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 1467 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1473 then (if i.val < 1470 then (if i.val < 1469 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1471 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else (if i.val < 1472 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, false)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨121, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1475 then (if i.val < 1474 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1476 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)] else (if i.val < 1477 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1487 then (if i.val < 1482 then (if i.val < 1480 then (if i.val < 1479 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1481 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1484 then (if i.val < 1483 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1485 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 1486 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1492 then (if i.val < 1489 then (if i.val < 1488 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1490 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 1491 then [(⟨223, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨223, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1494 then (if i.val < 1493 then [(⟨223, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨223, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1495 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else (if i.val < 1496 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1516 then (if i.val < 1506 then (if i.val < 1501 then (if i.val < 1499 then (if i.val < 1498 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1500 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1503 then (if i.val < 1502 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1504 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 1505 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1511 then (if i.val < 1508 then (if i.val < 1507 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1509 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 1510 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨31, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1513 then (if i.val < 1512 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1514 then [(⟨226, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else (if i.val < 1515 then [(⟨226, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨135, of_decide_eq_true rfl⟩, false)] else [(⟨227, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1526 then (if i.val < 1521 then (if i.val < 1518 then (if i.val < 1517 then [(⟨227, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1519 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else (if i.val < 1520 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1523 then (if i.val < 1522 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1524 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 1525 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1531 then (if i.val < 1528 then (if i.val < 1527 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨231, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1529 then [(⟨231, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else (if i.val < 1530 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1533 then (if i.val < 1532 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1534 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else (if i.val < 1535 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 1689 then (if i.val < 1612 then (if i.val < 1574 then (if i.val < 1555 then (if i.val < 1545 then (if i.val < 1540 then (if i.val < 1538 then (if i.val < 1537 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1539 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1542 then (if i.val < 1541 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1543 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 1544 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1550 then (if i.val < 1547 then (if i.val < 1546 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1548 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 1549 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨233, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1552 then (if i.val < 1551 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨233, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨7, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1553 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1554 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨233, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1564 then (if i.val < 1559 then (if i.val < 1557 then (if i.val < 1556 then [(⟨234, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨234, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨125, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1558 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1561 then (if i.val < 1560 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1562 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else (if i.val < 1563 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1569 then (if i.val < 1566 then (if i.val < 1565 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1567 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 1568 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨236, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1571 then (if i.val < 1570 then [(⟨236, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨236, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1572 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 1573 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1593 then (if i.val < 1583 then (if i.val < 1578 then (if i.val < 1576 then (if i.val < 1575 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1577 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1580 then (if i.val < 1579 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1581 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 1582 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 1588 then (if i.val < 1585 then (if i.val < 1584 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1586 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false)] else (if i.val < 1587 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1590 then (if i.val < 1589 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1591 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 1592 then [(⟨239, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨239, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1602 then (if i.val < 1597 then (if i.val < 1595 then (if i.val < 1594 then [(⟨240, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨240, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1596 then [(⟨240, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨241, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1599 then (if i.val < 1598 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1600 then [(⟨125, of_decide_eq_true rfl⟩, true), (⟨242, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else (if i.val < 1601 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1607 then (if i.val < 1604 then (if i.val < 1603 then [(⟨244, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else [(⟨244, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1605 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else (if i.val < 1606 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1609 then (if i.val < 1608 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1610 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false)] else (if i.val < 1611 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1650 then (if i.val < 1631 then (if i.val < 1621 then (if i.val < 1616 then (if i.val < 1614 then (if i.val < 1613 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1615 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨259, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1618 then (if i.val < 1617 then [(⟨259, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else [(⟨259, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true), (⟨201, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1619 then [(⟨259, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1620 then [(⟨19, of_decide_eq_true rfl⟩, true), (⟨83, of_decide_eq_true rfl⟩, true), (⟨122, of_decide_eq_true rfl⟩, true)] else [(⟨246, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1626 then (if i.val < 1623 then (if i.val < 1622 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨246, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1624 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else (if i.val < 1625 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else [(⟨246, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1628 then (if i.val < 1627 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨247, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1629 then [(⟨247, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 1630 then [(⟨247, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨247, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1640 then (if i.val < 1635 then (if i.val < 1633 then (if i.val < 1632 then [(⟨247, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨248, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1634 then [(⟨248, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)] else [(⟨248, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1637 then (if i.val < 1636 then [(⟨248, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨249, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1638 then [(⟨249, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else (if i.val < 1639 then [(⟨249, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨250, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1645 then (if i.val < 1642 then (if i.val < 1641 then [(⟨250, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] else [(⟨251, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1643 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] else (if i.val < 1644 then [(⟨252, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1647 then (if i.val < 1646 then [(⟨253, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true)] else [(⟨253, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1648 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1649 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨279, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1669 then (if i.val < 1659 then (if i.val < 1654 then (if i.val < 1652 then (if i.val < 1651 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true), (⟨136, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1653 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1656 then (if i.val < 1655 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨256, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1657 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else (if i.val < 1658 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1664 then (if i.val < 1661 then (if i.val < 1660 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1662 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else (if i.val < 1663 then [(⟨258, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨259, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1666 then (if i.val < 1665 then [(⟨259, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨259, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1667 then [(⟨260, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else (if i.val < 1668 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1679 then (if i.val < 1674 then (if i.val < 1671 then (if i.val < 1670 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1672 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 1673 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1676 then (if i.val < 1675 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1677 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 1678 then [(⟨264, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1684 then (if i.val < 1681 then (if i.val < 1680 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1682 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 1683 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1686 then (if i.val < 1685 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1687 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else (if i.val < 1688 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1766 then (if i.val < 1727 then (if i.val < 1708 then (if i.val < 1698 then (if i.val < 1693 then (if i.val < 1691 then (if i.val < 1690 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1692 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1695 then (if i.val < 1694 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1696 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 1697 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1703 then (if i.val < 1700 then (if i.val < 1699 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1701 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else (if i.val < 1702 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1705 then (if i.val < 1704 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1706 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)] else (if i.val < 1707 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1717 then (if i.val < 1712 then (if i.val < 1710 then (if i.val < 1709 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1711 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1714 then (if i.val < 1713 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1715 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 1716 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1722 then (if i.val < 1719 then (if i.val < 1718 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1720 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 1721 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1724 then (if i.val < 1723 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1725 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 1726 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1746 then (if i.val < 1736 then (if i.val < 1731 then (if i.val < 1729 then (if i.val < 1728 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1730 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1733 then (if i.val < 1732 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1734 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 1735 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1741 then (if i.val < 1738 then (if i.val < 1737 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1739 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else (if i.val < 1740 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1743 then (if i.val < 1742 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1744 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else (if i.val < 1745 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1756 then (if i.val < 1751 then (if i.val < 1748 then (if i.val < 1747 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1749 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 1750 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1753 then (if i.val < 1752 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1754 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else (if i.val < 1755 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1761 then (if i.val < 1758 then (if i.val < 1757 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1759 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else (if i.val < 1760 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1763 then (if i.val < 1762 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1764 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else (if i.val < 1765 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨272, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1804 then (if i.val < 1785 then (if i.val < 1775 then (if i.val < 1770 then (if i.val < 1768 then (if i.val < 1767 then [(⟨272, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨272, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1769 then [(⟨271, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else [(⟨271, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1772 then (if i.val < 1771 then [(⟨271, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨273, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1773 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else (if i.val < 1774 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1780 then (if i.val < 1777 then (if i.val < 1776 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1778 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else (if i.val < 1779 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1782 then (if i.val < 1781 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1783 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else (if i.val < 1784 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1794 then (if i.val < 1789 then (if i.val < 1787 then (if i.val < 1786 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1788 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1791 then (if i.val < 1790 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1792 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 1793 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1799 then (if i.val < 1796 then (if i.val < 1795 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1797 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)] else (if i.val < 1798 then [(⟨281, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨281, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1801 then (if i.val < 1800 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1802 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else (if i.val < 1803 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1823 then (if i.val < 1813 then (if i.val < 1808 then (if i.val < 1806 then (if i.val < 1805 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1807 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1810 then (if i.val < 1809 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1811 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else (if i.val < 1812 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1818 then (if i.val < 1815 then (if i.val < 1814 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1816 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else (if i.val < 1817 then [(⟨283, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨283, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1820 then (if i.val < 1819 then [(⟨283, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨283, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1821 then [(⟨284, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else (if i.val < 1822 then [(⟨284, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨284, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1833 then (if i.val < 1828 then (if i.val < 1825 then (if i.val < 1824 then [(⟨284, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else [(⟨284, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1826 then [(⟨285, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] else (if i.val < 1827 then [(⟨285, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨285, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1830 then (if i.val < 1829 then [(⟨285, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨285, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1831 then [(⟨285, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else (if i.val < 1832 then [(⟨285, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨285, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1838 then (if i.val < 1835 then (if i.val < 1834 then [(⟨285, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)] else [(⟨285, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1836 then [(⟨285, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1837 then [(⟨285, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else [(⟨286, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1840 then (if i.val < 1839 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨287, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1841 then [(⟨288, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 1842 then [(⟨288, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨288, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])))))))))) else (if i.val < 2150 then (if i.val < 1996 then (if i.val < 1919 then (if i.val < 1881 then (if i.val < 1862 then (if i.val < 1852 then (if i.val < 1847 then (if i.val < 1845 then (if i.val < 1844 then [(⟨288, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨288, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1846 then [(⟨288, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨289, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1849 then (if i.val < 1848 then [(⟨291, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else [(⟨291, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1850 then [(⟨291, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else (if i.val < 1851 then [(⟨291, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨33, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1857 then (if i.val < 1854 then (if i.val < 1853 then [(⟨292, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false)] else [(⟨292, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1855 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else (if i.val < 1856 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨293, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1859 then (if i.val < 1858 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨293, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1860 then [(⟨294, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else (if i.val < 1861 then [(⟨295, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨296, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1871 then (if i.val < 1866 then (if i.val < 1864 then (if i.val < 1863 then [(⟨296, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨297, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1865 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] else [(⟨297, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1868 then (if i.val < 1867 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨297, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1869 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else (if i.val < 1870 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨297, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1876 then (if i.val < 1873 then (if i.val < 1872 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨297, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1874 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else (if i.val < 1875 then [(⟨298, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)] else [(⟨298, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1878 then (if i.val < 1877 then [(⟨299, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else [(⟨299, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1879 then [(⟨300, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else (if i.val < 1880 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨301, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1900 then (if i.val < 1890 then (if i.val < 1885 then (if i.val < 1883 then (if i.val < 1882 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨301, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1884 then [(⟨301, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else [(⟨302, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1887 then (if i.val < 1886 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1888 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else (if i.val < 1889 then [(⟨303, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨303, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1895 then (if i.val < 1892 then (if i.val < 1891 then [(⟨303, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨303, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1893 then [(⟨303, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else (if i.val < 1894 then [(⟨303, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨303, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1897 then (if i.val < 1896 then [(⟨303, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨303, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1898 then [(⟨303, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else (if i.val < 1899 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨303, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1909 then (if i.val < 1904 then (if i.val < 1902 then (if i.val < 1901 then [(⟨303, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1903 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1906 then (if i.val < 1905 then [(⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1907 then [(⟨303, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else (if i.val < 1908 then [(⟨303, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨304, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1914 then (if i.val < 1911 then (if i.val < 1910 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1912 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else (if i.val < 1913 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1916 then (if i.val < 1915 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1917 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else (if i.val < 1918 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1957 then (if i.val < 1938 then (if i.val < 1928 then (if i.val < 1923 then (if i.val < 1921 then (if i.val < 1920 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1922 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1925 then (if i.val < 1924 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1926 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false)] else (if i.val < 1927 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1933 then (if i.val < 1930 then (if i.val < 1929 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1931 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)] else (if i.val < 1932 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1935 then (if i.val < 1934 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1936 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false)] else (if i.val < 1937 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1947 then (if i.val < 1942 then (if i.val < 1940 then (if i.val < 1939 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1941 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1944 then (if i.val < 1943 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1945 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else (if i.val < 1946 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1952 then (if i.val < 1949 then (if i.val < 1948 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1950 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 1951 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1954 then (if i.val < 1953 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1955 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else (if i.val < 1956 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1976 then (if i.val < 1966 then (if i.val < 1961 then (if i.val < 1959 then (if i.val < 1958 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1960 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1963 then (if i.val < 1962 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1964 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else (if i.val < 1965 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1971 then (if i.val < 1968 then (if i.val < 1967 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1969 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else (if i.val < 1970 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1973 then (if i.val < 1972 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1974 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else (if i.val < 1975 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1986 then (if i.val < 1981 then (if i.val < 1978 then (if i.val < 1977 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1979 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else (if i.val < 1980 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1983 then (if i.val < 1982 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1984 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else (if i.val < 1985 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1991 then (if i.val < 1988 then (if i.val < 1987 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1989 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1990 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1993 then (if i.val < 1992 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1994 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else (if i.val < 1995 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 2073 then (if i.val < 2034 then (if i.val < 2015 then (if i.val < 2005 then (if i.val < 2000 then (if i.val < 1998 then (if i.val < 1997 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1999 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2002 then (if i.val < 2001 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2003 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 2004 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2010 then (if i.val < 2007 then (if i.val < 2006 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2008 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 2009 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2012 then (if i.val < 2011 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2013 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 2014 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2024 then (if i.val < 2019 then (if i.val < 2017 then (if i.val < 2016 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2018 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2021 then (if i.val < 2020 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)]) else (if i.val < 2022 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else (if i.val < 2023 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2029 then (if i.val < 2026 then (if i.val < 2025 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2027 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else (if i.val < 2028 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2031 then (if i.val < 2030 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2032 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else (if i.val < 2033 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 2053 then (if i.val < 2043 then (if i.val < 2038 then (if i.val < 2036 then (if i.val < 2035 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2037 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2040 then (if i.val < 2039 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2041 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else (if i.val < 2042 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2048 then (if i.val < 2045 then (if i.val < 2044 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2046 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 2047 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2050 then (if i.val < 2049 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2051 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else (if i.val < 2052 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2063 then (if i.val < 2058 then (if i.val < 2055 then (if i.val < 2054 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2056 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, true)] else (if i.val < 2057 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2060 then (if i.val < 2059 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2061 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)] else (if i.val < 2062 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2068 then (if i.val < 2065 then (if i.val < 2064 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2066 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] else (if i.val < 2067 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨174, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨175, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2070 then (if i.val < 2069 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2071 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)] else (if i.val < 2072 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 2111 then (if i.val < 2092 then (if i.val < 2082 then (if i.val < 2077 then (if i.val < 2075 then (if i.val < 2074 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2076 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2079 then (if i.val < 2078 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2080 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else (if i.val < 2081 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2087 then (if i.val < 2084 then (if i.val < 2083 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2085 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] else (if i.val < 2086 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2089 then (if i.val < 2088 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2090 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else (if i.val < 2091 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2101 then (if i.val < 2096 then (if i.val < 2094 then (if i.val < 2093 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2095 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2098 then (if i.val < 2097 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2099 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else (if i.val < 2100 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2106 then (if i.val < 2103 then (if i.val < 2102 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2104 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else (if i.val < 2105 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2108 then (if i.val < 2107 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2109 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else (if i.val < 2110 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 2130 then (if i.val < 2120 then (if i.val < 2115 then (if i.val < 2113 then (if i.val < 2112 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2114 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2117 then (if i.val < 2116 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2118 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else (if i.val < 2119 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2125 then (if i.val < 2122 then (if i.val < 2121 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2123 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 2124 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2127 then (if i.val < 2126 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2128 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else (if i.val < 2129 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2140 then (if i.val < 2135 then (if i.val < 2132 then (if i.val < 2131 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2133 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)] else (if i.val < 2134 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2137 then (if i.val < 2136 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2138 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] else (if i.val < 2139 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2145 then (if i.val < 2142 then (if i.val < 2141 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2143 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else (if i.val < 2144 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2147 then (if i.val < 2146 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2148 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else (if i.val < 2149 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 2304 then (if i.val < 2227 then (if i.val < 2188 then (if i.val < 2169 then (if i.val < 2159 then (if i.val < 2154 then (if i.val < 2152 then (if i.val < 2151 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2153 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2156 then (if i.val < 2155 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2157 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 2158 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2164 then (if i.val < 2161 then (if i.val < 2160 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2162 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 2163 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2166 then (if i.val < 2165 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2167 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else (if i.val < 2168 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2178 then (if i.val < 2173 then (if i.val < 2171 then (if i.val < 2170 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2172 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2175 then (if i.val < 2174 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2176 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)] else (if i.val < 2177 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2183 then (if i.val < 2180 then (if i.val < 2179 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2181 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else (if i.val < 2182 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2185 then (if i.val < 2184 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2186 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 2187 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 2207 then (if i.val < 2197 then (if i.val < 2192 then (if i.val < 2190 then (if i.val < 2189 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨0, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2191 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨2, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2194 then (if i.val < 2193 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨9, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2195 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨10, of_decide_eq_true rfl⟩, true)] else (if i.val < 2196 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨12, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2202 then (if i.val < 2199 then (if i.val < 2198 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨14, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2200 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨15, of_decide_eq_true rfl⟩, false)] else (if i.val < 2201 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨16, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨17, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2204 then (if i.val < 2203 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨18, of_decide_eq_true rfl⟩, false)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨20, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2205 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 2206 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨23, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2217 then (if i.val < 2212 then (if i.val < 2209 then (if i.val < 2208 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨27, of_decide_eq_true rfl⟩, false)]) else (if i.val < 2210 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨28, of_decide_eq_true rfl⟩, false)] else (if i.val < 2211 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨30, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2214 then (if i.val < 2213 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨31, of_decide_eq_true rfl⟩, false)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨32, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2215 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, true)] else (if i.val < 2216 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨36, of_decide_eq_true rfl⟩, false)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨38, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2222 then (if i.val < 2219 then (if i.val < 2218 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨40, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2220 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 2221 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨43, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2224 then (if i.val < 2223 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨49, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2225 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨51, of_decide_eq_true rfl⟩, false)] else (if i.val < 2226 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨52, of_decide_eq_true rfl⟩, false)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨54, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 2265 then (if i.val < 2246 then (if i.val < 2236 then (if i.val < 2231 then (if i.val < 2229 then (if i.val < 2228 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨59, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2230 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨61, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2233 then (if i.val < 2232 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨63, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2234 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 2235 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨66, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2241 then (if i.val < 2238 then (if i.val < 2237 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨69, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2239 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 2240 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨72, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 2243 then (if i.val < 2242 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨74, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2244 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨75, of_decide_eq_true rfl⟩, true)] else (if i.val < 2245 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨76, of_decide_eq_true rfl⟩, false)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨79, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2255 then (if i.val < 2250 then (if i.val < 2248 then (if i.val < 2247 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨86, of_decide_eq_true rfl⟩, false)]) else (if i.val < 2249 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨91, of_decide_eq_true rfl⟩, false)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨93, of_decide_eq_true rfl⟩, false)])) else (if i.val < 2252 then (if i.val < 2251 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, false)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨95, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2253 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 2254 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨99, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2260 then (if i.val < 2257 then (if i.val < 2256 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2258 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨102, of_decide_eq_true rfl⟩, true)] else (if i.val < 2259 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨104, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2262 then (if i.val < 2261 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2263 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨108, of_decide_eq_true rfl⟩, true)] else (if i.val < 2264 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 2284 then (if i.val < 2274 then (if i.val < 2269 then (if i.val < 2267 then (if i.val < 2266 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨120, of_decide_eq_true rfl⟩, false)]) else (if i.val < 2268 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨125, of_decide_eq_true rfl⟩, false)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨126, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2271 then (if i.val < 2270 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2272 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨130, of_decide_eq_true rfl⟩, true)] else (if i.val < 2273 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨137, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2279 then (if i.val < 2276 then (if i.val < 2275 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨139, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2277 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨141, of_decide_eq_true rfl⟩, true)] else (if i.val < 2278 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨145, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2281 then (if i.val < 2280 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2282 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 2283 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨155, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2294 then (if i.val < 2289 then (if i.val < 2286 then (if i.val < 2285 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨157, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2287 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨158, of_decide_eq_true rfl⟩, true)] else (if i.val < 2288 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨162, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨163, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 2291 then (if i.val < 2290 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨168, of_decide_eq_true rfl⟩, false)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨170, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2292 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨172, of_decide_eq_true rfl⟩, true)] else (if i.val < 2293 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨173, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨174, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2299 then (if i.val < 2296 then (if i.val < 2295 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨175, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨176, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2297 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨177, of_decide_eq_true rfl⟩, true)] else (if i.val < 2298 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨178, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨179, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2301 then (if i.val < 2300 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨184, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2302 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨187, of_decide_eq_true rfl⟩, true)] else (if i.val < 2303 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, false)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨189, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 2381 then (if i.val < 2342 then (if i.val < 2323 then (if i.val < 2313 then (if i.val < 2308 then (if i.val < 2306 then (if i.val < 2305 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨190, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨191, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2307 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨192, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨193, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2310 then (if i.val < 2309 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨195, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨197, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2311 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨198, of_decide_eq_true rfl⟩, true)] else (if i.val < 2312 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨206, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2318 then (if i.val < 2315 then (if i.val < 2314 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨208, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨209, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2316 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨211, of_decide_eq_true rfl⟩, true)] else (if i.val < 2317 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨214, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨216, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 2320 then (if i.val < 2319 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨221, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨223, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2321 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨224, of_decide_eq_true rfl⟩, true)] else (if i.val < 2322 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨227, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2332 then (if i.val < 2327 then (if i.val < 2325 then (if i.val < 2324 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨232, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2326 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨233, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨234, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2329 then (if i.val < 2328 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨236, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨237, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2330 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨239, of_decide_eq_true rfl⟩, true)] else (if i.val < 2331 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨240, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨241, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2337 then (if i.val < 2334 then (if i.val < 2333 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨243, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2335 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨250, of_decide_eq_true rfl⟩, true)] else (if i.val < 2336 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨251, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨252, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2339 then (if i.val < 2338 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨253, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨255, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2340 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨256, of_decide_eq_true rfl⟩, true)] else (if i.val < 2341 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨260, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨261, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 2361 then (if i.val < 2351 then (if i.val < 2346 then (if i.val < 2344 then (if i.val < 2343 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨264, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2345 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, false)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨273, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2348 then (if i.val < 2347 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2349 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨276, of_decide_eq_true rfl⟩, true)] else (if i.val < 2350 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨280, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨284, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2356 then (if i.val < 2353 then (if i.val < 2352 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨285, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨291, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2354 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨294, of_decide_eq_true rfl⟩, true)] else (if i.val < 2355 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨295, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨296, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2358 then (if i.val < 2357 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨297, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨298, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2359 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 2360 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2371 then (if i.val < 2366 then (if i.val < 2363 then (if i.val < 2362 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2364 then [(⟨106, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 2365 then [(⟨225, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2368 then (if i.val < 2367 then [(⟨152, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2369 then [(⟨270, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 2370 then [(⟨43, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2376 then (if i.val < 2373 then (if i.val < 2372 then [(⟨71, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨234, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2374 then [(⟨297, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 2375 then [(⟨268, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2378 then (if i.val < 2377 then [(⟨289, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2379 then [(⟨48, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 2380 then [(⟨187, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 2419 then (if i.val < 2400 then (if i.val < 2390 then (if i.val < 2385 then (if i.val < 2383 then (if i.val < 2382 then [(⟨203, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2384 then [(⟨201, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2387 then (if i.val < 2386 then [(⟨170, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2388 then [(⟨279, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 2389 then [(⟨303, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2395 then (if i.val < 2392 then (if i.val < 2391 then [(⟨57, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2393 then [(⟨111, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 2394 then [(⟨230, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨206, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2397 then (if i.val < 2396 then [(⟨172, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨239, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2398 then [(⟨199, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 2399 then [(⟨74, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2409 then (if i.val < 2404 then (if i.val < 2402 then (if i.val < 2401 then [(⟨282, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2403 then [(⟨278, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2406 then (if i.val < 2405 then [(⟨222, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2407 then [(⟨224, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 2408 then [(⟨7, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2414 then (if i.val < 2411 then (if i.val < 2410 then [(⟨14, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2412 then [(⟨106, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 2413 then [(⟨225, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2416 then (if i.val < 2415 then [(⟨152, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2417 then [(⟨270, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 2418 then [(⟨43, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 2438 then (if i.val < 2428 then (if i.val < 2423 then (if i.val < 2421 then (if i.val < 2420 then [(⟨71, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨234, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2422 then [(⟨297, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)])) else (if i.val < 2425 then (if i.val < 2424 then [(⟨269, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨289, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2426 then [(⟨219, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 2427 then [(⟨48, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2433 then (if i.val < 2430 then (if i.val < 2429 then [(⟨47, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2431 then [(⟨50, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 2432 then [(⟨201, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2435 then (if i.val < 2434 then [(⟨170, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2436 then [(⟨279, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 2437 then [(⟨303, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 2448 then (if i.val < 2443 then (if i.val < 2440 then (if i.val < 2439 then [(⟨57, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2441 then [(⟨111, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 2442 then [(⟨230, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨206, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2445 then (if i.val < 2444 then [(⟨172, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨239, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2446 then [(⟨199, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 2447 then [(⟨74, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 2453 then (if i.val < 2450 then (if i.val < 2449 then [(⟨282, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2451 then [(⟨278, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 2452 then [(⟨95, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 2455 then (if i.val < 2454 then [(⟨45, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)]) else (if i.val < 2456 then [(⟨128, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else (if i.val < 2457 then [(⟨14, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨306, of_decide_eq_true rfl⟩, true)]))))))))))))
/-- The coverage subtree at node 34; `checked34` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert34 : Certificate 307 249 2458 := (.reject ⟨1268, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked34 : Certificate.checkMask projection candidates clauses 0 1956424524961793856029531372135589035549621984296707803202768988014266157331644512 cert34 = true := by
  decide +kernel
/-- The coverage subtree at node 46; `checked46` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert46 : Certificate 307 249 2458 := (.reject ⟨2367, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked46 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651909875269632 65186166300553814156802569925082282243640326506468752923423105088164406798289160270939947104 cert46 = true := by
  decide +kernel
/-- The coverage subtree at node 48; `checked48` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert48 : Certificate 307 249 2458 := (.reject ⟨2415, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked48 : Certificate.checkMask projection candidates clauses 65185151242703554760590262029100101202686845905018403487823599248150095468226426507743985664 130371317543257368917392831954182383397287315103778712943779599467504608390715934868808663136 cert48 = true := by
  decide +kernel
/-- The coverage subtree at node 86; `checked86` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert86 : Certificate 307 249 2458 := (.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨973, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨106, of_decide_eq_true rfl⟩)
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨254, of_decide_eq_true rfl⟩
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
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨0, of_decide_eq_true rfl⟩)
(.accept ⟨5, of_decide_eq_true rfl⟩))
(.reject ⟨1091, of_decide_eq_true rfl⟩))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨459, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨1, of_decide_eq_true rfl⟩)
(.accept ⟨6, of_decide_eq_true rfl⟩))
(.reject ⟨1880, of_decide_eq_true rfl⟩))
(.reject ⟨1396, of_decide_eq_true rfl⟩))
(.reject ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩)))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1370, of_decide_eq_true rfl⟩))
(.reject ⟨695, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1548, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1549, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨1002, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1550, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1551, of_decide_eq_true rfl⟩)
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨303, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨2, of_decide_eq_true rfl⟩)
(.accept ⟨3, of_decide_eq_true rfl⟩))
(.reject ⟨1891, of_decide_eq_true rfl⟩))
(.reject ⟨1404, of_decide_eq_true rfl⟩))
(.reject ⟨1368, of_decide_eq_true rfl⟩))
(.reject ⟨694, of_decide_eq_true rfl⟩))
(.reject ⟨590, of_decide_eq_true rfl⟩))
(.reject ⟨10, of_decide_eq_true rfl⟩))
(.reject ⟨301, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨1391, of_decide_eq_true rfl⟩))
(.reject ⟨1351, of_decide_eq_true rfl⟩))
(.reject ⟨879, of_decide_eq_true rfl⟩))
(.reject ⟨643, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨7, of_decide_eq_true rfl⟩)
(.accept ⟨8, of_decide_eq_true rfl⟩)))
(.reject ⟨1880, of_decide_eq_true rfl⟩))))))
(.reject ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩))))
(.reject ⟨882, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))
(.reject ⟨159, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨1063, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨1064, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨1863, of_decide_eq_true rfl⟩)
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨10, of_decide_eq_true rfl⟩)
(.accept ⟨15, of_decide_eq_true rfl⟩))
(.reject ⟨1091, of_decide_eq_true rfl⟩))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨459, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨11, of_decide_eq_true rfl⟩)
(.accept ⟨16, of_decide_eq_true rfl⟩))
(.reject ⟨890, of_decide_eq_true rfl⟩))
(.reject ⟨1880, of_decide_eq_true rfl⟩))
(.reject ⟨1396, of_decide_eq_true rfl⟩))
(.reject ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩)))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1370, of_decide_eq_true rfl⟩))
(.reject ⟨695, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1548, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1549, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1550, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1551, of_decide_eq_true rfl⟩)
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨303, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨12, of_decide_eq_true rfl⟩)
(.accept ⟨13, of_decide_eq_true rfl⟩))
(.reject ⟨1891, of_decide_eq_true rfl⟩))
(.reject ⟨1404, of_decide_eq_true rfl⟩))
(.reject ⟨1368, of_decide_eq_true rfl⟩))
(.reject ⟨694, of_decide_eq_true rfl⟩))
(.reject ⟨590, of_decide_eq_true rfl⟩))
(.reject ⟨10, of_decide_eq_true rfl⟩))
(.reject ⟨301, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨1391, of_decide_eq_true rfl⟩))
(.reject ⟨879, of_decide_eq_true rfl⟩))
(.reject ⟨643, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨17, of_decide_eq_true rfl⟩)
(.accept ⟨18, of_decide_eq_true rfl⟩)))
(.reject ⟨890, of_decide_eq_true rfl⟩))
(.reject ⟨1880, of_decide_eq_true rfl⟩)))))
(.reject ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩))))
(.reject ⟨1866, of_decide_eq_true rfl⟩)))
(.reject ⟨1233, of_decide_eq_true rfl⟩)))))
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨302, of_decide_eq_true rfl⟩
(.reject ⟨69, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨1264, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨61, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨223, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨20, of_decide_eq_true rfl⟩)
(.accept ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨1884, of_decide_eq_true rfl⟩))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1370, of_decide_eq_true rfl⟩))
(.reject ⟨695, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨1592, of_decide_eq_true rfl⟩))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.reject ⟨1549, of_decide_eq_true rfl⟩))
(.reject ⟨1491, of_decide_eq_true rfl⟩))
(.reject ⟨1405, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1146, of_decide_eq_true rfl⟩))
(.reject ⟨882, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))
(.reject ⟨159, of_decide_eq_true rfl⟩))
(.reject ⟨1064, of_decide_eq_true rfl⟩))
(.reject ⟨1002, of_decide_eq_true rfl⟩))
(.reject ⟨984, of_decide_eq_true rfl⟩))
(.reject ⟨352, of_decide_eq_true rfl⟩))
(.reject ⟨83, of_decide_eq_true rfl⟩))
(.reject ⟨72, of_decide_eq_true rfl⟩))
(.reject ⟨71, of_decide_eq_true rfl⟩)))
(.reject ⟨68, of_decide_eq_true rfl⟩)))
(.reject ⟨63, of_decide_eq_true rfl⟩)))
(.reject ⟨1555, of_decide_eq_true rfl⟩))
(.reject ⟨1277, of_decide_eq_true rfl⟩))
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨502, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨503, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨504, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨262, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨515, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨1022, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨190, of_decide_eq_true rfl⟩
(.split ⟨191, of_decide_eq_true rfl⟩
(.split ⟨192, of_decide_eq_true rfl⟩
(.split ⟨177, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨221, of_decide_eq_true rfl⟩
(.split ⟨237, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨175, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨176, of_decide_eq_true rfl⟩
(.split ⟨174, of_decide_eq_true rfl⟩
(.split ⟨250, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.split ⟨252, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨260, of_decide_eq_true rfl⟩
(.split ⟨264, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨23, of_decide_eq_true rfl⟩)
(.accept ⟨28, of_decide_eq_true rfl⟩))
(.reject ⟨1091, of_decide_eq_true rfl⟩))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨24, of_decide_eq_true rfl⟩)
(.accept ⟨29, of_decide_eq_true rfl⟩))
(.reject ⟨1880, of_decide_eq_true rfl⟩))
(.reject ⟨1396, of_decide_eq_true rfl⟩))
(.reject ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩)))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1370, of_decide_eq_true rfl⟩))
(.reject ⟨695, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1547, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1548, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1549, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨1002, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1550, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1551, of_decide_eq_true rfl⟩)
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨25, of_decide_eq_true rfl⟩)
(.accept ⟨30, of_decide_eq_true rfl⟩))
(.reject ⟨1370, of_decide_eq_true rfl⟩))
(.reject ⟨695, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨1396, of_decide_eq_true rfl⟩))
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨798, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨26, of_decide_eq_true rfl⟩)
(.accept ⟨31, of_decide_eq_true rfl⟩))))
(.reject ⟨1880, of_decide_eq_true rfl⟩))))))
(.reject ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩)))))
(.reject ⟨882, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))
(.reject ⟨159, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨1063, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨1064, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨1863, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨33, of_decide_eq_true rfl⟩)
(.accept ⟨38, of_decide_eq_true rfl⟩))
(.reject ⟨1091, of_decide_eq_true rfl⟩))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨34, of_decide_eq_true rfl⟩)
(.accept ⟨39, of_decide_eq_true rfl⟩))
(.reject ⟨890, of_decide_eq_true rfl⟩))
(.reject ⟨1880, of_decide_eq_true rfl⟩))
(.reject ⟨1396, of_decide_eq_true rfl⟩))
(.reject ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩)))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1370, of_decide_eq_true rfl⟩))
(.reject ⟨695, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1547, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1548, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1549, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1550, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1551, of_decide_eq_true rfl⟩)
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨303, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨35, of_decide_eq_true rfl⟩)
(.accept ⟨36, of_decide_eq_true rfl⟩))
(.reject ⟨1891, of_decide_eq_true rfl⟩))
(.reject ⟨1368, of_decide_eq_true rfl⟩))
(.reject ⟨694, of_decide_eq_true rfl⟩))
(.reject ⟨301, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨1391, of_decide_eq_true rfl⟩))
(.reject ⟨879, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨40, of_decide_eq_true rfl⟩)
(.accept ⟨41, of_decide_eq_true rfl⟩)))
(.reject ⟨890, of_decide_eq_true rfl⟩))
(.reject ⟨1880, of_decide_eq_true rfl⟩)))))
(.reject ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩))))))
(.reject ⟨1404, of_decide_eq_true rfl⟩))
(.reject ⟨1233, of_decide_eq_true rfl⟩))
(.reject ⟨13, of_decide_eq_true rfl⟩)))))
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨302, of_decide_eq_true rfl⟩
(.reject ⟨69, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨1264, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨61, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨223, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨43, of_decide_eq_true rfl⟩)
(.accept ⟨44, of_decide_eq_true rfl⟩))
(.reject ⟨1884, of_decide_eq_true rfl⟩))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1370, of_decide_eq_true rfl⟩))
(.reject ⟨695, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.reject ⟨1547, of_decide_eq_true rfl⟩))
(.reject ⟨1491, of_decide_eq_true rfl⟩))
(.reject ⟨1405, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1146, of_decide_eq_true rfl⟩))
(.reject ⟨882, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))
(.reject ⟨159, of_decide_eq_true rfl⟩))
(.reject ⟨1064, of_decide_eq_true rfl⟩))
(.reject ⟨1002, of_decide_eq_true rfl⟩))
(.reject ⟨352, of_decide_eq_true rfl⟩))
(.reject ⟨83, of_decide_eq_true rfl⟩))
(.reject ⟨75, of_decide_eq_true rfl⟩))
(.reject ⟨72, of_decide_eq_true rfl⟩))
(.reject ⟨71, of_decide_eq_true rfl⟩)))
(.reject ⟨68, of_decide_eq_true rfl⟩)))
(.reject ⟨63, of_decide_eq_true rfl⟩)))
(.reject ⟨1832, of_decide_eq_true rfl⟩))
(.reject ⟨1677, of_decide_eq_true rfl⟩))
(.reject ⟨1666, of_decide_eq_true rfl⟩))
(.reject ⟨1645, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨1643, of_decide_eq_true rfl⟩))
(.reject ⟨1641, of_decide_eq_true rfl⟩))
(.reject ⟨1639, of_decide_eq_true rfl⟩))
(.reject ⟨1150, of_decide_eq_true rfl⟩))
(.reject ⟨1156, of_decide_eq_true rfl⟩))
(.reject ⟨1601, of_decide_eq_true rfl⟩))
(.reject ⟨1596, of_decide_eq_true rfl⟩))
(.reject ⟨1591, of_decide_eq_true rfl⟩))
(.reject ⟨1152, of_decide_eq_true rfl⟩))
(.reject ⟨983, of_decide_eq_true rfl⟩))
(.reject ⟨877, of_decide_eq_true rfl⟩))
(.reject ⟨1574, of_decide_eq_true rfl⟩))
(.reject ⟨1460, of_decide_eq_true rfl⟩))
(.reject ⟨901, of_decide_eq_true rfl⟩))
(.reject ⟨1323, of_decide_eq_true rfl⟩))
(.reject ⟨1321, of_decide_eq_true rfl⟩))
(.reject ⟨1158, of_decide_eq_true rfl⟩))
(.reject ⟨1281, of_decide_eq_true rfl⟩))
(.reject ⟨1279, of_decide_eq_true rfl⟩))
(.reject ⟨1278, of_decide_eq_true rfl⟩))
(.reject ⟨1163, of_decide_eq_true rfl⟩))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨994, of_decide_eq_true rfl⟩))
(.reject ⟨981, of_decide_eq_true rfl⟩))
(.reject ⟨979, of_decide_eq_true rfl⟩))
(.reject ⟨510, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨458, of_decide_eq_true rfl⟩))
(.reject ⟨894, of_decide_eq_true rfl⟩))
(.reject ⟨712, of_decide_eq_true rfl⟩))
(.reject ⟨653, of_decide_eq_true rfl⟩))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨445, of_decide_eq_true rfl⟩))
(.reject ⟨54, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨1023, of_decide_eq_true rfl⟩))
(.reject ⟨193, of_decide_eq_true rfl⟩))))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨506, of_decide_eq_true rfl⟩))
(.reject ⟨505, of_decide_eq_true rfl⟩)))))
(.reject ⟨500, of_decide_eq_true rfl⟩))
(.reject ⟨499, of_decide_eq_true rfl⟩)))
(.reject ⟨1593, of_decide_eq_true rfl⟩))
(.reject ⟨1498, of_decide_eq_true rfl⟩))
(.reject ⟨1374, of_decide_eq_true rfl⟩))
(.reject ⟨1336, of_decide_eq_true rfl⟩))
(.reject ⟨1141, of_decide_eq_true rfl⟩))
(.reject ⟨1105, of_decide_eq_true rfl⟩))
(.reject ⟨585, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.reject ⟨23, of_decide_eq_true rfl⟩))
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨773, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨61, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨774, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨775, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.reject ⟨776, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨777, of_decide_eq_true rfl⟩)
(.split ⟨301, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨798, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.reject ⟨799, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1397, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1548, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1549, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨1002, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨189, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨782, of_decide_eq_true rfl⟩)
(.split ⟨162, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨4, of_decide_eq_true rfl⟩)
(.accept ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨1336, of_decide_eq_true rfl⟩))
(.reject ⟨882, of_decide_eq_true rfl⟩))
(.reject ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))
(.reject ⟨159, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨1063, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨1064, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨14, of_decide_eq_true rfl⟩)
(.accept ⟨19, of_decide_eq_true rfl⟩))
(.reject ⟨1233, of_decide_eq_true rfl⟩)))))
(.reject ⟨1106, of_decide_eq_true rfl⟩)))
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨302, of_decide_eq_true rfl⟩
(.reject ⟨69, of_decide_eq_true rfl⟩)
(.split ⟨7, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨22, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.reject ⟨24, of_decide_eq_true rfl⟩)
(.accept ⟨22, of_decide_eq_true rfl⟩)))))
(.reject ⟨68, of_decide_eq_true rfl⟩)))
(.reject ⟨63, of_decide_eq_true rfl⟩)))
(.reject ⟨1555, of_decide_eq_true rfl⟩))
(.reject ⟨1277, of_decide_eq_true rfl⟩))
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨502, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨503, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨504, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨262, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨515, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨1022, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨190, of_decide_eq_true rfl⟩
(.split ⟨191, of_decide_eq_true rfl⟩
(.split ⟨192, of_decide_eq_true rfl⟩
(.split ⟨177, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨207, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨221, of_decide_eq_true rfl⟩
(.split ⟨225, of_decide_eq_true rfl⟩
(.split ⟨240, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1547, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨782, of_decide_eq_true rfl⟩)
(.split ⟨162, of_decide_eq_true rfl⟩
(.split ⟨237, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨175, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨176, of_decide_eq_true rfl⟩
(.split ⟨174, of_decide_eq_true rfl⟩
(.split ⟨250, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.split ⟨252, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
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
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨27, of_decide_eq_true rfl⟩)
(.accept ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨882, of_decide_eq_true rfl⟩))
(.reject ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))
(.reject ⟨159, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨1063, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨1064, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨37, of_decide_eq_true rfl⟩)
(.accept ⟨42, of_decide_eq_true rfl⟩))
(.reject ⟨1233, of_decide_eq_true rfl⟩)))))
(.reject ⟨1832, of_decide_eq_true rfl⟩))
(.reject ⟨1677, of_decide_eq_true rfl⟩))
(.reject ⟨1666, of_decide_eq_true rfl⟩))
(.reject ⟨1645, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨1643, of_decide_eq_true rfl⟩))
(.reject ⟨1641, of_decide_eq_true rfl⟩))
(.reject ⟨1639, of_decide_eq_true rfl⟩))
(.reject ⟨1150, of_decide_eq_true rfl⟩))
(.reject ⟨1156, of_decide_eq_true rfl⟩))
(.reject ⟨1601, of_decide_eq_true rfl⟩))
(.reject ⟨1596, of_decide_eq_true rfl⟩))
(.reject ⟨1591, of_decide_eq_true rfl⟩))
(.reject ⟨1152, of_decide_eq_true rfl⟩))
(.reject ⟨983, of_decide_eq_true rfl⟩))
(.reject ⟨877, of_decide_eq_true rfl⟩))
(.reject ⟨1574, of_decide_eq_true rfl⟩))
(.reject ⟨1106, of_decide_eq_true rfl⟩)))
(.reject ⟨75, of_decide_eq_true rfl⟩)))
(.reject ⟨509, of_decide_eq_true rfl⟩))
(.reject ⟨1496, of_decide_eq_true rfl⟩))
(.reject ⟨1460, of_decide_eq_true rfl⟩))
(.reject ⟨1404, of_decide_eq_true rfl⟩))
(.reject ⟨1338, of_decide_eq_true rfl⟩))
(.reject ⟨768, of_decide_eq_true rfl⟩))
(.reject ⟨1374, of_decide_eq_true rfl⟩))
(.reject ⟨901, of_decide_eq_true rfl⟩))
(.reject ⟨1323, of_decide_eq_true rfl⟩))
(.reject ⟨1321, of_decide_eq_true rfl⟩))
(.reject ⟨1158, of_decide_eq_true rfl⟩))
(.reject ⟨1281, of_decide_eq_true rfl⟩))
(.reject ⟨1279, of_decide_eq_true rfl⟩))
(.reject ⟨1278, of_decide_eq_true rfl⟩))
(.reject ⟨1163, of_decide_eq_true rfl⟩))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨994, of_decide_eq_true rfl⟩))
(.reject ⟨981, of_decide_eq_true rfl⟩))
(.reject ⟨979, of_decide_eq_true rfl⟩))
(.reject ⟨587, of_decide_eq_true rfl⟩))
(.reject ⟨510, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨458, of_decide_eq_true rfl⟩))
(.reject ⟨894, of_decide_eq_true rfl⟩))
(.reject ⟨712, of_decide_eq_true rfl⟩))
(.reject ⟨653, of_decide_eq_true rfl⟩))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨445, of_decide_eq_true rfl⟩))
(.reject ⟨54, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨1023, of_decide_eq_true rfl⟩))
(.reject ⟨193, of_decide_eq_true rfl⟩))))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨505, of_decide_eq_true rfl⟩)))))
(.reject ⟨500, of_decide_eq_true rfl⟩))
(.reject ⟨499, of_decide_eq_true rfl⟩))))))))
(.reject ⟨366, of_decide_eq_true rfl⟩))))))))))))))
(.reject ⟨1651, of_decide_eq_true rfl⟩))
(.reject ⟨1629, of_decide_eq_true rfl⟩))
(.reject ⟨764, of_decide_eq_true rfl⟩))
(.reject ⟨427, of_decide_eq_true rfl⟩))
(.reject ⟨1201, of_decide_eq_true rfl⟩))))
(.reject ⟨954, of_decide_eq_true rfl⟩))
(.reject ⟨856, of_decide_eq_true rfl⟩))
(.reject ⟨729, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked86 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 9221620819458523280513150186417423416488164690260071188530219968935420062781398927278176 cert86 = true := by
  decide +kernel
/-- The coverage subtree at node 87; `checked87` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert87 : Certificate 307 249 2458 := (.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨220, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨221, of_decide_eq_true rfl⟩)
(.split ⟨172, of_decide_eq_true rfl⟩
(.reject ⟨222, of_decide_eq_true rfl⟩)
(.split ⟨189, of_decide_eq_true rfl⟩
(.reject ⟨223, of_decide_eq_true rfl⟩)
(.split ⟨199, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨237, of_decide_eq_true rfl⟩
(.reject ⟨225, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨226, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨502, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨503, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨504, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨515, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨983, of_decide_eq_true rfl⟩)
(.split ⟨175, of_decide_eq_true rfl⟩
(.reject ⟨876, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨984, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨1022, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨174, of_decide_eq_true rfl⟩
(.reject ⟨1153, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.reject ⟨1150, of_decide_eq_true rfl⟩)
(.split ⟨250, of_decide_eq_true rfl⟩
(.reject ⟨1151, of_decide_eq_true rfl⟩)
(.split ⟨251, of_decide_eq_true rfl⟩
(.reject ⟨1154, of_decide_eq_true rfl⟩)
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨1155, of_decide_eq_true rfl⟩)
(.split ⟨252, of_decide_eq_true rfl⟩
(.reject ⟨0, of_decide_eq_true rfl⟩)
(.split ⟨243, of_decide_eq_true rfl⟩
(.reject ⟨1156, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.reject ⟨1327, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.reject ⟨1165, of_decide_eq_true rfl⟩)
(.split ⟨262, of_decide_eq_true rfl⟩
(.reject ⟨1166, of_decide_eq_true rfl⟩)
(.split ⟨198, of_decide_eq_true rfl⟩
(.reject ⟨1328, of_decide_eq_true rfl⟩)
(.split ⟨260, of_decide_eq_true rfl⟩
(.reject ⟨1335, of_decide_eq_true rfl⟩)
(.split ⟨152, of_decide_eq_true rfl⟩
(.reject ⟨1574, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨1028, of_decide_eq_true rfl⟩)
(.split ⟨239, of_decide_eq_true rfl⟩
(.reject ⟨1589, of_decide_eq_true rfl⟩)
(.split ⟨191, of_decide_eq_true rfl⟩
(.reject ⟨1601, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨1279, of_decide_eq_true rfl⟩)
(.split ⟨190, of_decide_eq_true rfl⟩
(.reject ⟨1280, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨1639, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨981, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨1641, of_decide_eq_true rfl⟩)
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
(.reject ⟨973, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨106, of_decide_eq_true rfl⟩)
(.split ⟨162, of_decide_eq_true rfl⟩
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨207, of_decide_eq_true rfl⟩
(.split ⟨225, of_decide_eq_true rfl⟩
(.split ⟨240, of_decide_eq_true rfl⟩
(.split ⟨254, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨303, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨45, of_decide_eq_true rfl⟩)
(.accept ⟨50, of_decide_eq_true rfl⟩))
(.reject ⟨1596, of_decide_eq_true rfl⟩))
(.reject ⟨1091, of_decide_eq_true rfl⟩))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨510, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨459, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨46, of_decide_eq_true rfl⟩)
(.accept ⟨51, of_decide_eq_true rfl⟩))
(.reject ⟨1880, of_decide_eq_true rfl⟩))
(.reject ⟨1396, of_decide_eq_true rfl⟩))
(.reject ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩)))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1547, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1548, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1549, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1550, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1551, of_decide_eq_true rfl⟩)
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨47, of_decide_eq_true rfl⟩)
(.accept ⟨48, of_decide_eq_true rfl⟩))
(.reject ⟨1391, of_decide_eq_true rfl⟩))
(.reject ⟨879, of_decide_eq_true rfl⟩))
(.reject ⟨643, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨52, of_decide_eq_true rfl⟩)
(.accept ⟨53, of_decide_eq_true rfl⟩)))
(.reject ⟨1880, of_decide_eq_true rfl⟩)))))
(.reject ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩)))))
(.reject ⟨1891, of_decide_eq_true rfl⟩))
(.reject ⟨1628, of_decide_eq_true rfl⟩))
(.reject ⟨1404, of_decide_eq_true rfl⟩))
(.reject ⟨1368, of_decide_eq_true rfl⟩))
(.reject ⟨694, of_decide_eq_true rfl⟩))
(.reject ⟨590, of_decide_eq_true rfl⟩))
(.reject ⟨10, of_decide_eq_true rfl⟩))
(.reject ⟨301, of_decide_eq_true rfl⟩))
(.reject ⟨1452, of_decide_eq_true rfl⟩))
(.reject ⟨427, of_decide_eq_true rfl⟩))
(.reject ⟨1199, of_decide_eq_true rfl⟩))
(.reject ⟨882, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))
(.reject ⟨159, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨1063, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨303, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨55, of_decide_eq_true rfl⟩)
(.accept ⟨56, of_decide_eq_true rfl⟩))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1547, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1548, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1549, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1550, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1551, of_decide_eq_true rfl⟩)
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨57, of_decide_eq_true rfl⟩)
(.accept ⟨58, of_decide_eq_true rfl⟩))
(.reject ⟨1880, of_decide_eq_true rfl⟩)))))
(.reject ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩)))))
(.reject ⟨1891, of_decide_eq_true rfl⟩))
(.reject ⟨1627, of_decide_eq_true rfl⟩))
(.reject ⟨1404, of_decide_eq_true rfl⟩))
(.reject ⟨1368, of_decide_eq_true rfl⟩))
(.reject ⟨694, of_decide_eq_true rfl⟩))
(.reject ⟨590, of_decide_eq_true rfl⟩))
(.reject ⟨10, of_decide_eq_true rfl⟩))
(.reject ⟨301, of_decide_eq_true rfl⟩))
(.reject ⟨1424, of_decide_eq_true rfl⟩))
(.reject ⟨1391, of_decide_eq_true rfl⟩))
(.reject ⟨427, of_decide_eq_true rfl⟩))
(.reject ⟨1198, of_decide_eq_true rfl⟩))
(.reject ⟨883, of_decide_eq_true rfl⟩))
(.reject ⟨879, of_decide_eq_true rfl⟩))
(.reject ⟨643, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨60, of_decide_eq_true rfl⟩)
(.accept ⟨61, of_decide_eq_true rfl⟩))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1370, of_decide_eq_true rfl⟩))
(.reject ⟨695, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1547, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1548, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1549, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1550, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1551, of_decide_eq_true rfl⟩)
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨62, of_decide_eq_true rfl⟩)
(.accept ⟨63, of_decide_eq_true rfl⟩))
(.reject ⟨890, of_decide_eq_true rfl⟩))
(.reject ⟨1880, of_decide_eq_true rfl⟩)))))
(.reject ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩))))))))
(.reject ⟨1651, of_decide_eq_true rfl⟩))
(.reject ⟨509, of_decide_eq_true rfl⟩))
(.reject ⟨1498, of_decide_eq_true rfl⟩))
(.reject ⟨1374, of_decide_eq_true rfl⟩))
(.reject ⟨1336, of_decide_eq_true rfl⟩))
(.reject ⟨1141, of_decide_eq_true rfl⟩))
(.reject ⟨1105, of_decide_eq_true rfl⟩))))
(.reject ⟨955, of_decide_eq_true rfl⟩))
(.reject ⟨755, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨585, of_decide_eq_true rfl⟩))
(.reject ⟨506, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.reject ⟨71, of_decide_eq_true rfl⟩))
(.reject ⟨23, of_decide_eq_true rfl⟩))
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨773, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨61, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨774, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨775, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.reject ⟨776, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨777, of_decide_eq_true rfl⟩)
(.split ⟨301, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨798, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.reject ⟨799, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1397, of_decide_eq_true rfl⟩)
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1547, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1548, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1549, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨782, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨973, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨106, of_decide_eq_true rfl⟩)
(.split ⟨162, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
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
(.split ⟨254, of_decide_eq_true rfl⟩
(.split ⟨303, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨49, of_decide_eq_true rfl⟩)
(.accept ⟨54, of_decide_eq_true rfl⟩))
(.reject ⟨1891, of_decide_eq_true rfl⟩))
(.reject ⟨1651, of_decide_eq_true rfl⟩))
(.reject ⟨1628, of_decide_eq_true rfl⟩))
(.reject ⟨1404, of_decide_eq_true rfl⟩))
(.reject ⟨1375, of_decide_eq_true rfl⟩))
(.reject ⟨1368, of_decide_eq_true rfl⟩))
(.reject ⟨694, of_decide_eq_true rfl⟩))
(.reject ⟨590, of_decide_eq_true rfl⟩))
(.reject ⟨10, of_decide_eq_true rfl⟩))
(.reject ⟨301, of_decide_eq_true rfl⟩))
(.reject ⟨1452, of_decide_eq_true rfl⟩))
(.reject ⟨1336, of_decide_eq_true rfl⟩))
(.reject ⟨427, of_decide_eq_true rfl⟩))
(.reject ⟨1199, of_decide_eq_true rfl⟩))
(.reject ⟨955, of_decide_eq_true rfl⟩))
(.reject ⟨882, of_decide_eq_true rfl⟩))
(.reject ⟨755, of_decide_eq_true rfl⟩))
(.reject ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))
(.reject ⟨159, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨1063, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨59, of_decide_eq_true rfl⟩)
(.accept ⟨64, of_decide_eq_true rfl⟩))))
(.reject ⟨1106, of_decide_eq_true rfl⟩)))))
(.reject ⟨726, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨65, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨302, of_decide_eq_true rfl⟩
(.reject ⟨69, of_decide_eq_true rfl⟩)
(.split ⟨192, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨7, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨22, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.reject ⟨24, of_decide_eq_true rfl⟩)
(.accept ⟨65, of_decide_eq_true rfl⟩))))))
(.reject ⟨68, of_decide_eq_true rfl⟩))))
(.reject ⟨63, of_decide_eq_true rfl⟩))))))))
(.reject ⟨366, of_decide_eq_true rfl⟩))))))))))))))))))))))))))))
(.reject ⟨1233, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨193, of_decide_eq_true rfl⟩))))))
(.reject ⟨523, of_decide_eq_true rfl⟩)))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked87 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079984499574439936 9221620819458523280513150186417423416488164690260071188530219968935420062772602834255968 cert87 = true := by
  decide +kernel
/-- The coverage subtree at node 85; `checked85` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert85 : Certificate 307 249 2458 := .split ⟨43, of_decide_eq_true rfl⟩ cert86 cert87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked85 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 9221620819458523280513150186417423416488164690260071188530219968935420062772602834255968 cert85 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 9221620819458523280513150186417423416488164690260071188530219968935420062772602834255968 195555453728110664281770786087300303509980823099638323528536588006830498653079984499574439936 9221620819458523280513150186417423416488164690260071188530219968935420062781398927278176 ⟨43, of_decide_eq_true rfl⟩ cert86 cert87 (by decide +kernel) checked86 checked87
/-- The coverage subtree at node 88; `checked88` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert88 : Certificate 307 249 2458 := (.reject ⟨1853, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked88 : Certificate.checkMask projection candidates clauses 195563410899893220868045272203270652643422430398051081092015635430460789205032176237489946624 1264449036901937006027034216068289974880866277502507709482796338644868110572068825727072 cert88 = true := by
  decide +kernel
/-- The coverage subtree at node 84; `checked84` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert84 : Certificate 307 249 2458 := .split ⟨292, of_decide_eq_true rfl⟩ cert85 cert88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked84 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1264449036901937006027034216068289974880866277502507709482796338644868110572068825727072 cert84 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1264449036901937006027034216068289974880866277502507709482796338644868110572068825727072 195563410899893220868045272203270652643422430398051081092015635430460789205032176237489946624 9221620819458523280513150186417423416488164690260071188530219968935420062772602834255968 ⟨292, of_decide_eq_true rfl⟩ cert85 cert88 (by decide +kernel) checked85 checked88
/-- The coverage subtree at node 89; `checked89` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert89 : Certificate 307 249 2458 := (.reject ⟨474, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked89 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498800653928293157830656 1264449036901937006027034216068289974880866277502507709482796338644720536619479149314144 cert89 = true := by
  decide +kernel
/-- The coverage subtree at node 83; `checked83` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert83 : Certificate 307 249 2458 := .split ⟨67, of_decide_eq_true rfl⟩ cert84 cert89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked83 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1264449036901937006027034216068289974880866277502507709482796338644720536619479149314144 cert83 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1264449036901937006027034216068289974880866277502507709482796338644720536619479149314144 195555453728110664281770786087300303509980823099638323528536588006830498800653928293157830656 1264449036901937006027034216068289974880866277502507709482796338644868110572068825727072 ⟨67, of_decide_eq_true rfl⟩ cert84 cert89 (by decide +kernel) checked84 checked89
/-- The coverage subtree at node 90; `checked90` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert90 : Certificate 307 249 2458 := (.reject ⟨1662, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked90 : Certificate.checkMask projection candidates clauses 195555453728111127450127735352081997793920857851269736608475250569086656483416007355999977472 1264449036438768649077769434374006034846114646089427770820234082486890200587826630754400 cert90 = true := by
  decide +kernel
/-- The coverage subtree at node 82; `checked82` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert82 : Certificate 307 249 2458 := .split ⟨258, of_decide_eq_true rfl⟩ cert83 cert90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked82 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1264449036438768649077769434374006034846114646089427770820234082486890200587826630754400 cert82 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1264449036438768649077769434374006034846114646089427770820234082486890200587826630754400 195555453728111127450127735352081997793920857851269736608475250569086656483416007355999977472 1264449036901937006027034216068289974880866277502507709482796338644720536619479149314144 ⟨258, of_decide_eq_true rfl⟩ cert83 cert90 (by decide +kernel) checked83 checked90
/-- The coverage subtree at node 91; `checked91` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert91 : Certificate 307 249 2458 := (.reject ⟨1014, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked91 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099995135451713077977095070145442349487577104384 1264449036438768649077769434374006034846114289277504594330263817915397838214042535067744 cert91 = true := by
  decide +kernel
/-- The coverage subtree at node 81; `checked81` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert81 : Certificate 307 249 2458 := .split ⟨148, of_decide_eq_true rfl⟩ cert82 cert91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked81 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1264449036438768649077769434374006034846114289277504594330263817915397838214042535067744 cert81 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1264449036438768649077769434374006034846114289277504594330263817915397838214042535067744 195555453728110664281770786087300303509980823099995135451713077977095070145442349487577104384 1264449036438768649077769434374006034846114646089427770820234082486890200587826630754400 ⟨148, of_decide_eq_true rfl⟩ cert82 cert91 (by decide +kernel) checked82 checked91
/-- The coverage subtree at node 92; `checked92` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert92 : Certificate 307 249 2458 := (.reject ⟨1010, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked92 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099816729490124832991962784399261162595529261056 1264449036438768649077769434374006034846114110871543006085278685629651657027150487224416 cert92 = true := by
  decide +kernel
/-- The coverage subtree at node 80; `checked80` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert80 : Certificate 307 249 2458 := .split ⟨147, of_decide_eq_true rfl⟩ cert81 cert92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked80 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1264449036438768649077769434374006034846114110871543006085278685629651657027150487224416 cert80 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1264449036438768649077769434374006034846114110871543006085278685629651657027150487224416 195555453728110664281770786087300303509980823099816729490124832991962784399261162595529261056 1264449036438768649077769434374006034846114289277504594330263817915397838214042535067744 ⟨147, of_decide_eq_true rfl⟩ cert81 cert92 (by decide +kernel) checked81 checked92
/-- The coverage subtree at node 93; `checked93` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert93 : Certificate 307 249 2458 := (.reject ⟨995, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked93 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099643898714836220662615882582648137793857912832 1264449036438768649077769434374006034846114105296356706452622900245722088865060110729312 cert93 = true := by
  decide +kernel
/-- The coverage subtree at node 79; `checked79` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert79 : Certificate 307 249 2458 := .split ⟨142, of_decide_eq_true rfl⟩ cert80 cert93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked79 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1264449036438768649077769434374006034846114105296356706452622900245722088865060110729312 cert79 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1264449036438768649077769434374006034846114105296356706452622900245722088865060110729312 195555453728110664281770786087300303509980823099643898714836220662615882582648137793857912832 1264449036438768649077769434374006034846114110871543006085278685629651657027150487224416 ⟨142, of_decide_eq_true rfl⟩ cert80 cert93 (by decide +kernel) checked80 checked93
/-- The coverage subtree at node 94; `checked94` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert94 : Certificate 307 249 2458 := (.reject ⟨1001, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked94 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099660624273735118629972034371352624064987398144 1264449036438768649077769434374006034846114082995611507921999758710003816216698604748896 cert94 = true := by
  decide +kernel
/-- The coverage subtree at node 78; `checked78` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert78 : Certificate 307 249 2458 := .split ⟨144, of_decide_eq_true rfl⟩ cert79 cert94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked78 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1264449036438768649077769434374006034846114082995611507921999758710003816216698604748896 cert78 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1264449036438768649077769434374006034846114082995611507921999758710003816216698604748896 195555453728110664281770786087300303509980823099660624273735118629972034371352624064987398144 1264449036438768649077769434374006034846114105296356706452622900245722088865060110729312 ⟨144, of_decide_eq_true rfl⟩ cert79 cert94 (by decide +kernel) checked79 checked94
/-- The coverage subtree at node 95; `checked95` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert95 : Certificate 307 249 2458 := (.reject ⟨1839, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked95 : Certificate.checkMask projection candidates clauses 195555702389728869175091863778424376920400873327713722202395308238818945232828481970169184256 1015787418233875328000078310300595614795886007596937649201767770263424067710431916982368 cert95 = true := by
  decide +kernel
/-- The coverage subtree at node 77; `checked77` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert77 : Certificate 307 249 2458 := .split ⟨287, of_decide_eq_true rfl⟩ cert78 cert95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked77 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015787418233875328000078310300595614795886007596937649201767770263424067710431916982368 cert77 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015787418233875328000078310300595614795886007596937649201767770263424067710431916982368 195555702389728869175091863778424376920400873327713722202395308238818945232828481970169184256 1264449036438768649077769434374006034846114082995611507921999758710003816216698604748896 ⟨287, of_decide_eq_true rfl⟩ cert78 cert95 (by decide +kernel) checked78 checked95
/-- The coverage subtree at node 96; `checked96` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert96 : Certificate 307 249 2458 := (.reject ⟨1561, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked96 : Certificate.checkMask projection candidates clauses 195555453728110664281826000058074628020280301146536539732156196878607861745521275897271812096 1015787418233875272786107535976085315317839109380734029592895992900331626410238126588000 cert96 = true := by
  decide +kernel
/-- The coverage subtree at node 76; `checked76` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert76 : Certificate 307 249 2458 := .split ⟨235, of_decide_eq_true rfl⟩ cert77 cert96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked76 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015787418233875272786107535976085315317839109380734029592895992900331626410238126588000 cert76 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015787418233875272786107535976085315317839109380734029592895992900331626410238126588000 195555453728110664281826000058074628020280301146536539732156196878607861745521275897271812096 1015787418233875328000078310300595614795886007596937649201767770263424067710431916982368 ⟨235, of_decide_eq_true rfl⟩ cert77 cert96 (by decide +kernel) checked77 checked96
/-- The coverage subtree at node 97; `checked97` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert97 : Certificate 307 249 2458 := (.reject ⟨1385, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked97 : Certificate.checkMask projection candidates clauses 195555453728110664281770786088945808067302029141793292711093938511813234518713555566830026752 1015787418233875272786105890471527994111796954411551472242391010164465992830374777978976 cert97 = true := by
  decide +kernel
/-- The coverage subtree at node 75; `checked75` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert75 : Certificate 307 249 2458 := .split ⟨210, of_decide_eq_true rfl⟩ cert76 cert97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked75 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015787418233875272786105890471527994111796954411551472242391010164465992830374777978976 cert75 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015787418233875272786105890471527994111796954411551472242391010164465992830374777978976 195555453728110664281770786088945808067302029141793292711093938511813234518713555566830026752 1015787418233875272786107535976085315317839109380734029592895992900331626410238126588000 ⟨210, of_decide_eq_true rfl⟩ cert76 cert97 (by decide +kernel) checked76 checked97
/-- The coverage subtree at node 98; `checked98` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert98 : Certificate 307 249 2458 := (.reject ⟨1784, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked98 : Certificate.checkMask projection candidates clauses 195555454213777887338203053817165780215860549760240033291571468319783601087806047004783542272 1015301751010818840518376024994822114385136352701788437362078057062031266759073475854432 cert98 = true := by
  decide +kernel
/-- The coverage subtree at node 74; `checked74` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert74 : Certificate 307 249 2458 := .split ⟨278, of_decide_eq_true rfl⟩ cert75 cert98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked74 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015301751010818840518376024994822114385136352701788437362078057062031266759073475854432 cert74 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015301751010818840518376024994822114385136352701788437362078057062031266759073475854432 195555454213777887338203053817165780215860549760240033291571468319783601087806047004783542272 1015787418233875272786105890471527994111796954411551472242391010164465992830374777978976 ⟨278, of_decide_eq_true rfl⟩ cert75 cert98 (by decide +kernel) checked75 checked98
/-- The coverage subtree at node 99; `checked99` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert99 : Certificate 307 249 2458 := (.reject ⟨1777, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked99 : Certificate.checkMask projection candidates clauses 195555453970944275809986919952233041862920686429939178410054028163307049870443011354132480000 1015058917399290624384511092256469174521806051846906919921921580510813903723422824792160 cert99 = true := by
  decide +kernel
/-- The coverage subtree at node 73; `checked73` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert73 : Certificate 307 249 2458 := .split ⟨277, of_decide_eq_true rfl⟩ cert74 cert99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked73 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058917399290624384511092256469174521806051846906919921921580510813903723422824792160 cert73 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058917399290624384511092256469174521806051846906919921921580510813903723422824792160 195555453970944275809986919952233041862920686429939178410054028163307049870443011354132480000 1015301751010818840518376024994822114385136352701788437362078057062031266759073475854432 ⟨277, of_decide_eq_true rfl⟩ cert74 cert99 (by decide +kernel) checked74 checked99
/-- The coverage subtree at node 100; `checked100` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert100 : Certificate 307 249 2458 := (.reject ⟨1521, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked100 : Certificate.checkMask projection candidates clauses 195555453728110664281771648805593652330454252444121108156718144395452019951399371019009392640 1015058917399290623521792798907648701092461569062278738365532958989515584328107296817248 cert100 = true := by
  decide +kernel
/-- The coverage subtree at node 72; `checked72` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert72 : Certificate 307 249 2458 := .split ⟨229, of_decide_eq_true rfl⟩ cert73 cert100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked72 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058917399290623521792798907648701092461569062278738365532958989515584328107296817248 cert72 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058917399290623521792798907648701092461569062278738365532958989515584328107296817248 195555453728110664281771648805593652330454252444121108156718144395452019951399371019009392640 1015058917399290624384511092256469174521806051846906919921921580510813903723422824792160 ⟨229, of_decide_eq_true rfl⟩ cert73 cert100 (by decide +kernel) checked73 checked100
/-- The coverage subtree at node 101; `checked101` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert101 : Certificate 307 249 2458 := (.reject ⟨1709, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked101 : Certificate.checkMask projection candidates clauses 195555453728229235381149797871414040198629719517280071992834203944406903219104078748232712192 1015058798828191244510008685170960052196043927313814440749595382584949560225062545522784 cert101 = true := by
  decide +kernel
/-- The coverage subtree at node 71; `checked71` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert71 : Certificate 307 249 2458 := .split ⟨266, of_decide_eq_true rfl⟩ cert72 cert101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked71 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244510008685170960052196043927313814440749595382584949560225062545522784 cert71 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244510008685170960052196043927313814440749595382584949560225062545522784 195555453728229235381149797871414040198629719517280071992834203944406903219104078748232712192 1015058917399290623521792798907648701092461569062278738365532958989515584328107296817248 ⟨266, of_decide_eq_true rfl⟩ cert72 cert101 (by decide +kernel) checked72 checked101
/-- The coverage subtree at node 102; `checked102` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert102 : Certificate 307 249 2458 := (.reject ⟨1513, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked102 : Certificate.checkMask projection candidates clauses 195555453728110664281770893927086972112540001767698671607059282555408188815369900117922414592 1015058798828191244402168898502357493017375866965735918055046804894787270300648104525920 cert102 = true := by
  decide +kernel
/-- The coverage subtree at node 70; `checked70` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert70 : Certificate 307 249 2458 := .split ⟨226, of_decide_eq_true rfl⟩ cert71 cert102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked70 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168898502357493017375866965735918055046804894787270300648104525920 cert70 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168898502357493017375866965735918055046804894787270300648104525920 195555453728110664281770893927086972112540001767698671607059282555408188815369900117922414592 1015058798828191244510008685170960052196043927313814440749595382584949560225062545522784 ⟨226, of_decide_eq_true rfl⟩ cert71 cert102 (by decide +kernel) checked71 checked102
/-- The coverage subtree at node 103; `checked103` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert103 : Certificate 307 249 2458 := (.reject ⟨1358, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked103 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087306731262157859060740491376905952657240587465055106874822623232 1015058798828191244402168892074605315981414764797887548690396394805975295169476763320416 cert103 = true := by
  decide +kernel
/-- The coverage subtree at node 69; `checked69` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert69 : Certificate 307 249 2458 := .split ⟨202, of_decide_eq_true rfl⟩ cert70 cert103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked69 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074605315981414764797887548690396394805975295169476763320416 cert69 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074605315981414764797887548690396394805975295169476763320416 195555453728110664281770786087306731262157859060740491376905952657240587465055106874822623232 1015058798828191244402168898502357493017375866965735918055046804894787270300648104525920 ⟨202, of_decide_eq_true rfl⟩ cert70 cert103 (by decide +kernel) checked70 checked103
/-- The coverage subtree at node 104; `checked104` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert104 : Certificate 307 249 2458 := (.reject ⟨1182, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked104 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303516110805263101878961969976115431735387554932192215826432 1015058798828191244402168892074599185999251301242454115302287793569240820212988028911712 cert104 = true := by
  decide +kernel
/-- The coverage subtree at node 68; `checked68` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert68 : Certificate 307 249 2458 := .split ⟨182, of_decide_eq_true rfl⟩ cert69 cert104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked68 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599185999251301242454115302287793569240820212988028911712 cert68 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599185999251301242454115302287793569240820212988028911712 195555453728110664281770786087300303516110805263101878961969976115431735387554932192215826432 1015058798828191244402168892074605315981414764797887548690396394805975295169476763320416 ⟨182, of_decide_eq_true rfl⟩ cert69 cert104 (by decide +kernel) checked69 checked104
/-- The coverage subtree at node 105; `checked105` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert105 : Certificate 307 249 2458 := (.reject ⟨1135, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked105 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509981571388476636950830708293464849389986039540943421440 1015058798828191244402168892074599185250962462929031821182001159218503914149150566908000 cert105 = true := by
  decide +kernel
/-- The coverage subtree at node 67; `checked67` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert67 : Certificate 307 249 2458 := .split ⟨169, of_decide_eq_true rfl⟩ cert68 cert105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked67 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599185250962462929031821182001159218503914149150566908000 cert67 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599185250962462929031821182001159218503914149150566908000 195555453728110664281770786087300303509981571388476636950830708293464849389986039540943421440 1015058798828191244402168892074599185999251301242454115302287793569240820212988028911712 ⟨169, of_decide_eq_true rfl⟩ cert68 cert105 (by decide +kernel) checked68 checked105
/-- The coverage subtree at node 106; `checked106` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert106 : Certificate 307 249 2458 := (.reject ⟨1131, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked106 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509981197244057480239683648150147674021533007622212419584 1015058798828191244402168892074599184876818043772320674121857842043135461117231835906144 cert106 = true := by
  decide +kernel
/-- The coverage subtree at node 66; `checked66` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert66 : Certificate 307 249 2458 := .split ⟨168, of_decide_eq_true rfl⟩ cert67 cert106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked66 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184876818043772320674121857842043135461117231835906144 cert66 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184876818043772320674121857842043135461117231835906144 195555453728110664281770786087300303509981197244057480239683648150147674021533007622212419584 1015058798828191244402168892074599185250962462929031821182001159218503914149150566908000 ⟨168, of_decide_eq_true rfl⟩ cert67 cert106 (by decide +kernel) checked67 checked106
/-- The coverage subtree at node 107; `checked107` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert107 : Certificate 307 249 2458 := (.reject ⟨1127, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked107 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509981010171847901884110118078489086337306491662846918656 1015058798828191244402168892074599184689745834193965100591786183455451234601272470405216 cert107 = true := by
  decide +kernel
/-- The coverage subtree at node 65; `checked65` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert65 : Certificate 307 249 2458 := .split ⟨167, of_decide_eq_true rfl⟩ cert66 cert107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked65 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184689745834193965100591786183455451234601272470405216 cert65 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184689745834193965100591786183455451234601272470405216 195555453728110664281770786087300303509981010171847901884110118078489086337306491662846918656 1015058798828191244402168892074599184876818043772320674121857842043135461117231835906144 ⟨167, of_decide_eq_true rfl⟩ cert66 cert107 (by decide +kernel) checked66 checked107
/-- The coverage subtree at node 108; `checked108` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert108 : Certificate 307 249 2458 := (.reject ⟨1114, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked108 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980834791651422175759933636309160383344132950941761536 1015058798828191244402168892074599184678053821095317877246156704793720970444025010061408 cert108 = true := by
  decide +kernel
/-- The coverage subtree at node 64; `checked64` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert64 : Certificate 307 249 2458 := .split ⟨163, of_decide_eq_true rfl⟩ cert65 cert108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked64 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184678053821095317877246156704793720970444025010061408 cert64 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184678053821095317877246156704793720970444025010061408 195555453728110664281770786087300303509980834791651422175759933636309160383344132950941761536 1015058798828191244402168892074599184689745834193965100591786183455451234601272470405216 ⟨163, of_decide_eq_true rfl⟩ cert65 cert108 (by decide +kernel) checked65 checked108
/-- The coverage subtree at node 109; `checked109` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert109 : Certificate 307 249 2458 := (.reject ⟨1124, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked109 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980916635743112706323353042659792495193233683164168192 1015058798828191244402168892074599184584517716306140090481120875499878857186045327310944 cert109 = true := by
  decide +kernel
/-- The coverage subtree at node 63; `checked63` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert63 : Certificate 307 249 2458 := .split ⟨166, of_decide_eq_true rfl⟩ cert64 cert109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked63 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184584517716306140090481120875499878857186045327310944 cert63 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184584517716306140090481120875499878857186045327310944 195555453728110664281770786087300303509980916635743112706323353042659792495193233683164168192 1015058798828191244402168892074599184678053821095317877246156704793720970444025010061408 ⟨166, of_decide_eq_true rfl⟩ cert64 cert109 (by decide +kernel) checked64 checked109
/-- The coverage subtree at node 110; `checked110` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert110 : Certificate 307 249 2458 := (.reject ⟨1103, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked110 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980826022641598190342424414200164085646015015346503680 1015058798828191244402168892074599184581594713031478284644713505834446291146733462224992 cert110 = true := by
  decide +kernel
/-- The coverage subtree at node 62; `checked62` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert62 : Certificate 307 249 2458 := .split ⟨161, of_decide_eq_true rfl⟩ cert63 cert110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked62 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184581594713031478284644713505834446291146733462224992 cert62 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184581594713031478284644713505834446291146733462224992 195555453728110664281770786087300303509980826022641598190342424414200164085646015015346503680 1015058798828191244402168892074599184584517716306140090481120875499878857186045327310944 ⟨161, of_decide_eq_true rfl⟩ cert63 cert110 (by decide +kernel) checked63 checked110
/-- The coverage subtree at node 111; `checked111` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert111 : Certificate 307 249 2458 := (.reject ⟨1101, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked111 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980824561139960859439506210515331369362995359413960704 1015058798828191244402168892074599184580133211394147381726509821001730008127077529682016 cert111 = true := by
  decide +kernel
/-- The coverage subtree at node 61; `checked61` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert61 : Certificate 307 249 2458 := .split ⟨160, of_decide_eq_true rfl⟩ cert62 cert111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked61 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184580133211394147381726509821001730008127077529682016 cert61 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184580133211394147381726509821001730008127077529682016 195555453728110664281770786087300303509980824561139960859439506210515331369362995359413960704 1015058798828191244402168892074599184581594713031478284644713505834446291146733462224992 ⟨160, of_decide_eq_true rfl⟩ cert62 cert111 (by decide +kernel) checked62 checked111
/-- The coverage subtree at node 112; `checked112` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert112 : Certificate 307 249 2458 := (.reject ⟨1122, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked112 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980869867690718117429970524745145574136604693322792960 1015058798828191244402168892074599184533365158999558488343991906354808951498087688306784 cert112 = true := by
  decide +kernel
/-- The coverage subtree at node 60; `checked60` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert60 : Certificate 307 249 2458 := .split ⟨165, of_decide_eq_true rfl⟩ cert61 cert112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked60 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184533365158999558488343991906354808951498087688306784 cert60 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184533365158999558488343991906354808951498087688306784 195555453728110664281770786087300303509980869867690718117429970524745145574136604693322792960 1015058798828191244402168892074599184580133211394147381726509821001730008127077529682016 ⟨165, of_decide_eq_true rfl⟩ cert61 cert112 (by decide +kernel) checked61 checked112
/-- The coverage subtree at node 113; `checked113` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert113 : Certificate 307 249 2458 := (.reject ⟨1119, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked113 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980846483664520822983279265787822113608290198402105344 1015058798828191244402168892074599184509981132802264041652732949031348423183592767619168 cert113 = true := by
  decide +kernel
/-- The coverage subtree at node 59; `checked59` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert59 : Certificate 307 249 2458 := .split ⟨164, of_decide_eq_true rfl⟩ cert60 cert113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked59 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184509981132802264041652732949031348423183592767619168 cert59 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184509981132802264041652732949031348423183592767619168 195555453728110664281770786087300303509980846483664520822983279265787822113608290198402105344 1015058798828191244402168892074599184533365158999558488343991906354808951498087688306784 ⟨164, of_decide_eq_true rfl⟩ cert60 cert113 (by decide +kernel) checked60 checked113
/-- The coverage subtree at node 114; `checked114` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert114 : Certificate 307 249 2458 := (.reject ⟨1098, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked114 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823830389142193988047108672915011221485531447689216 1015058798828191244402168892074599184509250381983598590193631106614990281673764801347680 cert114 = true := by
  decide +kernel
/-- The coverage subtree at node 58; `checked58` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert58 : Certificate 307 249 2458 := .split ⟨159, of_decide_eq_true rfl⟩ cert59 cert114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked58 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184509250381983598590193631106614990281673764801347680 cert58 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184509250381983598590193631106614990281673764801347680 195555453728110664281770786087300303509980823830389142193988047108672915011221485531447689216 1015058798828191244402168892074599184509981132802264041652732949031348423183592767619168 ⟨159, of_decide_eq_true rfl⟩ cert59 cert114 (by decide +kernel) checked59 checked114
/-- The coverage subtree at node 115; `checked115` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert115 : Certificate 307 249 2458 := (.reject ⟨190, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked115 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975737841156096 1015058798828191244402168892074599184509250381983598590193631106614990281673730441609312 cert115 = true := by
  decide +kernel
/-- The coverage subtree at node 57; `checked57` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert57 : Certificate 307 249 2458 := .split ⟨35, of_decide_eq_true rfl⟩ cert58 cert115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked57 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184509250381983598590193631106614990281673730441609312 cert57 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184509250381983598590193631106614990281673730441609312 195555453728110664281770786087300303509980823099638323528536588006830498653079975737841156096 1015058798828191244402168892074599184509250381983598590193631106614990281673764801347680 ⟨35, of_decide_eq_true rfl⟩ cert58 cert115 (by decide +kernel) checked58 checked115
/-- The coverage subtree at node 116; `checked116` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert116 : Certificate 307 249 2458 := (.reject ⟨1007, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked116 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099727526509330710499396641526170569149505339392 1015058798828191244402168892074599184509250292780617796071138540472117191080284417687648 cert116 = true := by
  decide +kernel
/-- The coverage subtree at node 56; `checked56` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert56 : Certificate 307 249 2458 := .split ⟨146, of_decide_eq_true rfl⟩ cert57 cert116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked56 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184509250292780617796071138540472117191080284417687648 cert56 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184509250292780617796071138540472117191080284417687648 195555453728110664281770786087300303509980823099727526509330710499396641526170569149505339392 1015058798828191244402168892074599184509250381983598590193631106614990281673730441609312 ⟨146, of_decide_eq_true rfl⟩ cert57 cert116 (by decide +kernel) checked57 checked116
/-- The coverage subtree at node 117; `checked117` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert117 : Certificate 307 249 2458 := (.reject ⟨843, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked117 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528868895005776727621305927468551503872 1015058798828191244402168892074599184509250292780617463764139594243148965128519347601504 cert117 = true := by
  decide +kernel
/-- The coverage subtree at node 55; `checked55` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert55 : Certificate 307 249 2458 := .split ⟨118, of_decide_eq_true rfl⟩ cert56 cert117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked55 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184509250292780617463764139594243148965128519347601504 cert55 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184509250292780617463764139594243148965128519347601504 195555453728110664281770786087300303509980823099638323528868895005776727621305927468551503872 1015058798828191244402168892074599184509250292780617796071138540472117191080284417687648 ⟨118, of_decide_eq_true rfl⟩ cert56 cert117 (by decide +kernel) checked56 checked117
/-- The coverage subtree at node 118; `checked118` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert118 : Certificate 307 249 2458 := (.reject ⟨812, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked118 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528541780303689033480708506199810637824 1015058798828191244402168892074599184509250292780617458571842735708321336598023018381408 cert118 = true := by
  decide +kernel
/-- The coverage subtree at node 54; `checked54` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert54 : Certificate 307 249 2458 := .split ⟨112, of_decide_eq_true rfl⟩ cert55 cert118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked54 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184509250292780617458571842735708321336598023018381408 cert54 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184509250292780617458571842735708321336598023018381408 195555453728110664281770786087300303509980823099638323528541780303689033480708506199810637824 1015058798828191244402168892074599184509250292780617463764139594243148965128519347601504 ⟨112, of_decide_eq_true rfl⟩ cert55 cert118 (by decide +kernel) checked55 checked118
/-- The coverage subtree at node 119; `checked119` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert119 : Certificate 307 249 2458 := (.reject ⟨815, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked119 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528546972600547568308337036696139857920 1015058798828191244402168892074599184509250292780617448187249018638666079537030359941216 cert119 = true := by
  decide +kernel
/-- The coverage subtree at node 53; `checked53` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert53 : Certificate 307 249 2458 := .split ⟨113, of_decide_eq_true rfl⟩ cert54 cert119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked53 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184509250292780617448187249018638666079537030359941216 cert53 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184509250292780617448187249018638666079537030359941216 195555453728110664281770786087300303509980823099638323528546972600547568308337036696139857920 1015058798828191244402168892074599184509250292780617458571842735708321336598023018381408 ⟨113, of_decide_eq_true rfl⟩ cert54 cert119 (by decide +kernel) checked54 checked119
/-- The coverage subtree at node 120; `checked120` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert120 : Certificate 307 249 2458 := (.reject ⟨802, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked120 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528537237043937815506533542015522570240 1015058798828191244402168892074599184509250292780617447538211911321812625970718318788704 cert120 = true := by
  decide +kernel
/-- The coverage subtree at node 52; `checked52` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert52 : Certificate 307 249 2458 := .split ⟨109, of_decide_eq_true rfl⟩ cert53 cert120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked52 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184509250292780617447538211911321812625970718318788704 cert52 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184509250292780617447538211911321812625970718318788704 195555453728110664281770786087300303509980823099638323528537237043937815506533542015522570240 1015058798828191244402168892074599184509250292780617448187249018638666079537030359941216 ⟨109, of_decide_eq_true rfl⟩ cert53 cert120 (by decide +kernel) checked53 checked120
/-- The coverage subtree at node 121; `checked121` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert121 : Certificate 307 249 2458 := (.reject ⟨693, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked121 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588009306378731650736253279666176 1015058798828191244402168892074599184509250292780617447538209435441734055210168520540256 cert121 = true := by
  decide +kernel
/-- The coverage subtree at node 51; `checked51` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert51 : Certificate 307 249 2458 := .split ⟨91, of_decide_eq_true rfl⟩ cert52 cert121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked51 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184509250292780617447538209435441734055210168520540256 cert51 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184509250292780617447538209435441734055210168520540256 195555453728110664281770786087300303509980823099638323528536588009306378731650736253279666176 1015058798828191244402168892074599184509250292780617447538211911321812625970718318788704 ⟨91, of_decide_eq_true rfl⟩ cert52 cert121 (by decide +kernel) checked52 checked121
/-- The coverage subtree at node 122; `checked122` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert122 : Certificate 307 249 2458 := (.reject ⟨194, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked122 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975840920371200 1015058798828191244402168892074599184509250292780617447538209435441734055210031081586784 cert122 = true := by
  decide +kernel
/-- The coverage subtree at node 50; `checked50` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert50 : Certificate 307 249 2458 := .split ⟨37, of_decide_eq_true rfl⟩ cert51 cert122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked50 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184509250292780617447538209435441734055210031081586784 cert50 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015058798828191244402168892074599184509250292780617447538209435441734055210031081586784 195555453728110664281770786087300303509980823099638323528536588006830498653079975840920371200 1015058798828191244402168892074599184509250292780617447538209435441734055210168520540256 ⟨37, of_decide_eq_true rfl⟩ cert51 cert122 (by decide +kernel) checked51 checked122
/-- The coverage subtree at node 133; `checked133` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert133 : Certificate 307 249 2458 := (.reject ⟨973, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked133 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491773440 1015057850259396212307895982181089993337909158880525776115668189351132953027943311147232 cert133 = true := by
  decide +kernel
/-- The coverage subtree at node 135; `checked135` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert135 : Certificate 307 249 2458 := (.reject ⟨106, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked135 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061492035584 1015057850259396212307895982181089993337909158880525776115668189351132953027943311409376 cert135 = true := by
  decide +kernel
/-- The coverage subtree at node 140; `checked140` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert140 : Certificate 307 249 2458 := (.reject ⟨1262, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked140 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061492559872 1015057850259396212307895982181096123325918628985282987330091003033216673038938310509024 cert140 = true := by
  decide +kernel
/-- The coverage subtree at node 148; `checked148` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert148 : Certificate 307 249 2458 := (.reject ⟨1731, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked148 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311243083669006914849665385775944027602944 1015057850375188301545212436321692234032040899094449674716522422285663958703208805761504 cert148 = true := by
  decide +kernel
/-- The coverage subtree at node 150; `checked150` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert150 : Certificate 307 249 2458 := (.reject ⟨583, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked150 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311243083669006915151896840679601321279488 1015058324659585817592348891268446829617711466088306865180272727601696600211730517262816 cert150 = true := by
  decide +kernel
/-- The coverage subtree at node 159; `checked159` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert159 : Certificate 307 249 2458 := (.reject ⟨1732, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked159 : Certificate.checkMask projection candidates clauses 195555453729533517474318927496665143773767580111339305100274132757220770160937091780326457344 1015057850375188301546179993001397103184828020973793396813457224850433829791033416810992 cert159 = true := by
  decide +kernel
/-- The coverage subtree at node 167; `checked167` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert167 : Certificate 307 249 2458 := (.reject ⟨1733, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked167 : Certificate.checkMask projection candidates clauses 195555453729533517474318927503247162003052404279959181830503534777151713623471411233720893440 1015058087517387169997683206389018405646702621303824612198448750611210580876430361559536 cert167 = true := by
  decide +kernel
/-- The coverage subtree at node 194; `checked194` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert194 : Certificate 307 249 2458 := (.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨189, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1265, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨258, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨66, of_decide_eq_true rfl⟩)
(.accept ⟨71, of_decide_eq_true rfl⟩))
(.reject ⟨1001, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨126, of_decide_eq_true rfl⟩)
(.accept ⟨130, of_decide_eq_true rfl⟩)))
(.reject ⟨1091, of_decide_eq_true rfl⟩))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨459, of_decide_eq_true rfl⟩))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨67, of_decide_eq_true rfl⟩)
(.accept ⟨72, of_decide_eq_true rfl⟩))
(.reject ⟨1001, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨127, of_decide_eq_true rfl⟩)
(.accept ⟨131, of_decide_eq_true rfl⟩)))
(.reject ⟨1880, of_decide_eq_true rfl⟩))
(.reject ⟨1136, of_decide_eq_true rfl⟩))
(.reject ⟨1396, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩)))
(.reject ⟨1711, of_decide_eq_true rfl⟩))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1548, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1549, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨1002, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1550, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨68, of_decide_eq_true rfl⟩)
(.accept ⟨73, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨1136, of_decide_eq_true rfl⟩))
(.reject ⟨1396, of_decide_eq_true rfl⟩))
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨798, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨69, of_decide_eq_true rfl⟩)
(.accept ⟨74, of_decide_eq_true rfl⟩))))
(.reject ⟨1880, of_decide_eq_true rfl⟩))
(.reject ⟨1001, of_decide_eq_true rfl⟩))
(.reject ⟨1554, of_decide_eq_true rfl⟩)))))
(.reject ⟨357, of_decide_eq_true rfl⟩))))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨1063, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨1064, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨1863, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨76, of_decide_eq_true rfl⟩)
(.accept ⟨81, of_decide_eq_true rfl⟩))
(.reject ⟨1001, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨134, of_decide_eq_true rfl⟩)
(.accept ⟨138, of_decide_eq_true rfl⟩)))
(.reject ⟨1091, of_decide_eq_true rfl⟩))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨459, of_decide_eq_true rfl⟩))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.accept ⟨77, of_decide_eq_true rfl⟩)
(.accept ⟨135, of_decide_eq_true rfl⟩))
(.reject ⟨643, of_decide_eq_true rfl⟩))
(.split ⟨302, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨164, of_decide_eq_true rfl⟩
(.split ⟨246, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨222, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.accept ⟨82, of_decide_eq_true rfl⟩)
(.accept ⟨139, of_decide_eq_true rfl⟩))
(.reject ⟨1776, of_decide_eq_true rfl⟩))
(.reject ⟨714, of_decide_eq_true rfl⟩))
(.reject ⟨1483, of_decide_eq_true rfl⟩))
(.reject ⟨591, of_decide_eq_true rfl⟩))
(.reject ⟨717, of_decide_eq_true rfl⟩))
(.reject ⟨1624, of_decide_eq_true rfl⟩))
(.reject ⟨1118, of_decide_eq_true rfl⟩))
(.reject ⟨1387, of_decide_eq_true rfl⟩)))
(.reject ⟨654, of_decide_eq_true rfl⟩))
(.reject ⟨634, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨1748, of_decide_eq_true rfl⟩)))
(.reject ⟨1880, of_decide_eq_true rfl⟩))
(.reject ⟨1136, of_decide_eq_true rfl⟩))
(.reject ⟨1396, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩)))
(.reject ⟨1711, of_decide_eq_true rfl⟩))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1548, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1549, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1550, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨78, of_decide_eq_true rfl⟩)
(.accept ⟨79, of_decide_eq_true rfl⟩))
(.reject ⟨643, of_decide_eq_true rfl⟩))
(.split ⟨302, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨164, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨246, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨222, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨83, of_decide_eq_true rfl⟩)
(.accept ⟨84, of_decide_eq_true rfl⟩))
(.reject ⟨1776, of_decide_eq_true rfl⟩))
(.reject ⟨714, of_decide_eq_true rfl⟩))
(.reject ⟨1483, of_decide_eq_true rfl⟩))
(.reject ⟨591, of_decide_eq_true rfl⟩))
(.reject ⟨717, of_decide_eq_true rfl⟩))
(.reject ⟨1624, of_decide_eq_true rfl⟩))
(.reject ⟨1135, of_decide_eq_true rfl⟩))
(.reject ⟨1118, of_decide_eq_true rfl⟩))
(.reject ⟨1387, of_decide_eq_true rfl⟩)))
(.reject ⟨654, of_decide_eq_true rfl⟩))
(.reject ⟨634, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨1748, of_decide_eq_true rfl⟩)))
(.reject ⟨1880, of_decide_eq_true rfl⟩))
(.reject ⟨1001, of_decide_eq_true rfl⟩))
(.reject ⟨1554, of_decide_eq_true rfl⟩))))
(.reject ⟨357, of_decide_eq_true rfl⟩)))))
(.reject ⟨1233, of_decide_eq_true rfl⟩)))))
(.reject ⟨1662, of_decide_eq_true rfl⟩))
(.reject ⟨1014, of_decide_eq_true rfl⟩))
(.reject ⟨996, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨1009, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨1010, of_decide_eq_true rfl⟩)
(.split ⟨302, of_decide_eq_true rfl⟩
(.reject ⟨1011, of_decide_eq_true rfl⟩)
(.split ⟨292, of_decide_eq_true rfl⟩
(.reject ⟨1013, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.accept ⟨174, of_decide_eq_true rfl⟩)
(.accept ⟨192, of_decide_eq_true rfl⟩))
(.reject ⟨1091, of_decide_eq_true rfl⟩))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨459, of_decide_eq_true rfl⟩))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.accept ⟨175, of_decide_eq_true rfl⟩)
(.accept ⟨193, of_decide_eq_true rfl⟩))
(.reject ⟨1880, of_decide_eq_true rfl⟩))
(.reject ⟨1136, of_decide_eq_true rfl⟩))
(.reject ⟨1396, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩)))
(.reject ⟨1711, of_decide_eq_true rfl⟩))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1548, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1549, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨1002, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨1004, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨190, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1550, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨1553, of_decide_eq_true rfl⟩)
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.accept ⟨178, of_decide_eq_true rfl⟩)
(.accept ⟨196, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨1136, of_decide_eq_true rfl⟩))
(.reject ⟨1396, of_decide_eq_true rfl⟩))
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨798, of_decide_eq_true rfl⟩)
(.split ⟨148, of_decide_eq_true rfl⟩
(.accept ⟨179, of_decide_eq_true rfl⟩)
(.accept ⟨197, of_decide_eq_true rfl⟩))))
(.reject ⟨1880, of_decide_eq_true rfl⟩))))))))
(.reject ⟨357, of_decide_eq_true rfl⟩))))
(.reject ⟨1884, of_decide_eq_true rfl⟩))
(.reject ⟨1748, of_decide_eq_true rfl⟩))))))
(.reject ⟨1008, of_decide_eq_true rfl⟩))))
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨1264, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨61, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1561, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨195, of_decide_eq_true rfl⟩
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨150, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨173, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨227, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨1562, of_decide_eq_true rfl⟩)
(.split ⟨222, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1780, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1781, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1782, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1783, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1785, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨104, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨105, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨299, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨258, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨128, of_decide_eq_true rfl⟩)
(.accept ⟨132, of_decide_eq_true rfl⟩))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨129, of_decide_eq_true rfl⟩)
(.accept ⟨133, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩)))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨1063, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨1064, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨1863, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨136, of_decide_eq_true rfl⟩)
(.accept ⟨137, of_decide_eq_true rfl⟩))
(.reject ⟨643, of_decide_eq_true rfl⟩))
(.split ⟨302, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨164, of_decide_eq_true rfl⟩
(.split ⟨246, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨140, of_decide_eq_true rfl⟩)
(.accept ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨1776, of_decide_eq_true rfl⟩))
(.reject ⟨591, of_decide_eq_true rfl⟩))
(.reject ⟨717, of_decide_eq_true rfl⟩))
(.reject ⟨1624, of_decide_eq_true rfl⟩))
(.reject ⟨1118, of_decide_eq_true rfl⟩))
(.reject ⟨1387, of_decide_eq_true rfl⟩)))
(.reject ⟨654, of_decide_eq_true rfl⟩))
(.reject ⟨634, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨1748, of_decide_eq_true rfl⟩))))
(.reject ⟨1233, of_decide_eq_true rfl⟩)))))
(.reject ⟨1662, of_decide_eq_true rfl⟩))
(.reject ⟨1014, of_decide_eq_true rfl⟩))
(.reject ⟨996, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨1009, of_decide_eq_true rfl⟩)
(.split ⟨302, of_decide_eq_true rfl⟩
(.reject ⟨1011, of_decide_eq_true rfl⟩)
(.split ⟨292, of_decide_eq_true rfl⟩
(.reject ⟨1013, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.accept ⟨176, of_decide_eq_true rfl⟩)
(.accept ⟨194, of_decide_eq_true rfl⟩))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.accept ⟨177, of_decide_eq_true rfl⟩)
(.accept ⟨195, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩)))
(.reject ⟨1884, of_decide_eq_true rfl⟩))
(.reject ⟨1748, of_decide_eq_true rfl⟩)))))
(.reject ⟨1008, of_decide_eq_true rfl⟩)))
(.reject ⟨1883, of_decide_eq_true rfl⟩))
(.reject ⟨1876, of_decide_eq_true rfl⟩))
(.reject ⟨1874, of_decide_eq_true rfl⟩))
(.reject ⟨1711, of_decide_eq_true rfl⟩))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1854, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1779, of_decide_eq_true rfl⟩))
(.reject ⟨1231, of_decide_eq_true rfl⟩))
(.reject ⟨1610, of_decide_eq_true rfl⟩))
(.reject ⟨1596, of_decide_eq_true rfl⟩))
(.reject ⟨1599, of_decide_eq_true rfl⟩))
(.reject ⟨714, of_decide_eq_true rfl⟩))
(.reject ⟨1565, of_decide_eq_true rfl⟩)))
(.reject ⟨1515, of_decide_eq_true rfl⟩))
(.reject ⟨5, of_decide_eq_true rfl⟩))
(.reject ⟨1402, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨1345, of_decide_eq_true rfl⟩))
(.reject ⟨1148, of_decide_eq_true rfl⟩))
(.reject ⟨1097, of_decide_eq_true rfl⟩))
(.reject ⟨1086, of_decide_eq_true rfl⟩))
(.reject ⟨1057, of_decide_eq_true rfl⟩))
(.reject ⟨1020, of_decide_eq_true rfl⟩))
(.reject ⟨1015, of_decide_eq_true rfl⟩))
(.reject ⟨1140, of_decide_eq_true rfl⟩))
(.reject ⟨1293, of_decide_eq_true rfl⟩))
(.reject ⟨1229, of_decide_eq_true rfl⟩))))))))
(.reject ⟨1094, of_decide_eq_true rfl⟩))
(.reject ⟨692, of_decide_eq_true rfl⟩))
(.reject ⟨87, of_decide_eq_true rfl⟩))
(.reject ⟨1560, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨458, of_decide_eq_true rfl⟩))
(.reject ⟨1559, of_decide_eq_true rfl⟩))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨471, of_decide_eq_true rfl⟩))
(.reject ⟨1558, of_decide_eq_true rfl⟩))
(.reject ⟨1550, of_decide_eq_true rfl⟩))
(.reject ⟨1136, of_decide_eq_true rfl⟩))
(.reject ⟨798, of_decide_eq_true rfl⟩))
(.reject ⟨1397, of_decide_eq_true rfl⟩))
(.reject ⟨1384, of_decide_eq_true rfl⟩)))
(.reject ⟨1736, of_decide_eq_true rfl⟩))
(.reject ⟨1555, of_decide_eq_true rfl⟩))
(.reject ⟨1277, of_decide_eq_true rfl⟩))
(.split ⟨112, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨502, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨503, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨504, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨262, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨515, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨1022, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨190, of_decide_eq_true rfl⟩
(.split ⟨191, of_decide_eq_true rfl⟩
(.split ⟨192, of_decide_eq_true rfl⟩
(.split ⟨177, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨221, of_decide_eq_true rfl⟩
(.split ⟨237, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨175, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨176, of_decide_eq_true rfl⟩
(.split ⟨174, of_decide_eq_true rfl⟩
(.split ⟨250, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.split ⟨252, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨260, of_decide_eq_true rfl⟩
(.split ⟨264, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1265, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨258, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨86, of_decide_eq_true rfl⟩)
(.accept ⟨91, of_decide_eq_true rfl⟩))
(.reject ⟨1001, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨142, of_decide_eq_true rfl⟩)
(.accept ⟨146, of_decide_eq_true rfl⟩)))
(.reject ⟨1091, of_decide_eq_true rfl⟩))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨87, of_decide_eq_true rfl⟩)
(.accept ⟨92, of_decide_eq_true rfl⟩))
(.reject ⟨1001, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨143, of_decide_eq_true rfl⟩)
(.accept ⟨147, of_decide_eq_true rfl⟩)))
(.reject ⟨1880, of_decide_eq_true rfl⟩))
(.reject ⟨1136, of_decide_eq_true rfl⟩))
(.reject ⟨1396, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩)))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨1063, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨1064, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨1863, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨96, of_decide_eq_true rfl⟩)
(.accept ⟨101, of_decide_eq_true rfl⟩))
(.reject ⟨1001, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨150, of_decide_eq_true rfl⟩)
(.accept ⟨154, of_decide_eq_true rfl⟩)))
(.reject ⟨1091, of_decide_eq_true rfl⟩))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨97, of_decide_eq_true rfl⟩)
(.accept ⟨102, of_decide_eq_true rfl⟩))
(.reject ⟨1001, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨151, of_decide_eq_true rfl⟩)
(.accept ⟨155, of_decide_eq_true rfl⟩)))
(.reject ⟨1880, of_decide_eq_true rfl⟩))
(.reject ⟨1136, of_decide_eq_true rfl⟩))
(.reject ⟨1396, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩))))
(.reject ⟨1233, of_decide_eq_true rfl⟩)))))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1547, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1548, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1549, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨1002, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1550, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨88, of_decide_eq_true rfl⟩)
(.accept ⟨93, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨1136, of_decide_eq_true rfl⟩))
(.reject ⟨1396, of_decide_eq_true rfl⟩))
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨798, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨89, of_decide_eq_true rfl⟩)
(.accept ⟨94, of_decide_eq_true rfl⟩))))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨1063, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨1064, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨98, of_decide_eq_true rfl⟩)
(.accept ⟨103, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨1136, of_decide_eq_true rfl⟩))
(.reject ⟨1396, of_decide_eq_true rfl⟩))
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨798, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨99, of_decide_eq_true rfl⟩)
(.accept ⟨104, of_decide_eq_true rfl⟩))))
(.reject ⟨1233, of_decide_eq_true rfl⟩)))))
(.reject ⟨1880, of_decide_eq_true rfl⟩))
(.reject ⟨1001, of_decide_eq_true rfl⟩))
(.reject ⟨1554, of_decide_eq_true rfl⟩)))))
(.reject ⟨357, of_decide_eq_true rfl⟩)))))
(.reject ⟨1662, of_decide_eq_true rfl⟩))
(.reject ⟨1014, of_decide_eq_true rfl⟩))
(.reject ⟨996, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨1009, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨1010, of_decide_eq_true rfl⟩)
(.split ⟨302, of_decide_eq_true rfl⟩
(.reject ⟨1011, of_decide_eq_true rfl⟩)
(.split ⟨292, of_decide_eq_true rfl⟩
(.reject ⟨1013, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.accept ⟨180, of_decide_eq_true rfl⟩)
(.accept ⟨200, of_decide_eq_true rfl⟩))
(.reject ⟨1091, of_decide_eq_true rfl⟩))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.accept ⟨181, of_decide_eq_true rfl⟩)
(.accept ⟨201, of_decide_eq_true rfl⟩))
(.reject ⟨1880, of_decide_eq_true rfl⟩))
(.reject ⟨1136, of_decide_eq_true rfl⟩))
(.reject ⟨1396, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩)))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1547, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1548, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1549, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨1002, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨1004, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨190, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1550, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨1553, of_decide_eq_true rfl⟩)
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.accept ⟨184, of_decide_eq_true rfl⟩)
(.accept ⟨204, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨1136, of_decide_eq_true rfl⟩))
(.reject ⟨1396, of_decide_eq_true rfl⟩))
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨798, of_decide_eq_true rfl⟩)
(.split ⟨148, of_decide_eq_true rfl⟩
(.accept ⟨185, of_decide_eq_true rfl⟩)
(.accept ⟨205, of_decide_eq_true rfl⟩))))
(.reject ⟨1880, of_decide_eq_true rfl⟩))))))))
(.reject ⟨357, of_decide_eq_true rfl⟩)))))
(.reject ⟨1884, of_decide_eq_true rfl⟩))
(.reject ⟨1748, of_decide_eq_true rfl⟩))))))
(.reject ⟨1008, of_decide_eq_true rfl⟩))))
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨1264, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨61, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1561, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨195, of_decide_eq_true rfl⟩
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨150, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨173, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨227, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨1562, of_decide_eq_true rfl⟩)
(.split ⟨222, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1780, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1781, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1782, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1783, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1785, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨104, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨105, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨299, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨258, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨144, of_decide_eq_true rfl⟩)
(.accept ⟨148, of_decide_eq_true rfl⟩))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨145, of_decide_eq_true rfl⟩)
(.accept ⟨149, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩)))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨1063, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨1064, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨1863, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨152, of_decide_eq_true rfl⟩)
(.accept ⟨156, of_decide_eq_true rfl⟩))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨153, of_decide_eq_true rfl⟩)
(.accept ⟨157, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩))))
(.reject ⟨1233, of_decide_eq_true rfl⟩)))))
(.reject ⟨1662, of_decide_eq_true rfl⟩))
(.reject ⟨1014, of_decide_eq_true rfl⟩))
(.reject ⟨996, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨1009, of_decide_eq_true rfl⟩)
(.split ⟨302, of_decide_eq_true rfl⟩
(.reject ⟨1011, of_decide_eq_true rfl⟩)
(.split ⟨292, of_decide_eq_true rfl⟩
(.reject ⟨1013, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.accept ⟨182, of_decide_eq_true rfl⟩)
(.accept ⟨202, of_decide_eq_true rfl⟩))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.accept ⟨183, of_decide_eq_true rfl⟩)
(.accept ⟨203, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩)))
(.reject ⟨1884, of_decide_eq_true rfl⟩))
(.reject ⟨1748, of_decide_eq_true rfl⟩)))))
(.reject ⟨1008, of_decide_eq_true rfl⟩)))
(.reject ⟨1883, of_decide_eq_true rfl⟩))
(.reject ⟨1876, of_decide_eq_true rfl⟩))
(.reject ⟨1874, of_decide_eq_true rfl⟩))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1854, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1779, of_decide_eq_true rfl⟩))
(.reject ⟨1231, of_decide_eq_true rfl⟩))
(.reject ⟨1610, of_decide_eq_true rfl⟩))
(.reject ⟨1565, of_decide_eq_true rfl⟩)))
(.reject ⟨1515, of_decide_eq_true rfl⟩))
(.reject ⟨5, of_decide_eq_true rfl⟩))
(.reject ⟨1402, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨1345, of_decide_eq_true rfl⟩))
(.reject ⟨1148, of_decide_eq_true rfl⟩))
(.reject ⟨1097, of_decide_eq_true rfl⟩))
(.reject ⟨1086, of_decide_eq_true rfl⟩))
(.reject ⟨1057, of_decide_eq_true rfl⟩))
(.reject ⟨1020, of_decide_eq_true rfl⟩))
(.reject ⟨1015, of_decide_eq_true rfl⟩))
(.reject ⟨1140, of_decide_eq_true rfl⟩))
(.reject ⟨1293, of_decide_eq_true rfl⟩))
(.reject ⟨1229, of_decide_eq_true rfl⟩)))
(.reject ⟨1556, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1094, of_decide_eq_true rfl⟩))
(.reject ⟨692, of_decide_eq_true rfl⟩))
(.reject ⟨87, of_decide_eq_true rfl⟩))
(.reject ⟨1560, of_decide_eq_true rfl⟩))
(.reject ⟨1558, of_decide_eq_true rfl⟩))
(.reject ⟨1550, of_decide_eq_true rfl⟩))
(.reject ⟨1136, of_decide_eq_true rfl⟩))
(.reject ⟨798, of_decide_eq_true rfl⟩))
(.reject ⟨1397, of_decide_eq_true rfl⟩))
(.reject ⟨1384, of_decide_eq_true rfl⟩)))
(.reject ⟨1832, of_decide_eq_true rfl⟩))
(.reject ⟨1710, of_decide_eq_true rfl⟩))
(.reject ⟨1677, of_decide_eq_true rfl⟩))
(.reject ⟨1666, of_decide_eq_true rfl⟩))
(.reject ⟨1645, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨1643, of_decide_eq_true rfl⟩))
(.reject ⟨1641, of_decide_eq_true rfl⟩))
(.reject ⟨1639, of_decide_eq_true rfl⟩))
(.reject ⟨1150, of_decide_eq_true rfl⟩))
(.reject ⟨1156, of_decide_eq_true rfl⟩))
(.reject ⟨1601, of_decide_eq_true rfl⟩))
(.reject ⟨1596, of_decide_eq_true rfl⟩))
(.reject ⟨1591, of_decide_eq_true rfl⟩))
(.reject ⟨1152, of_decide_eq_true rfl⟩))
(.reject ⟨983, of_decide_eq_true rfl⟩))
(.reject ⟨877, of_decide_eq_true rfl⟩))
(.reject ⟨1574, of_decide_eq_true rfl⟩))
(.reject ⟨1460, of_decide_eq_true rfl⟩))
(.reject ⟨901, of_decide_eq_true rfl⟩))
(.reject ⟨1323, of_decide_eq_true rfl⟩))
(.reject ⟨1321, of_decide_eq_true rfl⟩))
(.reject ⟨1158, of_decide_eq_true rfl⟩))
(.reject ⟨1281, of_decide_eq_true rfl⟩))
(.reject ⟨1279, of_decide_eq_true rfl⟩))
(.reject ⟨1278, of_decide_eq_true rfl⟩))
(.reject ⟨1163, of_decide_eq_true rfl⟩))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨994, of_decide_eq_true rfl⟩))
(.reject ⟨981, of_decide_eq_true rfl⟩))
(.reject ⟨979, of_decide_eq_true rfl⟩))
(.reject ⟨510, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨458, of_decide_eq_true rfl⟩))
(.reject ⟨894, of_decide_eq_true rfl⟩))
(.reject ⟨712, of_decide_eq_true rfl⟩))
(.reject ⟨653, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨1023, of_decide_eq_true rfl⟩))
(.reject ⟨193, of_decide_eq_true rfl⟩))))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨505, of_decide_eq_true rfl⟩)))))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨483, of_decide_eq_true rfl⟩))
(.reject ⟨501, of_decide_eq_true rfl⟩)))
(.reject ⟨1629, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩))
(.reject ⟨1201, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked194 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561085104624122604848500676350401847927353541811512222121334274900915217580528 cert194 = true := by
  decide +kernel
/-- The coverage subtree at node 195; `checked195` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert195 : Certificate 307 249 2458 := (.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨220, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨221, of_decide_eq_true rfl⟩)
(.split ⟨172, of_decide_eq_true rfl⟩
(.reject ⟨222, of_decide_eq_true rfl⟩)
(.split ⟨189, of_decide_eq_true rfl⟩
(.reject ⟨223, of_decide_eq_true rfl⟩)
(.split ⟨199, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨237, of_decide_eq_true rfl⟩
(.reject ⟨225, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨226, of_decide_eq_true rfl⟩)
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨502, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨503, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨504, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨515, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨983, of_decide_eq_true rfl⟩)
(.split ⟨175, of_decide_eq_true rfl⟩
(.reject ⟨876, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨984, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨1022, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨180, of_decide_eq_true rfl⟩
(.reject ⟨1024, of_decide_eq_true rfl⟩)
(.split ⟨198, of_decide_eq_true rfl⟩
(.reject ⟨1027, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨1028, of_decide_eq_true rfl⟩)
(.split ⟨260, of_decide_eq_true rfl⟩
(.reject ⟨1029, of_decide_eq_true rfl⟩)
(.split ⟨174, of_decide_eq_true rfl⟩
(.reject ⟨1153, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.reject ⟨1150, of_decide_eq_true rfl⟩)
(.split ⟨250, of_decide_eq_true rfl⟩
(.reject ⟨1151, of_decide_eq_true rfl⟩)
(.split ⟨251, of_decide_eq_true rfl⟩
(.reject ⟨1154, of_decide_eq_true rfl⟩)
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨1155, of_decide_eq_true rfl⟩)
(.split ⟨252, of_decide_eq_true rfl⟩
(.reject ⟨0, of_decide_eq_true rfl⟩)
(.split ⟨243, of_decide_eq_true rfl⟩
(.reject ⟨1156, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.reject ⟨1165, of_decide_eq_true rfl⟩)
(.split ⟨262, of_decide_eq_true rfl⟩
(.reject ⟨1166, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.reject ⟨1589, of_decide_eq_true rfl⟩)
(.split ⟨191, of_decide_eq_true rfl⟩
(.reject ⟨1601, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨1279, of_decide_eq_true rfl⟩)
(.split ⟨190, of_decide_eq_true rfl⟩
(.reject ⟨1280, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨1639, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨981, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨1641, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1265, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨258, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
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
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨106, of_decide_eq_true rfl⟩)
(.accept ⟨111, of_decide_eq_true rfl⟩))
(.reject ⟨1001, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨158, of_decide_eq_true rfl⟩)
(.accept ⟨162, of_decide_eq_true rfl⟩)))
(.reject ⟨1596, of_decide_eq_true rfl⟩))
(.reject ⟨1091, of_decide_eq_true rfl⟩))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨510, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨459, of_decide_eq_true rfl⟩))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨107, of_decide_eq_true rfl⟩)
(.accept ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨1001, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨159, of_decide_eq_true rfl⟩)
(.accept ⟨163, of_decide_eq_true rfl⟩)))
(.reject ⟨1880, of_decide_eq_true rfl⟩))
(.reject ⟨1136, of_decide_eq_true rfl⟩))
(.reject ⟨1396, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩)))
(.reject ⟨1628, of_decide_eq_true rfl⟩))
(.reject ⟨1199, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨1063, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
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
(.reject ⟨1596, of_decide_eq_true rfl⟩))
(.reject ⟨1091, of_decide_eq_true rfl⟩))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨510, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨459, of_decide_eq_true rfl⟩))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.accept ⟨117, of_decide_eq_true rfl⟩)
(.accept ⟨167, of_decide_eq_true rfl⟩))
(.reject ⟨1880, of_decide_eq_true rfl⟩))
(.reject ⟨1136, of_decide_eq_true rfl⟩))
(.reject ⟨1396, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩)))
(.reject ⟨1627, of_decide_eq_true rfl⟩))
(.reject ⟨1198, of_decide_eq_true rfl⟩))
(.reject ⟨643, of_decide_eq_true rfl⟩))
(.split ⟨302, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨164, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨246, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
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
(.reject ⟨1596, of_decide_eq_true rfl⟩))
(.reject ⟨1091, of_decide_eq_true rfl⟩))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨510, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨459, of_decide_eq_true rfl⟩))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.accept ⟨122, of_decide_eq_true rfl⟩)
(.accept ⟨171, of_decide_eq_true rfl⟩))
(.reject ⟨1880, of_decide_eq_true rfl⟩))
(.reject ⟨1396, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩)))
(.reject ⟨244, of_decide_eq_true rfl⟩))
(.reject ⟨1776, of_decide_eq_true rfl⟩))
(.reject ⟨1631, of_decide_eq_true rfl⟩))
(.reject ⟨714, of_decide_eq_true rfl⟩))
(.reject ⟨1483, of_decide_eq_true rfl⟩))
(.reject ⟨591, of_decide_eq_true rfl⟩))
(.reject ⟨717, of_decide_eq_true rfl⟩))
(.reject ⟨1624, of_decide_eq_true rfl⟩))
(.reject ⟨1135, of_decide_eq_true rfl⟩))
(.reject ⟨1118, of_decide_eq_true rfl⟩))
(.reject ⟨1387, of_decide_eq_true rfl⟩)))
(.reject ⟨654, of_decide_eq_true rfl⟩))
(.reject ⟨634, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨1748, of_decide_eq_true rfl⟩)))))
(.reject ⟨1711, of_decide_eq_true rfl⟩))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨847, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1547, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1548, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1549, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1550, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨108, of_decide_eq_true rfl⟩)
(.accept ⟨113, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨1136, of_decide_eq_true rfl⟩))
(.reject ⟨1396, of_decide_eq_true rfl⟩))
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨798, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨109, of_decide_eq_true rfl⟩)
(.accept ⟨114, of_decide_eq_true rfl⟩))))
(.reject ⟨1628, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩))
(.reject ⟨1199, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨1063, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨118, of_decide_eq_true rfl⟩)
(.accept ⟨119, of_decide_eq_true rfl⟩))
(.reject ⟨1627, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩))
(.reject ⟨1198, of_decide_eq_true rfl⟩))
(.reject ⟨643, of_decide_eq_true rfl⟩))
(.split ⟨302, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨164, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨246, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨222, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨123, of_decide_eq_true rfl⟩)
(.accept ⟨124, of_decide_eq_true rfl⟩))
(.reject ⟨244, of_decide_eq_true rfl⟩))
(.reject ⟨1776, of_decide_eq_true rfl⟩))
(.reject ⟨1631, of_decide_eq_true rfl⟩))
(.reject ⟨714, of_decide_eq_true rfl⟩))
(.reject ⟨1483, of_decide_eq_true rfl⟩))
(.reject ⟨591, of_decide_eq_true rfl⟩))
(.reject ⟨717, of_decide_eq_true rfl⟩))
(.reject ⟨1624, of_decide_eq_true rfl⟩))
(.reject ⟨1135, of_decide_eq_true rfl⟩))
(.reject ⟨1118, of_decide_eq_true rfl⟩))
(.reject ⟨1387, of_decide_eq_true rfl⟩)))
(.reject ⟨654, of_decide_eq_true rfl⟩))
(.reject ⟨634, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨1748, of_decide_eq_true rfl⟩)))))
(.reject ⟨1880, of_decide_eq_true rfl⟩))
(.reject ⟨1001, of_decide_eq_true rfl⟩))
(.reject ⟨1554, of_decide_eq_true rfl⟩))))
(.reject ⟨357, of_decide_eq_true rfl⟩)))))
(.reject ⟨1662, of_decide_eq_true rfl⟩))
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨227, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨1009, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨1010, of_decide_eq_true rfl⟩)
(.split ⟨302, of_decide_eq_true rfl⟩
(.reject ⟨1011, of_decide_eq_true rfl⟩)
(.split ⟨292, of_decide_eq_true rfl⟩
(.reject ⟨1013, of_decide_eq_true rfl⟩)
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨186, of_decide_eq_true rfl⟩)
(.accept ⟨187, of_decide_eq_true rfl⟩))
(.reject ⟨1711, of_decide_eq_true rfl⟩))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1547, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1548, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1549, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨1004, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨190, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1550, of_decide_eq_true rfl⟩)
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨190, of_decide_eq_true rfl⟩)
(.accept ⟨191, of_decide_eq_true rfl⟩))
(.reject ⟨1880, of_decide_eq_true rfl⟩))))))
(.reject ⟨357, of_decide_eq_true rfl⟩)))))
(.reject ⟨1884, of_decide_eq_true rfl⟩))
(.reject ⟨1748, of_decide_eq_true rfl⟩))
(.reject ⟨1628, of_decide_eq_true rfl⟩))
(.reject ⟨1199, of_decide_eq_true rfl⟩))))))
(.reject ⟨1008, of_decide_eq_true rfl⟩))
(.reject ⟨229, of_decide_eq_true rfl⟩))
(.reject ⟨195, of_decide_eq_true rfl⟩)))))
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨1264, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨61, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨222, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1561, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨195, of_decide_eq_true rfl⟩
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨150, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨173, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨227, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨1562, of_decide_eq_true rfl⟩)
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1780, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1781, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1782, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1783, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1785, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨104, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨105, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨299, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨258, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨160, of_decide_eq_true rfl⟩)
(.accept ⟨164, of_decide_eq_true rfl⟩))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨161, of_decide_eq_true rfl⟩)
(.accept ⟨165, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩)))
(.reject ⟨1628, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨1063, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨168, of_decide_eq_true rfl⟩)
(.accept ⟨169, of_decide_eq_true rfl⟩))
(.reject ⟨1627, of_decide_eq_true rfl⟩))
(.reject ⟨643, of_decide_eq_true rfl⟩))
(.split ⟨302, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨164, of_decide_eq_true rfl⟩
(.split ⟨246, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨172, of_decide_eq_true rfl⟩)
(.accept ⟨173, of_decide_eq_true rfl⟩))
(.reject ⟨244, of_decide_eq_true rfl⟩))
(.reject ⟨1776, of_decide_eq_true rfl⟩))
(.reject ⟨1631, of_decide_eq_true rfl⟩))
(.reject ⟨591, of_decide_eq_true rfl⟩))
(.reject ⟨717, of_decide_eq_true rfl⟩))
(.reject ⟨1624, of_decide_eq_true rfl⟩))
(.reject ⟨1118, of_decide_eq_true rfl⟩))
(.reject ⟨1387, of_decide_eq_true rfl⟩)))
(.reject ⟨654, of_decide_eq_true rfl⟩))
(.reject ⟨634, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨1748, of_decide_eq_true rfl⟩)))))
(.reject ⟨1662, of_decide_eq_true rfl⟩))
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨227, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨1009, of_decide_eq_true rfl⟩)
(.split ⟨302, of_decide_eq_true rfl⟩
(.reject ⟨1011, of_decide_eq_true rfl⟩)
(.split ⟨292, of_decide_eq_true rfl⟩
(.reject ⟨1013, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨188, of_decide_eq_true rfl⟩)
(.accept ⟨189, of_decide_eq_true rfl⟩))
(.reject ⟨1884, of_decide_eq_true rfl⟩))
(.reject ⟨1748, of_decide_eq_true rfl⟩))
(.reject ⟨1628, of_decide_eq_true rfl⟩)))))
(.reject ⟨1008, of_decide_eq_true rfl⟩))
(.reject ⟨229, of_decide_eq_true rfl⟩))))
(.reject ⟨1883, of_decide_eq_true rfl⟩))
(.reject ⟨1876, of_decide_eq_true rfl⟩))
(.reject ⟨1874, of_decide_eq_true rfl⟩))
(.reject ⟨1711, of_decide_eq_true rfl⟩))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1854, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1779, of_decide_eq_true rfl⟩))
(.reject ⟨1231, of_decide_eq_true rfl⟩))
(.reject ⟨1610, of_decide_eq_true rfl⟩))
(.reject ⟨1596, of_decide_eq_true rfl⟩)))
(.reject ⟨1515, of_decide_eq_true rfl⟩))
(.reject ⟨5, of_decide_eq_true rfl⟩))
(.reject ⟨1402, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨1345, of_decide_eq_true rfl⟩))
(.reject ⟨1148, of_decide_eq_true rfl⟩))
(.reject ⟨1097, of_decide_eq_true rfl⟩))
(.reject ⟨1086, of_decide_eq_true rfl⟩))
(.reject ⟨1057, of_decide_eq_true rfl⟩))
(.reject ⟨1020, of_decide_eq_true rfl⟩))
(.reject ⟨1015, of_decide_eq_true rfl⟩))
(.reject ⟨1140, of_decide_eq_true rfl⟩))
(.reject ⟨1293, of_decide_eq_true rfl⟩))
(.reject ⟨1229, of_decide_eq_true rfl⟩)))
(.reject ⟨714, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨1556, of_decide_eq_true rfl⟩)))))))
(.reject ⟨692, of_decide_eq_true rfl⟩))
(.reject ⟨87, of_decide_eq_true rfl⟩))
(.reject ⟨1560, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩))
(.reject ⟨1202, of_decide_eq_true rfl⟩))
(.reject ⟨510, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨458, of_decide_eq_true rfl⟩))
(.reject ⟨1559, of_decide_eq_true rfl⟩))
(.reject ⟨1092, of_decide_eq_true rfl⟩))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨471, of_decide_eq_true rfl⟩))
(.reject ⟨1558, of_decide_eq_true rfl⟩))
(.reject ⟨1550, of_decide_eq_true rfl⟩))
(.reject ⟨1136, of_decide_eq_true rfl⟩))
(.reject ⟨798, of_decide_eq_true rfl⟩))
(.reject ⟨1397, of_decide_eq_true rfl⟩))
(.reject ⟨1384, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1233, of_decide_eq_true rfl⟩))))))))))))))))
(.reject ⟨193, of_decide_eq_true rfl⟩)))
(.reject ⟨986, of_decide_eq_true rfl⟩)))))
(.reject ⟨523, of_decide_eq_true rfl⟩)))))))
(.reject ⟨228, of_decide_eq_true rfl⟩)))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked195 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519626119316504576 16360999096164561085104624122604848500676350401847927353541811512222121334274892119124558320 cert195 = true := by
  decide +kernel
/-- The coverage subtree at node 193; `checked193` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert193 : Certificate 307 249 2458 := .split ⟨43, of_decide_eq_true rfl⟩ cert194 cert195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked193 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561085104624122604848500676350401847927353541811512222121334274892119124558320 cert193 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561085104624122604848500676350401847927353541811512222121334274892119124558320 195555453729770659673076951071474635380350197115242678759098766652304522755519626119316504576 16360999096164561085104624122604848500676350401847927353541811512222121334274900915217580528 ⟨43, of_decide_eq_true rfl⟩ cert194 cert195 (by decide +kernel) checked194 checked195
/-- The coverage subtree at node 196; `checked196` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert196 : Certificate 307 249 2458 := (.reject ⟨1319, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked196 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474836247605729489027121504360309297629838030893840172327895040 16360999096164561085104624122604647633420818028063484608280268866896806058900669270020145648 cert196 = true := by
  decide +kernel
/-- The coverage subtree at node 192; `checked192` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert192 : Certificate 307 249 2458 := .split ⟨197, of_decide_eq_true rfl⟩ cert193 cert196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked192 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561085104624122604647633420818028063484608280268866896806058900669270020145648 cert192 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561085104624122604647633420818028063484608280268866896806058900669270020145648 195555453729770659673076951071474836247605729489027121504360309297629838030893840172327895040 16360999096164561085104624122604848500676350401847927353541811512222121334274892119124558320 ⟨197, of_decide_eq_true rfl⟩ cert193 cert196 (by decide +kernel) checked193 checked196
/-- The coverage subtree at node 197; `checked197` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert197 : Certificate 307 249 2458 := (.reject ⟨473, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked197 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522903093569912899895296 16360999096164561085104624122604647633420818028063484608280268866896805911326716680343732720 cert197 = true := by
  decide +kernel
/-- The coverage subtree at node 191; `checked191` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert191 : Certificate 307 249 2458 := .split ⟨67, of_decide_eq_true rfl⟩ cert192 cert197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked191 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561085104624122604647633420818028063484608280268866896805911326716680343732720 cert191 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561085104624122604647633420818028063484608280268866896805911326716680343732720 195555453729770659673076951071474635380350197115242678759098766652304522903093569912899895296 16360999096164561085104624122604647633420818028063484608280268866896806058900669270020145648 ⟨67, of_decide_eq_true rfl⟩ cert192 cert197 (by decide +kernel) checked192 checked197
/-- The coverage subtree at node 198; `checked198` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert198 : Certificate 307 249 2458 := (.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨302, of_decide_eq_true rfl⟩
(.reject ⟨69, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨78, of_decide_eq_true rfl⟩)
(.split ⟨148, of_decide_eq_true rfl⟩
(.reject ⟨79, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.reject ⟨80, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.reject ⟨81, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨1010, of_decide_eq_true rfl⟩)
(.split ⟨292, of_decide_eq_true rfl⟩
(.reject ⟨1013, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨1264, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨61, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1385, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨195, of_decide_eq_true rfl⟩
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨150, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨173, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨227, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1780, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1781, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1782, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1783, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1785, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨104, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨105, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨299, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨189, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨198, of_decide_eq_true rfl⟩)
(.accept ⟨199, of_decide_eq_true rfl⟩))
(.reject ⟨1736, of_decide_eq_true rfl⟩))
(.reject ⟨1277, of_decide_eq_true rfl⟩))
(.split ⟨112, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨237, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨502, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨503, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨504, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨262, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨515, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨1022, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨191, of_decide_eq_true rfl⟩
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨192, of_decide_eq_true rfl⟩
(.split ⟨175, of_decide_eq_true rfl⟩
(.split ⟨177, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨190, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨221, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨176, of_decide_eq_true rfl⟩
(.split ⟨174, of_decide_eq_true rfl⟩
(.split ⟨250, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.split ⟨252, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨260, of_decide_eq_true rfl⟩
(.split ⟨264, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨206, of_decide_eq_true rfl⟩)
(.accept ⟨207, of_decide_eq_true rfl⟩))
(.reject ⟨1883, of_decide_eq_true rfl⟩))
(.reject ⟨1832, of_decide_eq_true rfl⟩))
(.reject ⟨1677, of_decide_eq_true rfl⟩))
(.reject ⟨1666, of_decide_eq_true rfl⟩))
(.reject ⟨1645, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨1643, of_decide_eq_true rfl⟩))
(.reject ⟨1641, of_decide_eq_true rfl⟩))
(.reject ⟨1639, of_decide_eq_true rfl⟩))
(.reject ⟨1150, of_decide_eq_true rfl⟩))
(.reject ⟨1156, of_decide_eq_true rfl⟩))
(.reject ⟨1601, of_decide_eq_true rfl⟩))
(.reject ⟨1596, of_decide_eq_true rfl⟩))
(.reject ⟨1136, of_decide_eq_true rfl⟩))
(.reject ⟨1564, of_decide_eq_true rfl⟩))
(.reject ⟨1460, of_decide_eq_true rfl⟩))
(.reject ⟨901, of_decide_eq_true rfl⟩))
(.reject ⟨1323, of_decide_eq_true rfl⟩))
(.reject ⟨1321, of_decide_eq_true rfl⟩))
(.reject ⟨1308, of_decide_eq_true rfl⟩))
(.reject ⟨1278, of_decide_eq_true rfl⟩))
(.reject ⟨1163, of_decide_eq_true rfl⟩))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨1158, of_decide_eq_true rfl⟩))
(.reject ⟨1152, of_decide_eq_true rfl⟩))
(.reject ⟨74, of_decide_eq_true rfl⟩))
(.reject ⟨994, of_decide_eq_true rfl⟩))
(.reject ⟨73, of_decide_eq_true rfl⟩))
(.reject ⟨981, of_decide_eq_true rfl⟩))
(.reject ⟨979, of_decide_eq_true rfl⟩))
(.reject ⟨510, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨458, of_decide_eq_true rfl⟩))
(.reject ⟨894, of_decide_eq_true rfl⟩))
(.reject ⟨712, of_decide_eq_true rfl⟩))
(.reject ⟨653, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨1023, of_decide_eq_true rfl⟩))
(.reject ⟨193, of_decide_eq_true rfl⟩)))
(.reject ⟨877, of_decide_eq_true rfl⟩)))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨505, of_decide_eq_true rfl⟩)))))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨76, of_decide_eq_true rfl⟩))
(.reject ⟨483, of_decide_eq_true rfl⟩))
(.reject ⟨501, of_decide_eq_true rfl⟩)))
(.reject ⟨1884, of_decide_eq_true rfl⟩))
(.reject ⟨1876, of_decide_eq_true rfl⟩))
(.reject ⟨1874, of_decide_eq_true rfl⟩))
(.reject ⟨1711, of_decide_eq_true rfl⟩))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1854, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1779, of_decide_eq_true rfl⟩))
(.reject ⟨1628, of_decide_eq_true rfl⟩))
(.reject ⟨1231, of_decide_eq_true rfl⟩))
(.reject ⟨1610, of_decide_eq_true rfl⟩))
(.reject ⟨1592, of_decide_eq_true rfl⟩))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.reject ⟨1549, of_decide_eq_true rfl⟩))
(.reject ⟨1515, of_decide_eq_true rfl⟩))
(.reject ⟨5, of_decide_eq_true rfl⟩))
(.reject ⟨1402, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨1345, of_decide_eq_true rfl⟩))
(.reject ⟨1148, of_decide_eq_true rfl⟩))
(.reject ⟨1086, of_decide_eq_true rfl⟩))
(.reject ⟨1020, of_decide_eq_true rfl⟩))
(.reject ⟨1015, of_decide_eq_true rfl⟩))
(.reject ⟨1140, of_decide_eq_true rfl⟩))
(.reject ⟨1293, of_decide_eq_true rfl⟩))
(.reject ⟨1229, of_decide_eq_true rfl⟩))))))))
(.reject ⟨841, of_decide_eq_true rfl⟩))
(.reject ⟨1199, of_decide_eq_true rfl⟩))
(.reject ⟨1146, of_decide_eq_true rfl⟩))
(.reject ⟨1097, of_decide_eq_true rfl⟩))
(.reject ⟨1064, of_decide_eq_true rfl⟩))))
(.reject ⟨1008, of_decide_eq_true rfl⟩))
(.reject ⟨1006, of_decide_eq_true rfl⟩))
(.reject ⟨189, of_decide_eq_true rfl⟩))
(.reject ⟨1002, of_decide_eq_true rfl⟩))
(.reject ⟨984, of_decide_eq_true rfl⟩))
(.reject ⟨692, of_decide_eq_true rfl⟩))
(.reject ⟨352, of_decide_eq_true rfl⟩))
(.reject ⟨82, of_decide_eq_true rfl⟩))))))
(.reject ⟨75, of_decide_eq_true rfl⟩))
(.reject ⟨72, of_decide_eq_true rfl⟩))
(.reject ⟨71, of_decide_eq_true rfl⟩)))
(.reject ⟨68, of_decide_eq_true rfl⟩)))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.reject ⟨63, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked198 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223498752 16360999096164561085104624122604647633420818028063484608280268866896805911326716680343716336 cert198 = true := by
  decide +kernel
/-- The coverage subtree at node 190; `checked190` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert190 : Certificate 307 249 2458 := .split ⟨14, of_decide_eq_true rfl⟩ cert191 cert198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked190 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561085104624122604647633420818028063484608280268866896805911326716680343716336 cert190 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561085104624122604647633420818028063484608280268866896805911326716680343716336 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223498752 16360999096164561085104624122604647633420818028063484608280268866896805911326716680343732720 ⟨14, of_decide_eq_true rfl⟩ cert191 cert198 (by decide +kernel) checked191 checked198
/-- The coverage subtree at node 199; `checked199` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert199 : Certificate 307 249 2458 := (.reject ⟨1593, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked199 : Certificate.checkMask projection candidates clauses 195555453729770659674843798136253019709933494615985597274926250549180141713641223524516102144 16360999096164561083337777057826263303837520527320566092452784970021186953205110479051096560 cert199 = true := by
  decide +kernel
/-- The coverage subtree at node 189; `checked189` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert189 : Certificate 307 249 2458 := .split ⟨240, of_decide_eq_true rfl⟩ cert190 cert199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked189 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083337777057826263303837520527320566092452784970021186953205110479051096560 cert189 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083337777057826263303837520527320566092452784970021186953205110479051096560 195555453729770659674843798136253019709933494615985597274926250549180141713641223524516102144 16360999096164561085104624122604647633420818028063484608280268866896805911326716680343716336 ⟨240, of_decide_eq_true rfl⟩ cert190 cert199 (by decide +kernel) checked190 checked199
/-- The coverage subtree at node 200; `checked200` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert200 : Certificate 307 249 2458 := (.reject ⟨1518, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked200 : Certificate.checkMask projection candidates clauses 195555453729770659673077813789767984200823626459725463387280323040926044053839012638751457280 16360999096164561083336914339532914483364091182837781464271228581399665654885715163523121648 cert200 = true := by
  decide +kernel
/-- The coverage subtree at node 188; `checked188` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert188 : Certificate 307 249 2458 := .split ⟨229, of_decide_eq_true rfl⟩ cert189 cert200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked188 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083336914339532914483364091182837781464271228581399665654885715163523121648 cert188 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083336914339532914483364091182837781464271228581399665654885715163523121648 195555453729770659673077813789767984200823626459725463387280323040926044053839012638751457280 16360999096164561083337777057826263303837520527320566092452784970021186953205110479051096560 ⟨229, of_decide_eq_true rfl⟩ cert189 cert200 (by decide +kernel) checked189 checked200
/-- The coverage subtree at node 201; `checked201` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert201 : Certificate 307 249 2458 := (.reject ⟨1498, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked201 : Certificate.checkMask projection candidates clauses 195555453729770659673077004991367969681629786449272852798360113926593367836664579530443980800 16360999096164561083336860419639580182084501848807607425009881307110820573740752956302623216 cert201 = true := by
  decide +kernel
/-- The coverage subtree at node 187; `checked187` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert187 : Certificate 307 249 2458 := .split ⟨225, of_decide_eq_true rfl⟩ cert188 cert201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked187 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083336860419639580182084501848807607425009881307110820573740752956302623216 cert187 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083336860419639580182084501848807607425009881307110820573740752956302623216 195555453729770659673077004991367969681629786449272852798360113926593367836664579530443980800 16360999096164561083336914339532914483364091182837781464271228581399665654885715163523121648 ⟨225, of_decide_eq_true rfl⟩ cert188 cert201 (by decide +kernel) checked188 checked201
/-- The coverage subtree at node 202; `checked202` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert202 : Certificate 307 249 2458 := (.reject ⟨1141, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked202 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380353190270595932448275247798841925703143872673071497216 16360999096164561083336860419639580182081508693454353735833400160573417626116497606454608368 cert202 = true := by
  decide +kernel
/-- The coverage subtree at node 186; `checked186` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert186 : Certificate 307 249 2458 := .split ⟨171, of_decide_eq_true rfl⟩ cert187 cert202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked186 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083336860419639580182081508693454353735833400160573417626116497606454608368 cert186 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083336860419639580182081508693454353735833400160573417626116497606454608368 195555453729770659673076951071474635380353190270595932448275247798841925703143872673071497216 16360999096164561083336860419639580182084501848807607425009881307110820573740752956302623216 ⟨171, of_decide_eq_true rfl⟩ cert187 cert202 (by decide +kernel) checked187 checked202
/-- The coverage subtree at node 203; `checked203` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert203 : Certificate 307 249 2458 := (.reject ⟨1131, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked203 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350571259661835470245826795621698123972649241954484224 16360999096164561083336860419639580182081134549035197024686340017256242257663465687723606512 cert203 = true := by
  decide +kernel
/-- The coverage subtree at node 185; `checked185` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert185 : Certificate 307 249 2458 := .split ⟨168, of_decide_eq_true rfl⟩ cert186 cert203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked185 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083336860419639580182081134549035197024686340017256242257663465687723606512 cert185 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083336860419639580182081134549035197024686340017256242257663465687723606512 195555453729770659673076951071474635380350571259661835470245826795621698123972649241954484224 16360999096164561083336860419639580182081508693454353735833400160573417626116497606454608368 ⟨168, of_decide_eq_true rfl⟩ cert186 cert203 (by decide +kernel) checked186 checked203
/-- The coverage subtree at node 204; `checked204` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert204 : Certificate 307 249 2458 := (.reject ⟨1127, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked204 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350384187452257114672296723963110439746133282588983296 16360999096164561083336860419639580182080947476825618669112809945597654573436949728358105584 cert204 = true := by
  decide +kernel
/-- The coverage subtree at node 184; `checked184` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert184 : Certificate 307 249 2458 := .split ⟨167, of_decide_eq_true rfl⟩ cert185 cert204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked184 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083336860419639580182080947476825618669112809945597654573436949728358105584 cert184 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083336860419639580182080947476825618669112809945597654573436949728358105584 195555453729770659673076951071474635380350384187452257114672296723963110439746133282588983296 16360999096164561083336860419639580182081134549035197024686340017256242257663465687723606512 ⟨167, of_decide_eq_true rfl⟩ cert185 cert204 (by decide +kernel) checked185 checked204
/-- The coverage subtree at node 205; `checked205` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert205 : Certificate 307 249 2458 := (.reject ⟨1114, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked205 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350208807255777406322112281783184485783774570683826176 16360999096164561083336860419639580182080935784812520021889464316118992843172792480897761776 cert205 = true := by
  decide +kernel
/-- The coverage subtree at node 183; `checked183` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert183 : Certificate 307 249 2458 := .split ⟨163, of_decide_eq_true rfl⟩ cert184 cert205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked183 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083336860419639580182080935784812520021889464316118992843172792480897761776 cert183 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083336860419639580182080935784812520021889464316118992843172792480897761776 195555453729770659673076951071474635380350208807255777406322112281783184485783774570683826176 16360999096164561083336860419639580182080947476825618669112809945597654573436949728358105584 ⟨163, of_decide_eq_true rfl⟩ cert184 cert205 (by decide +kernel) checked184 checked205
/-- The coverage subtree at node 206; `checked206` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert206 : Certificate 307 249 2458 := (.reject ⟨1124, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked206 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350290651347467936885531688133816597632875302906232832 16360999096164561083336860419639580182080842248707730844102699280289699001059534501215011312 cert206 = true := by
  decide +kernel
/-- The coverage subtree at node 182; `checked182` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert182 : Certificate 307 249 2458 := .split ⟨166, of_decide_eq_true rfl⟩ cert183 cert206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked182 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083336860419639580182080842248707730844102699280289699001059534501215011312 cert182 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083336860419639580182080842248707730844102699280289699001059534501215011312 195555453729770659673076951071474635380350290651347467936885531688133816597632875302906232832 16360999096164561083336860419639580182080935784812520021889464316118992843172792480897761776 ⟨166, of_decide_eq_true rfl⟩ cert183 cert206 (by decide +kernel) checked183 checked206
/-- The coverage subtree at node 207; `checked207` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert207 : Certificate 307 249 2458 := (.reject ⟨1103, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked207 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350200038245953420904603059674188188085656635088568320 16360999096164561083336860419639580182080839325704456182296862872920033568493495189349925360 cert207 = true := by
  decide +kernel
/-- The coverage subtree at node 181; `checked181` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert181 : Certificate 307 249 2458 := .split ⟨161, of_decide_eq_true rfl⟩ cert182 cert207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked181 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083336860419639580182080839325704456182296862872920033568493495189349925360 cert181 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083336860419639580182080839325704456182296862872920033568493495189349925360 195555453729770659673076951071474635380350200038245953420904603059674188188085656635088568320 16360999096164561083336860419639580182080842248707730844102699280289699001059534501215011312 ⟨161, of_decide_eq_true rfl⟩ cert182 cert207 (by decide +kernel) checked182 checked207
/-- The coverage subtree at node 208; `checked208` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert208 : Certificate 307 249 2458 := (.reject ⟨1101, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked208 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350198576744316090001684855989355471802636979156025344 16360999096164561083336860419639580182080837864202818851393944669235200852210475533417382384 cert208 = true := by
  decide +kernel
/-- The coverage subtree at node 180; `checked180` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert180 : Certificate 307 249 2458 := .split ⟨160, of_decide_eq_true rfl⟩ cert181 cert208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked180 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083336860419639580182080837864202818851393944669235200852210475533417382384 cert180 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083336860419639580182080837864202818851393944669235200852210475533417382384 195555453729770659673076951071474635380350198576744316090001684855989355471802636979156025344 16360999096164561083336860419639580182080839325704456182296862872920033568493495189349925360 ⟨160, of_decide_eq_true rfl⟩ cert181 cert208 (by decide +kernel) checked181 checked208
/-- The coverage subtree at node 209; `checked209` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert209 : Certificate 307 249 2458 := (.reject ⟨1121, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked209 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350243883295073347992149170219169676576246313064857600 16360999096164561083336860419639580182080791096150424262500562151320553931153846543576007152 cert209 = true := by
  decide +kernel
/-- The coverage subtree at node 179; `checked179` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert179 : Certificate 307 249 2458 := .split ⟨165, of_decide_eq_true rfl⟩ cert180 cert209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked179 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083336860419639580182080791096150424262500562151320553931153846543576007152 cert179 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083336860419639580182080791096150424262500562151320553931153846543576007152 195555453729770659673076951071474635380350243883295073347992149170219169676576246313064857600 16360999096164561083336860419639580182080837864202818851393944669235200852210475533417382384 ⟨165, of_decide_eq_true rfl⟩ cert180 cert209 (by decide +kernel) checked180 checked209
/-- The coverage subtree at node 210; `checked210` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert210 : Certificate 307 249 2458 := (.reject ⟨585, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked210 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652305731681339231952398188544 16360999096164561083336860419639580182080791096150424262500562151319345005334231914401300976 cert210 = true := by
  decide +kernel
/-- The coverage subtree at node 178; `checked178` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert178 : Certificate 307 249 2458 := .split ⟨80, of_decide_eq_true rfl⟩ cert179 cert210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked178 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083336860419639580182080791096150424262500562151319345005334231914401300976 cert178 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083336860419639580182080791096150424262500562151319345005334231914401300976 195555453729770659673076951071474635380350197115242678759098766652305731681339231952398188544 16360999096164561083336860419639580182080791096150424262500562151320553931153846543576007152 ⟨80, of_decide_eq_true rfl⟩ cert179 cert210 (by decide +kernel) checked179 checked210
/-- The coverage subtree at node 211; `checked211` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert211 : Certificate 307 249 2458 := (.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨773, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨61, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨774, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨775, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.reject ⟨776, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨777, of_decide_eq_true rfl⟩)
(.split ⟨301, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨781, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨786, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨798, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.reject ⟨799, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1397, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1548, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1549, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨1002, of_decide_eq_true rfl⟩)
(.split ⟨258, of_decide_eq_true rfl⟩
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
(.split ⟨160, of_decide_eq_true rfl⟩
(.split ⟨161, of_decide_eq_true rfl⟩
(.split ⟨163, of_decide_eq_true rfl⟩
(.split ⟨166, of_decide_eq_true rfl⟩
(.split ⟨167, of_decide_eq_true rfl⟩
(.split ⟨168, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨70, of_decide_eq_true rfl⟩)
(.accept ⟨75, of_decide_eq_true rfl⟩))
(.reject ⟨1131, of_decide_eq_true rfl⟩))
(.reject ⟨1127, of_decide_eq_true rfl⟩))
(.reject ⟨1124, of_decide_eq_true rfl⟩))
(.reject ⟨1113, of_decide_eq_true rfl⟩))
(.reject ⟨1103, of_decide_eq_true rfl⟩))
(.reject ⟨1099, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨1063, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨1064, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨80, of_decide_eq_true rfl⟩)
(.accept ⟨85, of_decide_eq_true rfl⟩))
(.reject ⟨1233, of_decide_eq_true rfl⟩)))))
(.reject ⟨1736, of_decide_eq_true rfl⟩))
(.reject ⟨1555, of_decide_eq_true rfl⟩))
(.reject ⟨1277, of_decide_eq_true rfl⟩))
(.split ⟨112, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨502, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨503, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨504, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨262, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨515, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨1022, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨190, of_decide_eq_true rfl⟩
(.split ⟨191, of_decide_eq_true rfl⟩
(.split ⟨192, of_decide_eq_true rfl⟩
(.split ⟨177, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨221, of_decide_eq_true rfl⟩
(.split ⟨225, of_decide_eq_true rfl⟩
(.split ⟨240, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1547, of_decide_eq_true rfl⟩)
(.split ⟨237, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨175, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨176, of_decide_eq_true rfl⟩
(.split ⟨174, of_decide_eq_true rfl⟩
(.split ⟨250, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.split ⟨252, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨260, of_decide_eq_true rfl⟩
(.split ⟨264, of_decide_eq_true rfl⟩
(.split ⟨229, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨160, of_decide_eq_true rfl⟩
(.split ⟨161, of_decide_eq_true rfl⟩
(.split ⟨163, of_decide_eq_true rfl⟩
(.split ⟨166, of_decide_eq_true rfl⟩
(.split ⟨167, of_decide_eq_true rfl⟩
(.split ⟨168, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨90, of_decide_eq_true rfl⟩)
(.accept ⟨95, of_decide_eq_true rfl⟩))
(.reject ⟨1131, of_decide_eq_true rfl⟩))
(.reject ⟨1127, of_decide_eq_true rfl⟩))
(.reject ⟨1124, of_decide_eq_true rfl⟩))
(.reject ⟨1113, of_decide_eq_true rfl⟩))
(.reject ⟨1103, of_decide_eq_true rfl⟩))
(.reject ⟨1099, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨1063, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨1064, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨100, of_decide_eq_true rfl⟩)
(.accept ⟨105, of_decide_eq_true rfl⟩))
(.reject ⟨1233, of_decide_eq_true rfl⟩)))))
(.reject ⟨1832, of_decide_eq_true rfl⟩))
(.reject ⟨1710, of_decide_eq_true rfl⟩))
(.reject ⟨1520, of_decide_eq_true rfl⟩))
(.reject ⟨1677, of_decide_eq_true rfl⟩))
(.reject ⟨1666, of_decide_eq_true rfl⟩))
(.reject ⟨1644, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨1643, of_decide_eq_true rfl⟩))
(.reject ⟨1641, of_decide_eq_true rfl⟩))
(.reject ⟨1639, of_decide_eq_true rfl⟩))
(.reject ⟨1150, of_decide_eq_true rfl⟩))
(.reject ⟨1156, of_decide_eq_true rfl⟩))
(.reject ⟨1601, of_decide_eq_true rfl⟩))
(.reject ⟨1596, of_decide_eq_true rfl⟩))
(.reject ⟨1591, of_decide_eq_true rfl⟩))
(.reject ⟨1152, of_decide_eq_true rfl⟩))
(.reject ⟨983, of_decide_eq_true rfl⟩))
(.reject ⟨877, of_decide_eq_true rfl⟩))
(.reject ⟨1574, of_decide_eq_true rfl⟩)))
(.reject ⟨509, of_decide_eq_true rfl⟩))
(.reject ⟨1496, of_decide_eq_true rfl⟩))
(.reject ⟨1460, of_decide_eq_true rfl⟩))
(.reject ⟨901, of_decide_eq_true rfl⟩))
(.reject ⟨1323, of_decide_eq_true rfl⟩))
(.reject ⟨1321, of_decide_eq_true rfl⟩))
(.reject ⟨1158, of_decide_eq_true rfl⟩))
(.reject ⟨1281, of_decide_eq_true rfl⟩))
(.reject ⟨1279, of_decide_eq_true rfl⟩))
(.reject ⟨1278, of_decide_eq_true rfl⟩))
(.reject ⟨1163, of_decide_eq_true rfl⟩))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨994, of_decide_eq_true rfl⟩))
(.reject ⟨981, of_decide_eq_true rfl⟩))
(.reject ⟨979, of_decide_eq_true rfl⟩))
(.reject ⟨587, of_decide_eq_true rfl⟩))
(.reject ⟨510, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨458, of_decide_eq_true rfl⟩))
(.reject ⟨894, of_decide_eq_true rfl⟩))
(.reject ⟨712, of_decide_eq_true rfl⟩))
(.reject ⟨653, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨1023, of_decide_eq_true rfl⟩))
(.reject ⟨193, of_decide_eq_true rfl⟩))))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨505, of_decide_eq_true rfl⟩)))))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨483, of_decide_eq_true rfl⟩))
(.reject ⟨501, of_decide_eq_true rfl⟩)))
(.reject ⟨1629, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩))
(.reject ⟨1201, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨216, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨108, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨169, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨168, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨170, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨220, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨221, of_decide_eq_true rfl⟩)
(.split ⟨172, of_decide_eq_true rfl⟩
(.reject ⟨222, of_decide_eq_true rfl⟩)
(.split ⟨189, of_decide_eq_true rfl⟩
(.reject ⟨223, of_decide_eq_true rfl⟩)
(.split ⟨199, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨237, of_decide_eq_true rfl⟩
(.reject ⟨225, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨226, of_decide_eq_true rfl⟩)
(.split ⟨290, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨502, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨503, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨504, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨515, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.reject ⟨769, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨983, of_decide_eq_true rfl⟩)
(.split ⟨175, of_decide_eq_true rfl⟩
(.reject ⟨876, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨1022, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨180, of_decide_eq_true rfl⟩
(.reject ⟨1024, of_decide_eq_true rfl⟩)
(.split ⟨198, of_decide_eq_true rfl⟩
(.reject ⟨1027, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨1028, of_decide_eq_true rfl⟩)
(.split ⟨260, of_decide_eq_true rfl⟩
(.reject ⟨1029, of_decide_eq_true rfl⟩)
(.split ⟨174, of_decide_eq_true rfl⟩
(.reject ⟨1153, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.reject ⟨1150, of_decide_eq_true rfl⟩)
(.split ⟨250, of_decide_eq_true rfl⟩
(.reject ⟨1151, of_decide_eq_true rfl⟩)
(.split ⟨251, of_decide_eq_true rfl⟩
(.reject ⟨1154, of_decide_eq_true rfl⟩)
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨1155, of_decide_eq_true rfl⟩)
(.split ⟨252, of_decide_eq_true rfl⟩
(.reject ⟨0, of_decide_eq_true rfl⟩)
(.split ⟨243, of_decide_eq_true rfl⟩
(.reject ⟨1156, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.reject ⟨1165, of_decide_eq_true rfl⟩)
(.split ⟨262, of_decide_eq_true rfl⟩
(.reject ⟨1166, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1547, of_decide_eq_true rfl⟩)
(.split ⟨239, of_decide_eq_true rfl⟩
(.reject ⟨1589, of_decide_eq_true rfl⟩)
(.split ⟨191, of_decide_eq_true rfl⟩
(.reject ⟨1601, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨1279, of_decide_eq_true rfl⟩)
(.split ⟨190, of_decide_eq_true rfl⟩
(.reject ⟨1280, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨1639, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨981, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨1641, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨160, of_decide_eq_true rfl⟩
(.split ⟨161, of_decide_eq_true rfl⟩
(.split ⟨163, of_decide_eq_true rfl⟩
(.split ⟨166, of_decide_eq_true rfl⟩
(.split ⟨167, of_decide_eq_true rfl⟩
(.split ⟨168, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨110, of_decide_eq_true rfl⟩)
(.accept ⟨115, of_decide_eq_true rfl⟩))
(.reject ⟨1628, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩))
(.reject ⟨1199, of_decide_eq_true rfl⟩))
(.reject ⟨1131, of_decide_eq_true rfl⟩))
(.reject ⟨1127, of_decide_eq_true rfl⟩))
(.reject ⟨1124, of_decide_eq_true rfl⟩))
(.reject ⟨1113, of_decide_eq_true rfl⟩))
(.reject ⟨1103, of_decide_eq_true rfl⟩))
(.reject ⟨1099, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨1063, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨120, of_decide_eq_true rfl⟩)
(.accept ⟨125, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨1233, of_decide_eq_true rfl⟩))))))))))))))))
(.reject ⟨193, of_decide_eq_true rfl⟩))))))
(.reject ⟨523, of_decide_eq_true rfl⟩)))))))))))))))))
(.reject ⟨165, of_decide_eq_true rfl⟩)))))
(.reject ⟨1662, of_decide_eq_true rfl⟩)))))
(.reject ⟨1384, of_decide_eq_true rfl⟩)))
(.reject ⟨1014, of_decide_eq_true rfl⟩))
(.reject ⟨1010, of_decide_eq_true rfl⟩))
(.reject ⟨995, of_decide_eq_true rfl⟩))
(.reject ⟨1001, of_decide_eq_true rfl⟩))))
(.reject ⟨791, of_decide_eq_true rfl⟩))
(.reject ⟨359, of_decide_eq_true rfl⟩)))
(.reject ⟨783, of_decide_eq_true rfl⟩))
(.reject ⟨68, of_decide_eq_true rfl⟩)))))))
(.reject ⟨466, of_decide_eq_true rfl⟩))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked211 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098847781942937362201313112228626432 16360999096164561083336860419639580182080791096150424262500481021680930398652536125396156912 cert211 = true := by
  decide +kernel
/-- The coverage subtree at node 177; `checked177` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert177 : Certificate 307 249 2458 := .split ⟨106, of_decide_eq_true rfl⟩ cert178 cert211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked177 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083336860419639580182080791096150424262500481021680930398652536125396156912 cert177 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 16360999096164561083336860419639580182080791096150424262500481021680930398652536125396156912 195555453729770659673076951071474635380350197115242678759098847781942937362201313112228626432 16360999096164561083336860419639580182080791096150424262500562151319345005334231914401300976 ⟨106, of_decide_eq_true rfl⟩ cert178 cert211 (by decide +kernel) checked178 checked211
/-- The coverage subtree at node 212; `checked212` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert212 : Certificate 307 249 2458 := (.reject ⟨1891, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked212 : Certificate.checkMask projection candidates clauses 211851741540446548363224516578749660668761944264570168764187890247139573153626310972690661376 64711285488672393189294912364554893669043946822934257411357426845880000545842475928977904 cert212 = true := by
  decide +kernel
/-- The coverage subtree at node 176; `checked176` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert176 : Certificate 307 249 2458 := .split ⟨303, of_decide_eq_true rfl⟩ cert177 cert212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked176 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 64711285488672393189294912364554893669043946822934257411357426845880000545842475928977904 cert176 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 64711285488672393189294912364554893669043946822934257411357426845880000545842475928977904 211851741540446548363224516578749660668761944264570168764187890247139573153626310972690661376 16360999096164561083336860419639580182080791096150424262500481021680930398652536125396156912 ⟨303, of_decide_eq_true rfl⟩ cert177 cert212 (by decide +kernel) checked177 checked212
/-- The coverage subtree at node 213; `checked213` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert213 : Certificate 307 249 2458 := (.reject ⟨1860, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked213 : Certificate.checkMask projection candidates clauses 195619111104031112363272839999237428447883055502544739266931146041346847171137221595291713536 1053911228219702993405984601761826136185559520873749578978037803555584928238203860746736 cert213 = true := by
  decide +kernel
/-- The coverage subtree at node 175; `checked175` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert175 : Certificate 307 249 2458 := .split ⟨295, of_decide_eq_true rfl⟩ cert176 cert213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked175 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 1053911228219702993405984601761826136185559520873749578978037803555584928238203860746736 cert175 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 1053911228219702993405984601761826136185559520873749578978037803555584928238203860746736 195619111104031112363272839999237428447883055502544739266931146041346847171137221595291713536 64711285488672393189294912364554893669043946822934257411357426845880000545842475928977904 ⟨295, of_decide_eq_true rfl⟩ cert176 cert213 (by decide +kernel) checked176 checked213
/-- The coverage subtree at node 214; `checked214` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert214 : Certificate 307 249 2458 := (.reject ⟨1822, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked214 : Certificate.checkMask projection candidates clauses 195555484812472935284742085782865144556652703393752103593331106681303078577988180606559453184 1022828525944091328271273211252649833679281011448915346638008804999762459674920524775920 cert214 = true := by
  decide +kernel
/-- The coverage subtree at node 174; `checked174` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert174 : Certificate 307 249 2458 := .split ⟨284, of_decide_eq_true rfl⟩ cert175 cert214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked174 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 1022828525944091328271273211252649833679281011448915346638008804999762459674920524775920 cert174 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 1022828525944091328271273211252649833679281011448915346638008804999762459674920524775920 195555484812472935284742085782865144556652703393752103593331106681303078577988180606559453184 1053911228219702993405984601761826136185559520873749578978037803555584928238203860746736 ⟨284, of_decide_eq_true rfl⟩ cert175 cert214 (by decide +kernel) checked175 checked214
/-- The coverage subtree at node 215; `checked215` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert215 : Certificate 307 249 2458 := (.reject ⟨861, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked215 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678764415678635444186247134845564344860672 1022828525944091328271273211252649833679281011448910029726025665336270844446679403397616 cert215 = true := by
  decide +kernel
/-- The coverage subtree at node 173; `checked173` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert173 : Certificate 307 249 2458 := .split ⟨122, of_decide_eq_true rfl⟩ cert174 cert215
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked173 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 1022828525944091328271273211252649833679281011448910029726025665336270844446679403397616 cert173 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 1022828525944091328271273211252649833679281011448910029726025665336270844446679403397616 195555453729770659673076951071474635380350197115242678764415678635444186247134845564344860672 1022828525944091328271273211252649833679281011448915346638008804999762459674920524775920 ⟨122, of_decide_eq_true rfl⟩ cert174 cert215 (by decide +kernel) checked174 checked215
/-- The coverage subtree at node 216; `checked216` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert216 : Certificate 307 249 2458 := (.reject ⟨1809, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked216 : Certificate.checkMask projection candidates clauses 195555461500446228575993234749322262674425823684870034967656851659554161711136758144057475072 1015057850375188411987595363625355758052711384092701471641018415697315227305858569404912 cert216 = true := by
  decide +kernel
/-- The coverage subtree at node 172; `checked172` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert172 : Certificate 307 249 2458 := .split ⟨282, of_decide_eq_true rfl⟩ cert173 cert216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked172 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 1015057850375188411987595363625355758052711384092701471641018415697315227305858569404912 cert172 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 1015057850375188411987595363625355758052711384092701471641018415697315227305858569404912 195555461500446228575993234749322262674425823684870034967656851659554161711136758144057475072 1022828525944091328271273211252649833679281011448910029726025665336270844446679403397616 ⟨282, of_decide_eq_true rfl⟩ cert173 cert216 (by decide +kernel) checked173 checked216
/-- The coverage subtree at node 217; `checked217` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert217 : Certificate 307 249 2458 := (.reject ⟨1742, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked217 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071886011519680498625781421054738104278550206721928012289060634624 1015057850375188411987594952249216427751200845350405832303392170013348818910892732252656 cert217 = true := by
  decide +kernel
/-- The coverage subtree at node 171; `checked171` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert171 : Certificate 307 249 2458 := .split ⟨208, of_decide_eq_true rfl⟩ cert172 cert217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked171 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 1015057850375188411987594952249216427751200845350405832303392170013348818910892732252656 cert171 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 1015057850375188411987594952249216427751200845350405832303392170013348818910892732252656 195555453729770659673076951071886011519680498625781421054738104278550206721928012289060634624 1015057850375188411987595363625355758052711384092701471641018415697315227305858569404912 ⟨208, of_decide_eq_true rfl⟩ cert172 cert217 (by decide +kernel) checked172 checked217
/-- The coverage subtree at node 218; `checked218` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert218 : Certificate 307 249 2458 := (.reject ⟨1714, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked218 : Certificate.checkMask projection candidates clauses 195555453729770659673076964551447968955670094448750222268914103470876734025805857875028606976 1015057850375188411974114978915641107853867337806896016966573597802078532670340927128048 cert218 = true := by
  decide +kernel
/-- The coverage subtree at node 170; `checked170` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert170 : Certificate 307 249 2458 := .split ⟨223, of_decide_eq_true rfl⟩ cert171 cert218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked170 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 1015057850375188411974114978915641107853867337806896016966573597802078532670340927128048 cert170 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 1015057850375188411974114978915641107853867337806896016966573597802078532670340927128048 195555453729770659673076964551447968955670094448750222268914103470876734025805857875028606976 1015057850375188411987594952249216427751200845350405832303392170013348818910892732252656 ⟨223, of_decide_eq_true rfl⟩ cert171 cert218 (by decide +kernel) checked171 checked218
/-- The coverage subtree at node 219; `checked219` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert219 : Certificate 307 249 2458 := (.reject ⟨110, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked219 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323224530944 1015057850375188411974114978915641107853867337806896016966573597802078532670340926079472 cert219 = true := by
  decide +kernel
/-- The coverage subtree at node 169; `checked169` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert169 : Certificate 307 249 2458 := .split ⟨20, of_decide_eq_true rfl⟩ cert170 cert219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked169 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 1015057850375188411974114978915641107853867337806896016966573597802078532670340926079472 cert169 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 1015057850375188411974114978915641107853867337806896016966573597802078532670340926079472 195555453729770659673076951071474635380350197115242678759098766652304522755519617323224530944 1015057850375188411974114978915641107853867337806896016966573597802078532670340927128048 ⟨20, of_decide_eq_true rfl⟩ cert170 cert219 (by decide +kernel) checked170 checked219
/-- The coverage subtree at node 220; `checked220` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert220 : Certificate 307 249 2458 := (.reject ⟨1712, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked220 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323290591232 1015057850375188411974114978915641107853867337806896016966573597802078532670340858970608 cert220 = true := by
  decide +kernel
/-- The coverage subtree at node 168; `checked168` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert168 : Certificate 307 249 2458 := .split ⟨26, of_decide_eq_true rfl⟩ cert169 cert220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked168 : Certificate.checkMask projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 1015057850375188411974114978915641107853867337806896016966573597802078532670340858970608 cert168 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 1015057850375188411974114978915641107853867337806896016966573597802078532670340858970608 195555453729770659673076951071474635380350197115242678759098766652304522755519617323290591232 1015057850375188411974114978915641107853867337806896016966573597802078532670340926079472 ⟨26, of_decide_eq_true rfl⟩ cert169 cert220 (by decide +kernel) checked169 checked220
/-- The coverage subtree at node 166; `checked166` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert166 : Certificate 307 249 2458 := .split ⟨267, of_decide_eq_true rfl⟩ cert167 cert168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked166 : Certificate.checkMask projection candidates clauses 195555453729533517474318927503247162003052404279959181830503534777151713623471411233720893440 1015057850375188411974114978915641107853867337806896016966573597802078532670340858970608 cert166 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729533517474318927503247162003052404279959181830503534777151713623471411233720893440 1015057850375188411974114978915641107853867337806896016966573597802078532670340858970608 195555453729770659673076951071474635380350197115242678759098766652304522755519617323223482368 1015058087517387169997683206389018405646702621303824612198448750611210580876430361559536 ⟨267, of_decide_eq_true rfl⟩ cert167 cert168 (by decide +kernel) checked167 checked168
/-- The coverage subtree at node 221; `checked221` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert221 : Certificate 307 249 2458 := (.reject ⟨1569, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked221 : Certificate.checkMask projection candidates clauses 195555453729533517474429355444795811023651360373755614237742752520706439808354011621301682176 1015057850375188301546173430266620508897773541374488777748830043075893650069953278181872 cert221 = true := by
  decide +kernel
/-- The coverage subtree at node 165; `checked165` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert165 : Certificate 307 249 2458 := .split ⟨236, of_decide_eq_true rfl⟩ cert166 cert221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked165 : Certificate.checkMask projection candidates clauses 195555453729533517474318927503247162003052404279959181830503534777151713623471411233720893440 1015057850375188301546173430266620508897773541374488777748830043075893650069953278181872 cert165 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729533517474318927503247162003052404279959181830503534777151713623471411233720893440 1015057850375188301546173430266620508897773541374488777748830043075893650069953278181872 195555453729533517474429355444795811023651360373755614237742752520706439808354011621301682176 1015057850375188411974114978915641107853867337806896016966573597802078532670340858970608 ⟨236, of_decide_eq_true rfl⟩ cert166 cert221 (by decide +kernel) checked166 checked221
/-- The coverage subtree at node 222; `checked222` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert222 : Certificate 307 249 2458 := (.reject ⟨1357, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked222 : Certificate.checkMask projection candidates clauses 195555453729533517474318927503253589755229440241061349678872899427561802435446542405062098944 1015057850375188301546173423838868331861812439206640408384179632987081674938781936976368 cert222 = true := by
  decide +kernel
/-- The coverage subtree at node 164; `checked164` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert164 : Certificate 307 249 2458 := .split ⟨202, of_decide_eq_true rfl⟩ cert165 cert222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked164 : Certificate.checkMask projection candidates clauses 195555453729533517474318927503247162003052404279959181830503534777151713623471411233720893440 1015057850375188301546173423838868331861812439206640408384179632987081674938781936976368 cert164 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729533517474318927503247162003052404279959181830503534777151713623471411233720893440 1015057850375188301546173423838868331861812439206640408384179632987081674938781936976368 195555453729533517474318927503253589755229440241061349678872899427561802435446542405062098944 1015057850375188301546173430266620508897773541374488777748830043075893650069953278181872 ⟨202, of_decide_eq_true rfl⟩ cert165 cert222 (by decide +kernel) checked165 checked222
/-- The coverage subtree at node 223; `checked223` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert223 : Certificate 307 249 2458 := (.reject ⟨1351, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked223 : Certificate.checkMask projection candidates clauses 195555453729533517474318927503260017507406476202163517527242264077971891247421673576403304448 1015057850375188301546173410983363977789890234870943669654878812809457724676439254565360 cert223 = true := by
  decide +kernel
/-- The coverage subtree at node 163; `checked163` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert163 : Certificate 307 249 2458 := .split ⟨203, of_decide_eq_true rfl⟩ cert164 cert223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked163 : Certificate.checkMask projection candidates clauses 195555453729533517474318927503247162003052404279959181830503534777151713623471411233720893440 1015057850375188301546173410983363977789890234870943669654878812809457724676439254565360 cert163 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729533517474318927503247162003052404279959181830503534777151713623471411233720893440 1015057850375188301546173410983363977789890234870943669654878812809457724676439254565360 195555453729533517474318927503260017507406476202163517527242264077971891247421673576403304448 1015057850375188301546173423838868331861812439206640408384179632987081674938781936976368 ⟨203, of_decide_eq_true rfl⟩ cert164 cert223 (by decide +kernel) checked164 checked223
/-- The coverage subtree at node 224; `checked224` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert224 : Certificate 307 249 2458 := (.reject ⟨297, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked224 : Certificate.checkMask projection candidates clauses 195555453729533517474318927503247162003052404279959181830503534777151713623471551971209248768 1015057850375188301546173410983363977789890234870943669654878812809457724535701766210032 cert224 = true := by
  decide +kernel
/-- The coverage subtree at node 162; `checked162` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert162 : Certificate 307 249 2458 := .split ⟨47, of_decide_eq_true rfl⟩ cert163 cert224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked162 : Certificate.checkMask projection candidates clauses 195555453729533517474318927503247162003052404279959181830503534777151713623471411233720893440 1015057850375188301546173410983363977789890234870943669654878812809457724535701766210032 cert162 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729533517474318927503247162003052404279959181830503534777151713623471411233720893440 1015057850375188301546173410983363977789890234870943669654878812809457724535701766210032 195555453729533517474318927503247162003052404279959181830503534777151713623471551971209248768 1015057850375188301546173410983363977789890234870943669654878812809457724676439254565360 ⟨47, of_decide_eq_true rfl⟩ cert163 cert224 (by decide +kernel) checked163 checked224
/-- The coverage subtree at node 225; `checked225` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert225 : Certificate 307 249 2458 := (.reject ⟨1253, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked225 : Certificate.checkMask projection candidates clauses 195555453729533517474318927503247162199211833510792955700371954252391289126670018873221971968 1015057850375188301546173410983167818360659401097073801235403573233954525928062265131504 cert225 = true := by
  decide +kernel
/-- The coverage subtree at node 161; `checked161` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert161 : Certificate 307 249 2458 := .split ⟨187, of_decide_eq_true rfl⟩ cert162 cert225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked161 : Certificate.checkMask projection candidates clauses 195555453729533517474318927503247162003052404279959181830503534777151713623471411233720893440 1015057850375188301546173410983167818360659401097073801235403573233954525928062265131504 cert161 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729533517474318927503247162003052404279959181830503534777151713623471411233720893440 1015057850375188301546173410983167818360659401097073801235403573233954525928062265131504 195555453729533517474318927503247162199211833510792955700371954252391289126670018873221971968 1015057850375188301546173410983363977789890234870943669654878812809457724535701766210032 ⟨187, of_decide_eq_true rfl⟩ cert162 cert225 (by decide +kernel) checked162 checked225
/-- The coverage subtree at node 226; `checked226` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert226 : Certificate 307 249 2458 := (.reject ⟨871, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked226 : Certificate.checkMask projection candidates clauses 195555453729533517474318927503247162003052404279959181841137358743431040606701867715963650048 1015057850375188301546173410983167818360659401097063167411437293906971295471580022374896 cert226 = true := by
  decide +kernel
/-- The coverage subtree at node 160; `checked160` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert160 : Certificate 307 249 2458 := .split ⟨123, of_decide_eq_true rfl⟩ cert161 cert226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked160 : Certificate.checkMask projection candidates clauses 195555453729533517474318927503247162003052404279959181830503534777151713623471411233720893440 1015057850375188301546173410983167818360659401097063167411437293906971295471580022374896 cert160 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729533517474318927503247162003052404279959181830503534777151713623471411233720893440 1015057850375188301546173410983167818360659401097063167411437293906971295471580022374896 195555453729533517474318927503247162003052404279959181841137358743431040606701867715963650048 1015057850375188301546173410983167818360659401097073801235403573233954525928062265131504 ⟨123, of_decide_eq_true rfl⟩ cert161 cert226 (by decide +kernel) checked161 checked226
/-- The coverage subtree at node 158; `checked158` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert158 : Certificate 307 249 2458 := .split ⟨212, of_decide_eq_true rfl⟩ cert159 cert160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked158 : Certificate.checkMask projection candidates clauses 195555453729533517474318927496665143773767580111339305100274132757220770160937091780326457344 1015057850375188301546173410983167818360659401097063167411437293906971295471580022374896 cert158 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729533517474318927496665143773767580111339305100274132757220770160937091780326457344 1015057850375188301546173410983167818360659401097063167411437293906971295471580022374896 195555453729533517474318927503247162003052404279959181830503534777151713623471411233720893440 1015057850375188301546179993001397103184828020973793396813457224850433829791033416810992 ⟨212, of_decide_eq_true rfl⟩ cert159 cert160 (by decide +kernel) checked159 checked160
/-- The coverage subtree at node 227; `checked227` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert227 : Certificate 307 249 2458 := (.reject ⟨1426, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked227 : Certificate.checkMask projection candidates clauses 195555453729533517474318928339163477122225073694683526569637591308381533365329981814814277632 1015057850375188301545330912649819360867076056875593803952886133143766902581545534554608 cert227 = true := by
  decide +kernel
/-- The coverage subtree at node 157; `checked157` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert157 : Certificate 307 249 2458 := .split ⟨219, of_decide_eq_true rfl⟩ cert158 cert227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked157 : Certificate.checkMask projection candidates clauses 195555453729533517474318927496665143773767580111339305100274132757220770160937091780326457344 1015057850375188301545330912649819360867076056875593803952886133143766902581545534554608 cert157 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729533517474318927496665143773767580111339305100274132757220770160937091780326457344 1015057850375188301545330912649819360867076056875593803952886133143766902581545534554608 195555453729533517474318928339163477122225073694683526569637591308381533365329981814814277632 1015057850375188301546173410983167818360659401097063167411437293906971295471580022374896 ⟨219, of_decide_eq_true rfl⟩ cert158 cert227 (by decide +kernel) checked158 checked227
/-- The coverage subtree at node 228; `checked228` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert228 : Certificate 307 249 2458 := (.reject ⟨1404, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked228 : Certificate.checkMask projection candidates clauses 195555453729533517474318927601977435442324766809257332783944565076115865561486203034637434880 1015057850375188301545225600358150803680378138847910133520567238048366353470291223577072 cert228 = true := by
  decide +kernel
/-- The coverage subtree at node 156; `checked156` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert156 : Certificate 307 249 2458 := .split ⟨216, of_decide_eq_true rfl⟩ cert157 cert228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked156 : Certificate.checkMask projection candidates clauses 195555453729533517474318927496665143773767580111339305100274132757220770160937091780326457344 1015057850375188301545225600358150803680378138847910133520567238048366353470291223577072 cert156 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729533517474318927496665143773767580111339305100274132757220770160937091780326457344 1015057850375188301545225600358150803680378138847910133520567238048366353470291223577072 195555453729533517474318927601977435442324766809257332783944565076115865561486203034637434880 1015057850375188301545330912649819360867076056875593803952886133143766902581545534554608 ⟨216, of_decide_eq_true rfl⟩ cert157 cert228 (by decide +kernel) checked157 checked228
/-- The coverage subtree at node 229; `checked229` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert229 : Certificate 307 249 2458 := (.reject ⟨1394, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked229 : Certificate.checkMask projection candidates clauses 195555453729533517474318927509829180232337228448579058560732936797082657086005730687115329536 1015057850375188301545212436321692234032040899094449674716527376161441284831384434704880 cert229 = true := by
  decide +kernel
/-- The coverage subtree at node 155; `checked155` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert155 : Certificate 307 249 2458 := .split ⟨213, of_decide_eq_true rfl⟩ cert156 cert229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked155 : Certificate.checkMask projection candidates clauses 195555453729533517474318927496665143773767580111339305100274132757220770160937091780326457344 1015057850375188301545212436321692234032040899094449674716527376161441284831384434704880 cert155 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729533517474318927496665143773767580111339305100274132757220770160937091780326457344 1015057850375188301545212436321692234032040899094449674716527376161441284831384434704880 195555453729533517474318927509829180232337228448579058560732936797082657086005730687115329536 1015057850375188301545225600358150803680378138847910133520567238048366353470291223577072 ⟨213, of_decide_eq_true rfl⟩ cert156 cert229 (by decide +kernel) checked156 checked229
/-- The coverage subtree at node 230; `checked230` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert230 : Certificate 307 249 2458 := (.reject ⟨694, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked230 : Certificate.checkMask projection candidates clauses 195555453729533517474318927496665143773767580111339305100274132762172530318078612879922954240 1015057850375188301545212436321692234032040899094449674716522424401284143310284838207984 cert230 = true := by
  decide +kernel
/-- The coverage subtree at node 154; `checked154` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert154 : Certificate 307 249 2458 := .split ⟨92, of_decide_eq_true rfl⟩ cert155 cert230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked154 : Certificate.checkMask projection candidates clauses 195555453729533517474318927496665143773767580111339305100274132757220770160937091780326457344 1015057850375188301545212436321692234032040899094449674716522424401284143310284838207984 cert154 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729533517474318927496665143773767580111339305100274132757220770160937091780326457344 1015057850375188301545212436321692234032040899094449674716522424401284143310284838207984 195555453729533517474318927496665143773767580111339305100274132762172530318078612879922954240 1015057850375188301545212436321692234032040899094449674716527376161441284831384434704880 ⟨92, of_decide_eq_true rfl⟩ cert155 cert230 (by decide +kernel) checked155 checked230
/-- The coverage subtree at node 231; `checked231` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert231 : Certificate 307 249 2458 := (.reject ⟨590, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked231 : Certificate.checkMask projection candidates clauses 195555453729533517474318927496665143773767580111339305100274132757223188012576321038675869696 1015057850375188301545212436321692234032040899094449674716522421983432504081026488795632 cert231 = true := by
  decide +kernel
/-- The coverage subtree at node 153; `checked153` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert153 : Certificate 307 249 2458 := .split ⟨81, of_decide_eq_true rfl⟩ cert154 cert231
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked153 : Certificate.checkMask projection candidates clauses 195555453729533517474318927496665143773767580111339305100274132757220770160937091780326457344 1015057850375188301545212436321692234032040899094449674716522421983432504081026488795632 cert153 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729533517474318927496665143773767580111339305100274132757220770160937091780326457344 1015057850375188301545212436321692234032040899094449674716522421983432504081026488795632 195555453729533517474318927496665143773767580111339305100274132757223188012576321038675869696 1015057850375188301545212436321692234032040899094449674716522424401284143310284838207984 ⟨81, of_decide_eq_true rfl⟩ cert154 cert231 (by decide +kernel) checked154 checked231
/-- The coverage subtree at node 232; `checked232` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert232 : Certificate 307 249 2458 := (.reject ⟨10, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked232 : Certificate.checkMask projection candidates clauses 195555453729533517474318927496665143773767580111339305100274132757220770160937091780326457360 1015057850375188301545212436321692234032040899094449674716522421983432504081026488795616 cert232 = true := by
  decide +kernel
/-- The coverage subtree at node 152; `checked152` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert152 : Certificate 307 249 2458 := .split ⟨4, of_decide_eq_true rfl⟩ cert153 cert232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked152 : Certificate.checkMask projection candidates clauses 195555453729533517474318927496665143773767580111339305100274132757220770160937091780326457344 1015057850375188301545212436321692234032040899094449674716522421983432504081026488795616 cert152 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729533517474318927496665143773767580111339305100274132757220770160937091780326457344 1015057850375188301545212436321692234032040899094449674716522421983432504081026488795616 195555453729533517474318927496665143773767580111339305100274132757220770160937091780326457360 1015057850375188301545212436321692234032040899094449674716522421983432504081026488795632 ⟨4, of_decide_eq_true rfl⟩ cert153 cert232 (by decide +kernel) checked153 checked232
/-- The coverage subtree at node 233; `checked233` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert233 : Certificate 307 249 2458 := (.reject ⟨304, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked233 : Certificate.checkMask projection candidates clauses 195555453729533517474318927496665143773767580111339305100274132757220770160937373255303168000 1015057850375188301545212436321692234032040899094449674716522421983432503799551512084960 cert233 = true := by
  decide +kernel
/-- The coverage subtree at node 151; `checked151` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert151 : Certificate 307 249 2458 := .split ⟨48, of_decide_eq_true rfl⟩ cert152 cert233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked151 : Certificate.checkMask projection candidates clauses 195555453729533517474318927496665143773767580111339305100274132757220770160937091780326457344 1015057850375188301545212436321692234032040899094449674716522421983432503799551512084960 cert151 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729533517474318927496665143773767580111339305100274132757220770160937091780326457344 1015057850375188301545212436321692234032040899094449674716522421983432503799551512084960 195555453729533517474318927496665143773767580111339305100274132757220770160937373255303168000 1015057850375188301545212436321692234032040899094449674716522421983432504081026488795616 ⟨48, of_decide_eq_true rfl⟩ cert152 cert233 (by decide +kernel) checked152 checked233
/-- The coverage subtree at node 149; `checked149` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert149 : Certificate 307 249 2458 := .split ⟨268, of_decide_eq_true rfl⟩ cert150 cert151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked149 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311243083669006915151896840679601321279488 1015057850375188301545212436321692234032040899094449674716522421983432503799551512084960 cert149 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729059233076802880360210197019171994440772311243083669006915151896840679601321279488 1015057850375188301545212436321692234032040899094449674716522421983432503799551512084960 195555453729533517474318927496665143773767580111339305100274132757220770160937091780326457344 1015058324659585817592348891268446829617711466088306865180272727601696600211730517262816 ⟨268, of_decide_eq_true rfl⟩ cert150 cert151 (by decide +kernel) checked150 checked151
/-- The coverage subtree at node 147; `checked147` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert147 : Certificate 307 249 2458 := .split ⟨78, of_decide_eq_true rfl⟩ cert148 cert149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked147 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311243083669006914849665385775944027602944 1015057850375188301545212436321692234032040899094449674716522421983432503799551512084960 cert147 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729059233076802880360210197019171994440772311243083669006914849665385775944027602944 1015057850375188301545212436321692234032040899094449674716522421983432503799551512084960 195555453729059233076802880360210197019171994440772311243083669006915151896840679601321279488 1015057850375188301545212436321692234032040899094449674716522422285663958703208805761504 ⟨78, of_decide_eq_true rfl⟩ cert148 cert149 (by decide +kernel) checked148 checked149
/-- The coverage subtree at node 234; `checked234` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert234 : Certificate 307 249 2458 := (.reject ⟨801, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked234 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311243084318044022166518839342256068755456 1015057850375188301545212436321692234032040899094449674067485314666579050233239470932448 cert234 = true := by
  decide +kernel
/-- The coverage subtree at node 146; `checked146` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert146 : Certificate 307 249 2458 := .split ⟨109, of_decide_eq_true rfl⟩ cert147 cert234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked146 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311243083669006914849665385775944027602944 1015057850375188301545212436321692234032040899094449674067485314666579050233239470932448 cert146 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729059233076802880360210197019171994440772311243083669006914849665385775944027602944 1015057850375188301545212436321692234032040899094449674067485314666579050233239470932448 195555453729059233076802880360210197019171994440772311243084318044022166518839342256068755456 1015057850375188301545212436321692234032040899094449674716522421983432503799551512084960 ⟨109, of_decide_eq_true rfl⟩ cert147 cert234 (by decide +kernel) checked147 checked234
/-- The coverage subtree at node 235; `checked235` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert235 : Certificate 307 249 2458 := (.reject ⟨806, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked235 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311243084967081129483372292908568109907968 1015057850375188301545212436321692234032040899094449672769411100032872143100615388627424 cert235 = true := by
  decide +kernel
/-- The coverage subtree at node 145; `checked145` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert145 : Certificate 307 249 2458 := .split ⟨110, of_decide_eq_true rfl⟩ cert146 cert235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked145 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311243083669006914849665385775944027602944 1015057850375188301545212436321692234032040899094449672769411100032872143100615388627424 cert145 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729059233076802880360210197019171994440772311243083669006914849665385775944027602944 1015057850375188301545212436321692234032040899094449672769411100032872143100615388627424 195555453729059233076802880360210197019171994440772311243084967081129483372292908568109907968 1015057850375188301545212436321692234032040899094449674067485314666579050233239470932448 ⟨110, of_decide_eq_true rfl⟩ cert146 cert235 (by decide +kernel) checked146 checked235
/-- The coverage subtree at node 236; `checked236` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert236 : Certificate 307 249 2458 := (.reject ⟨1655, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked236 : Certificate.checkMask projection candidates clauses 195555453729059348868892117676405620590157003128680164513068334647478889122969783857157242880 1015057850259396212307896240898121249023352991241179688103770535993414559092702258987488 cert236 = true := by
  decide +kernel
/-- The coverage subtree at node 144; `checked144` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert144 : Certificate 307 249 2458 := .split ⟨256, of_decide_eq_true rfl⟩ cert145 cert236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked144 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311243083669006914849665385775944027602944 1015057850259396212307896240898121249023352991241179688103770535993414559092702258987488 cert144 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729059233076802880360210197019171994440772311243083669006914849665385775944027602944 1015057850259396212307896240898121249023352991241179688103770535993414559092702258987488 195555453729059348868892117676405620590157003128680164513068334647478889122969783857157242880 1015057850375188301545212436321692234032040899094449672769411100032872143100615388627424 ⟨256, of_decide_eq_true rfl⟩ cert145 cert236 (by decide +kernel) checked145 checked236
/-- The coverage subtree at node 237; `checked237` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert237 : Certificate 307 249 2458 := (.reject ⟨1378, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked237 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360415885088837145196041682390903337820037691648589973426946179072 1015057850259396212307896035210051583872597721870031868434957413151431354895219340411360 cert237 = true := by
  decide +kernel
/-- The coverage subtree at node 143; `checked143` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert143 : Certificate 307 249 2458 := .split ⟨207, of_decide_eq_true rfl⟩ cert144 cert237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked143 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311243083669006914849665385775944027602944 1015057850259396212307896035210051583872597721870031868434957413151431354895219340411360 cert143 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729059233076802880360210197019171994440772311243083669006914849665385775944027602944 1015057850259396212307896035210051583872597721870031868434957413151431354895219340411360 195555453729059233076802880360415885088837145196041682390903337820037691648589973426946179072 1015057850259396212307896240898121249023352991241179688103770535993414559092702258987488 ⟨207, of_decide_eq_true rfl⟩ cert144 cert237 (by decide +kernel) checked144 checked237
/-- The coverage subtree at node 238; `checked238` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert238 : Certificate 307 249 2458 := (.reject ⟨1367, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked238 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360261619036588282129589654030038586210195560161186825314757246976 1015057850259396212307895983788034167584908904527244913517754132440935553845848610767328 cert238 = true := by
  decide +kernel
/-- The coverage subtree at node 142; `checked142` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert142 : Certificate 307 249 2458 := .split ⟨205, of_decide_eq_true rfl⟩ cert143 cert238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked142 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311243083669006914849665385775944027602944 1015057850259396212307895983788034167584908904527244913517754132440935553845848610767328 cert142 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729059233076802880360210197019171994440772311243083669006914849665385775944027602944 1015057850259396212307895983788034167584908904527244913517754132440935553845848610767328 195555453729059233076802880360261619036588282129589654030038586210195560161186825314757246976 1015057850259396212307896035210051583872597721870031868434957413151431354895219340411360 ⟨205, of_decide_eq_true rfl⟩ cert143 cert238 (by decide +kernel) checked143 checked238
/-- The coverage subtree at node 239; `checked239` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert239 : Certificate 307 249 2458 := (.reject ⟨1336, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked239 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360211803957216253431047853205176010169517371868379558736862904320 1015057850259396212307895982181096123325918628985282821176591529918732560063055775465952 cert239 = true := by
  decide +kernel
/-- The coverage subtree at node 141; `checked141` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert141 : Certificate 307 249 2458 := .split ⟨200, of_decide_eq_true rfl⟩ cert142 cert239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked141 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311243083669006914849665385775944027602944 1015057850259396212307895982181096123325918628985282821176591529918732560063055775465952 cert141 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729059233076802880360210197019171994440772311243083669006914849665385775944027602944 1015057850259396212307895982181096123325918628985282821176591529918732560063055775465952 195555453729059233076802880360211803957216253431047853205176010169517371868379558736862904320 1015057850259396212307895983788034167584908904527244913517754132440935553845848610767328 ⟨200, of_decide_eq_true rfl⟩ cert142 cert239 (by decide +kernel) checked142 checked239
/-- The coverage subtree at node 139; `checked139` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert139 : Certificate 307 249 2458 := .split ⟨117, of_decide_eq_true rfl⟩ cert140 cert141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked139 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061492559872 1015057850259396212307895982181096123325918628985282821176591529918732560063055775465952 cert139 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061492559872 1015057850259396212307895982181096123325918628985282821176591529918732560063055775465952 195555453729059233076802880360210197019171994440772311243083669006914849665385775944027602944 1015057850259396212307895982181096123325918628985282987330091003033216673038938310509024 ⟨117, of_decide_eq_true rfl⟩ cert140 cert141 (by decide +kernel) checked140 checked141
/-- The coverage subtree at node 240; `checked240` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert240 : Certificate 307 249 2458 := (.reject ⟨56, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked240 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061492560128 1015057850259396212307895982181096123325918628985282821176591529918732560063055775465696 cert240 = true := by
  decide +kernel
/-- The coverage subtree at node 138; `checked138` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert138 : Certificate 307 249 2458 := .split ⟨8, of_decide_eq_true rfl⟩ cert139 cert240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked138 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061492559872 1015057850259396212307895982181096123325918628985282821176591529918732560063055775465696 cert138 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061492559872 1015057850259396212307895982181096123325918628985282821176591529918732560063055775465696 195555453729059233076802880360210197019171994440772311242917515507441735181272800061492560128 1015057850259396212307895982181096123325918628985282821176591529918732560063055775465952 ⟨8, of_decide_eq_true rfl⟩ cert139 cert240 (by decide +kernel) checked139 checked240
/-- The coverage subtree at node 241; `checked241` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert241 : Certificate 307 249 2458 := (.reject ⟨1181, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked241 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197025301976604235866676350903616042971915747756550226968576 1015057850259396212307895982181089993343755165429849387788482928681998085106567041056992 cert241 = true := by
  decide +kernel
/-- The coverage subtree at node 137; `checked137` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert137 : Certificate 307 249 2458 := .split ⟨182, of_decide_eq_true rfl⟩ cert138 cert241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked137 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061492559872 1015057850259396212307895982181089993343755165429849387788482928681998085106567041056992 cert137 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061492559872 1015057850259396212307895982181089993343755165429849387788482928681998085106567041056992 195555453729059233076802880360210197025301976604235866676350903616042971915747756550226968576 1015057850259396212307895982181096123325918628985282821176591529918732560063055775465696 ⟨182, of_decide_eq_true rfl⟩ cert138 cert241 (by decide +kernel) checked138 checked241
/-- The coverage subtree at node 242; `checked242` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert242 : Certificate 307 249 2458 := (.reject ⟨1105, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked242 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019172000286778860566529188322181066046404878685222731776 1015057850259396212307895982181089993337909158880525776115668189351132953027943310885088 cert242 = true := by
  decide +kernel
/-- The coverage subtree at node 136; `checked136` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert136 : Certificate 307 249 2458 := .split ⟨162, of_decide_eq_true rfl⟩ cert137 cert242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked136 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061492559872 1015057850259396212307895982181089993337909158880525776115668189351132953027943310885088 cert136 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061492559872 1015057850259396212307895982181089993337909158880525776115668189351132953027943310885088 195555453729059233076802880360210197019172000286778860566529188322181066046404878685222731776 1015057850259396212307895982181089993343755165429849387788482928681998085106567041056992 ⟨162, of_decide_eq_true rfl⟩ cert137 cert242 (by decide +kernel) checked137 checked242
/-- The coverage subtree at node 134; `checked134` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert134 : Certificate 307 249 2458 := .split ⟨19, of_decide_eq_true rfl⟩ cert135 cert136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked134 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061492035584 1015057850259396212307895982181089993337909158880525776115668189351132953027943310885088 cert134 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061492035584 1015057850259396212307895982181089993337909158880525776115668189351132953027943310885088 195555453729059233076802880360210197019171994440772311242917515507441735181272800061492559872 1015057850259396212307895982181089993337909158880525776115668189351132953027943311409376 ⟨19, of_decide_eq_true rfl⟩ cert135 cert136 (by decide +kernel) checked135 checked136
/-- The coverage subtree at node 132; `checked132` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert132 : Certificate 307 249 2458 := .split ⟨18, of_decide_eq_true rfl⟩ cert133 cert134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked132 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491773440 1015057850259396212307895982181089993337909158880525776115668189351132953027943310885088 cert132 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491773440 1015057850259396212307895982181089993337909158880525776115668189351132953027943310885088 195555453729059233076802880360210197019171994440772311242917515507441735181272800061492035584 1015057850259396212307895982181089993337909158880525776115668189351132953027943311147232 ⟨18, of_decide_eq_true rfl⟩ cert133 cert134 (by decide +kernel) checked133 checked134
/-- The coverage subtree at node 243; `checked243` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert243 : Certificate 307 249 2458 := (.reject ⟨955, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked243 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772398355203447267688381805172302594153906176 1015057850259396212307895982181089993337909158793413490183907942704509053525410648752352 cert243 = true := by
  decide +kernel
/-- The coverage subtree at node 131; `checked131` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert131 : Certificate 307 249 2458 := .split ⟨136, of_decide_eq_true rfl⟩ cert132 cert243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked131 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491773440 1015057850259396212307895982181089993337909158793413490183907942704509053525410648752352 cert131 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491773440 1015057850259396212307895982181089993337909158793413490183907942704509053525410648752352 195555453729059233076802880360210197019171994440772398355203447267688381805172302594153906176 1015057850259396212307895982181089993337909158880525776115668189351132953027943310885088 ⟨136, of_decide_eq_true rfl⟩ cert132 cert243 (by decide +kernel) checked132 checked243
/-- The coverage subtree at node 244; `checked244` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert244 : Certificate 307 249 2458 := (.reject ⟨885, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked244 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311583199882428380198644647407493259984896 1015057850259396212307895982181089993337909158793073207816987004241045678917978880540896 cert244 = true := by
  decide +kernel
/-- The coverage subtree at node 130; `checked130` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert130 : Certificate 307 249 2458 := .split ⟨128, of_decide_eq_true rfl⟩ cert131 cert244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked130 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491773440 1015057850259396212307895982181089993337909158793073207816987004241045678917978880540896 cert130 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491773440 1015057850259396212307895982181089993337909158793073207816987004241045678917978880540896 195555453729059233076802880360210197019171994440772311583199882428380198644647407493259984896 1015057850259396212307895982181089993337909158793413490183907942704509053525410648752352 ⟨128, of_decide_eq_true rfl⟩ cert131 cert244 (by decide +kernel) checked131 checked244
/-- The coverage subtree at node 245; `checked245` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert245 : Certificate 307 249 2458 := (.reject ⟨878, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked245 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311413058698967910966912960103777375879168 1015057850259396212307895982181089993337909158792903066633526535009313991614262996435168 cert245 = true := by
  decide +kernel
/-- The coverage subtree at node 129; `checked129` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert129 : Certificate 307 249 2458 := .split ⟨127, of_decide_eq_true rfl⟩ cert130 cert245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked129 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491773440 1015057850259396212307895982181089993337909158792903066633526535009313991614262996435168 cert129 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491773440 1015057850259396212307895982181089993337909158792903066633526535009313991614262996435168 195555453729059233076802880360210197019171994440772311413058698967910966912960103777375879168 1015057850259396212307895982181089993337909158793073207816987004241045678917978880540896 ⟨127, of_decide_eq_true rfl⟩ cert130 cert245 (by decide +kernel) checked130 checked245
/-- The coverage subtree at node 246; `checked246` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert246 : Certificate 307 249 2458 := (.reject ⟨755, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked246 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311242917535789851338832943224008743059456 1015057850259396212307895982181089993337909158792903066613244125405662321190315745149152 cert246 = true := by
  decide +kernel
/-- The coverage subtree at node 128; `checked128` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert128 : Certificate 307 249 2458 := .split ⟨104, of_decide_eq_true rfl⟩ cert129 cert246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked128 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491773440 1015057850259396212307895982181089993337909158792903066613244125405662321190315745149152 cert128 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491773440 1015057850259396212307895982181089993337909158792903066613244125405662321190315745149152 195555453729059233076802880360210197019171994440772311242917535789851338832943224008743059456 1015057850259396212307895982181089993337909158792903066633526535009313991614262996435168 ⟨104, of_decide_eq_true rfl⟩ cert129 cert246 (by decide +kernel) checked129 checked246
/-- The coverage subtree at node 247; `checked247` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert247 : Certificate 307 249 2458 := (.reject ⟨725, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked247 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311242917518042742935637731603054898184192 1015057850259396212307895982181089993337909158792903066610708824205205862387322338738400 cert247 = true := by
  decide +kernel
/-- The coverage subtree at node 127; `checked127` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert127 : Certificate 307 249 2458 := .split ⟨101, of_decide_eq_true rfl⟩ cert128 cert247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked127 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491773440 1015057850259396212307895982181089993337909158792903066610708824205205862387322338738400 cert127 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491773440 1015057850259396212307895982181089993337909158792903066610708824205205862387322338738400 195555453729059233076802880360210197019171994440772311242917518042742935637731603054898184192 1015057850259396212307895982181089993337909158792903066613244125405662321190315745149152 ⟨101, of_decide_eq_true rfl⟩ cert128 cert247 (by decide +kernel) checked128 checked247
/-- The coverage subtree at node 248; `checked248` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert248 : Certificate 307 249 2458 := (.reject ⟨204, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked248 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272801161003401216 1015057850259396212307895982181089993337909158792903066610708824205205862386222827110624 cert248 = true := by
  decide +kernel
/-- The coverage subtree at node 126; `checked126` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert126 : Certificate 307 249 2458 := .split ⟨40, of_decide_eq_true rfl⟩ cert127 cert248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked126 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491773440 1015057850259396212307895982181089993337909158792903066610708824205205862386222827110624 cert126 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491773440 1015057850259396212307895982181089993337909158792903066610708824205205862386222827110624 195555453729059233076802880360210197019171994440772311242917515507441735181272801161003401216 1015057850259396212307895982181089993337909158792903066610708824205205862387322338738400 ⟨40, of_decide_eq_true rfl⟩ cert127 cert248 (by decide +kernel) checked127 checked248
/-- The coverage subtree at node 249; `checked249` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert249 : Certificate 307 249 2458 := (.reject ⟨202, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked249 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800611247587328 1015057850259396212307895982181089993337909158792903066610708824205205862385673071296736 cert249 = true := by
  decide +kernel
/-- The coverage subtree at node 125; `checked125` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert125 : Certificate 307 249 2458 := .split ⟨39, of_decide_eq_true rfl⟩ cert126 cert249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked125 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491773440 1015057850259396212307895982181089993337909158792903066610708824205205862385673071296736 cert125 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491773440 1015057850259396212307895982181089993337909158792903066610708824205205862385673071296736 195555453729059233076802880360210197019171994440772311242917515507441735181272800611247587328 1015057850259396212307895982181089993337909158792903066610708824205205862386222827110624 ⟨39, of_decide_eq_true rfl⟩ cert126 cert249 (by decide +kernel) checked126 checked249
/-- The coverage subtree at node 250; `checked250` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert250 : Certificate 307 249 2458 := (.reject ⟨93, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked250 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491838976 1015057850259396212307895982181089993337909158792903066610708824205205862385673071231200 cert250 = true := by
  decide +kernel
/-- The coverage subtree at node 124; `checked124` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert124 : Certificate 307 249 2458 := .split ⟨16, of_decide_eq_true rfl⟩ cert125 cert250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked124 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491773440 1015057850259396212307895982181089993337909158792903066610708824205205862385673071231200 cert124 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491773440 1015057850259396212307895982181089993337909158792903066610708824205205862385673071231200 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491838976 1015057850259396212307895982181089993337909158792903066610708824205205862385673071296736 ⟨16, of_decide_eq_true rfl⟩ cert125 cert250 (by decide +kernel) checked125 checked250
/-- The coverage subtree at node 251; `checked251` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert251 : Certificate 307 249 2458 := (.reject ⟨31, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked251 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491773568 1015057850259396212307895982181089993337909158792903066610708824205205862385673071231072 cert251 = true := by
  decide +kernel
/-- The coverage subtree at node 123; `checked123` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert123 : Certificate 307 249 2458 := .split ⟨7, of_decide_eq_true rfl⟩ cert124 cert251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked123 : Certificate.checkMask projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491773440 1015057850259396212307895982181089993337909158792903066610708824205205862385673071231072 cert123 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491773440 1015057850259396212307895982181089993337909158792903066610708824205205862385673071231072 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491773568 1015057850259396212307895982181089993337909158792903066610708824205205862385673071231200 ⟨7, of_decide_eq_true rfl⟩ cert124 cert251 (by decide +kernel) checked124 checked251
/-- The coverage subtree at node 49; `checked49` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert49 : Certificate 307 249 2458 := .split ⟨269, of_decide_eq_true rfl⟩ cert50 cert123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked49 : Certificate.checkMask projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015057850259396212307895982181089993337909158792903066610708824205205862385673071231072 cert49 = true := by
  exact Certificate.checkMask_split projection candidates clauses 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 1015057850259396212307895982181089993337909158792903066610708824205205862385673071231072 195555453729059233076802880360210197019171994440772311242917515507441735181272800061491773440 1015058798828191244402168892074599184509250292780617447538209435441734055210031081586784 ⟨269, of_decide_eq_true rfl⟩ cert50 cert123 (by decide +kernel) checked50 checked123
/-- The coverage subtree at node 47; `checked47` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert47 : Certificate 307 249 2458 := .split ⟨306, of_decide_eq_true rfl⟩ cert48 cert49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked47 : Certificate.checkMask projection candidates clauses 65185151242703554760590262029100101202686845905018403487823599248150095468226426507743985664 1015057850259396212307895982181089993337909158792903066610708824205205862385673071231072 cert47 = true := by
  exact Certificate.checkMask_split projection candidates clauses 65185151242703554760590262029100101202686845905018403487823599248150095468226426507743985664 1015057850259396212307895982181089993337909158792903066610708824205205862385673071231072 195555453728110664281770786087300303509980823099638323528536588006830498653079975703481417728 130371317543257368917392831954182383397287315103778712943779599467504608390715934868808663136 ⟨306, of_decide_eq_true rfl⟩ cert48 cert49 (by decide +kernel) checked48 checked49
/-- The coverage subtree at node 45; `checked45` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert45 : Certificate 307 249 2458 := .split ⟨305, of_decide_eq_true rfl⟩ cert46 cert47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked45 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651909875269632 1015057850259396212307895982181089993337909158792903066610708824205205862385673071231072 cert45 = true := by
  exact Certificate.checkMask_split projection candidates clauses 49039857307708443467467104868809893875799651909875269632 1015057850259396212307895982181089993337909158792903066610708824205205862385673071231072 65185151242703554760590262029100101202686845905018403487823599248150095468226426507743985664 65186166300553814156802569925082282243640326506468752923423105088164406798289160270939947104 ⟨305, of_decide_eq_true rfl⟩ cert46 cert47 (by decide +kernel) checked46 checked47
/-- The coverage subtree at node 252; `checked252` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert252 : Certificate 307 249 2458 := (.reject ⟨1528, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked252 : Certificate.checkMask projection candidates clauses 3450873173395330933574685639581980193330423295979069077233171987169280 1015057850259396208857022808785808099620531227654390340385154338120012584804410959331424 cert252 = true := by
  decide +kernel
/-- The coverage subtree at node 44; `checked44` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert44 : Certificate 307 249 2458 := .split ⟨231, of_decide_eq_true rfl⟩ cert45 cert252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked44 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651909875269632 1015057850259396208857022808785808099620531227654390340385154338120012584804410959331424 cert44 = true := by
  exact Certificate.checkMask_split projection candidates clauses 49039857307708443467467104868809893875799651909875269632 1015057850259396208857022808785808099620531227654390340385154338120012584804410959331424 3450873173395330933574685639581980193330423295979069077233171987169280 1015057850259396212307895982181089993337909158792903066610708824205205862385673071231072 ⟨231, of_decide_eq_true rfl⟩ cert45 cert252 (by decide +kernel) checked45 checked252
/-- The coverage subtree at node 253; `checked253` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert253 : Certificate 307 249 2458 := (.reject ⟨1671, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked253 : Certificate.checkMask projection candidates clauses 14821387422376473014217135120969359913662025504306861006944446552664790469181440 1015057835438008786480549794568722018508479022435832303183162141069441831791530365419616 cert253 = true := by
  decide +kernel
/-- The coverage subtree at node 43; `checked43` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert43 : Certificate 307 249 2458 := .split ⟨263, of_decide_eq_true rfl⟩ cert44 cert253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked43 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651909875269632 1015057835438008786480549794568722018508479022435832303183162141069441831791530365419616 cert43 = true := by
  exact Certificate.checkMask_split projection candidates clauses 49039857307708443467467104868809893875799651909875269632 1015057835438008786480549794568722018508479022435832303183162141069441831791530365419616 14821387422376473014217135120969359913662025504306861006944446552664790469181440 1015057850259396208857022808785808099620531227654390340385154338120012584804410959331424 ⟨263, of_decide_eq_true rfl⟩ cert44 cert253 (by decide +kernel) checked44 checked253
/-- The coverage subtree at node 254; `checked254` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert254 : Certificate 307 249 2458 := (.reject ⟨810, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked254 : Certificate.checkMask projection candidates clauses 49039857307708443467469701017239161289613917158039879680 1015057835438008786480549794568722018508479022435832300587013711802028017526282200809568 cert254 = true := by
  decide +kernel
/-- The coverage subtree at node 42; `checked42` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert42 : Certificate 307 249 2458 := .split ⟨111, of_decide_eq_true rfl⟩ cert43 cert254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked42 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651909875269632 1015057835438008786480549794568722018508479022435832300587013711802028017526282200809568 cert42 = true := by
  exact Certificate.checkMask_split projection candidates clauses 49039857307708443467467104868809893875799651909875269632 1015057835438008786480549794568722018508479022435832300587013711802028017526282200809568 49039857307708443467469701017239161289613917158039879680 1015057835438008786480549794568722018508479022435832303183162141069441831791530365419616 ⟨111, of_decide_eq_true rfl⟩ cert43 cert254 (by decide +kernel) checked43 checked254
/-- The coverage subtree at node 255; `checked255` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert255 : Certificate 307 249 2458 := (.reject ⟨1846, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked255 : Certificate.checkMask projection candidates clauses 994646472819573284310764496293690720058220010038162901985796763680194793676976626335744 20411362618435502169785298275080338307566720841136865706085758015709023501215449743456 cert255 = true := by
  decide +kernel
/-- The coverage subtree at node 41; `checked41` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert41 : Certificate 307 249 2458 := .split ⟨289, of_decide_eq_true rfl⟩ cert42 cert255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked41 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651909875269632 20411362618435502169785298275080338307566720841136865706085758015709023501215449743456 cert41 = true := by
  exact Certificate.checkMask_split projection candidates clauses 49039857307708443467467104868809893875799651909875269632 20411362618435502169785298275080338307566720841136865706085758015709023501215449743456 994646472819573284310764496293690720058220010038162901985796763680194793676976626335744 1015057835438008786480549794568722018508479022435832300587013711802028017526282200809568 ⟨289, of_decide_eq_true rfl⟩ cert42 cert255 (by decide +kernel) checked42 checked255
/-- The coverage subtree at node 256; `checked256` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert256 : Certificate 307 249 2458 := (.reject ⟨1816, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked256 : Certificate.checkMask projection candidates clauses 15541351137805832567355695254637191110446963155884583274883309171787033933551543255040 4870011480629669602429603020492187054427466128719749536071258737797789219573781758048 cert256 = true := by
  decide +kernel
/-- The coverage subtree at node 40; `checked40` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert40 : Certificate 307 249 2458 := .split ⟨283, of_decide_eq_true rfl⟩ cert41 cert256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked40 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651909875269632 4870011480629669602429603020492187054427466128719749536071258737797789219573781758048 cert40 = true := by
  exact Certificate.checkMask_split projection candidates clauses 49039857307708443467467104868809893875799651909875269632 4870011480629669602429603020492187054427466128719749536071258737797789219573781758048 15541351137805832567355695254637191110446963155884583274883309171787033933551543255040 20411362618435502169785298275080338307566720841136865706085758015709023501215449743456 ⟨283, of_decide_eq_true rfl⟩ cert41 cert256 (by decide +kernel) checked41 checked256
/-- The coverage subtree at node 257; `checked257` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert257 : Certificate 307 249 2458 := (.reject ⟨186, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked257 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651927055138816 4870011480629669602429603020492187054427466128719749536071258737797789219556601888864 cert257 = true := by
  decide +kernel
/-- The coverage subtree at node 39; `checked39` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert39 : Certificate 307 249 2458 := .split ⟨34, of_decide_eq_true rfl⟩ cert40 cert257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked39 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651909875269632 4870011480629669602429603020492187054427466128719749536071258737797789219556601888864 cert39 = true := by
  exact Certificate.checkMask_split projection candidates clauses 49039857307708443467467104868809893875799651909875269632 4870011480629669602429603020492187054427466128719749536071258737797789219556601888864 49039857307708443467467104868809893875799651927055138816 4870011480629669602429603020492187054427466128719749536071258737797789219573781758048 ⟨34, of_decide_eq_true rfl⟩ cert40 cert257 (by decide +kernel) checked40 checked257
/-- The coverage subtree at node 258; `checked258` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert258 : Certificate 307 249 2458 := (.reject ⟨1798, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked258 : Certificate.checkMask projection candidates clauses 3885337784451458141838923813696077670592522121571746147372434713353608222320292265984 984673696178211460590679206845149241142652450615470493567633918319980649146184892512 cert258 = true := by
  decide +kernel
/-- The coverage subtree at node 38; `checked38` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert38 : Certificate 307 249 2458 := .split ⟨281, of_decide_eq_true rfl⟩ cert39 cert258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked38 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651909875269632 984673696178211460590679206845149241142652450615470493567633918319980649146184892512 cert38 = true := by
  exact Certificate.checkMask_split projection candidates clauses 49039857307708443467467104868809893875799651909875269632 984673696178211460590679206845149241142652450615470493567633918319980649146184892512 3885337784451458141838923813696077670592522121571746147372434713353608222320292265984 4870011480629669602429603020492187054427466128719749536071258737797789219556601888864 ⟨281, of_decide_eq_true rfl⟩ cert39 cert258 (by decide +kernel) checked39 checked258
/-- The coverage subtree at node 259; `checked259` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert259 : Certificate 307 249 2458 := (.reject ⟨1794, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked259 : Certificate.checkMask projection candidates clauses 971334446112864535459730953460799310628911862993536865494716098745251794512479518720 13339250065346925130948253433389787821449031089400732941727713450528506543580643424 cert259 = true := by
  decide +kernel
/-- The coverage subtree at node 37; `checked37` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert37 : Certificate 307 249 2458 := .split ⟨279, of_decide_eq_true rfl⟩ cert38 cert259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked37 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651909875269632 13339250065346925130948253433389787821449031089400732941727713450528506543580643424 cert37 = true := by
  exact Certificate.checkMask_split projection candidates clauses 49039857307708443467467104868809893875799651909875269632 13339250065346925130948253433389787821449031089400732941727713450528506543580643424 971334446112864535459730953460799310628911862993536865494716098745251794512479518720 984673696178211460590679206845149241142652450615470493567633918319980649146184892512 ⟨279, of_decide_eq_true rfl⟩ cert38 cert259 (by decide +kernel) checked38 checked259
/-- The coverage subtree at node 260; `checked260` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert260 : Certificate 307 249 2458 := (.reject ⟨1770, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked260 : Certificate.checkMask projection candidates clauses 3794275180128377091639574085804542672244394324990814871254839988570949341916692480 9544974885218548039308679396625102456913080231877022939282767337757209111539220576 cert260 = true := by
  decide +kernel
/-- The coverage subtree at node 36; `checked36` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert36 : Certificate 307 249 2458 := .split ⟨271, of_decide_eq_true rfl⟩ cert37 cert260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked36 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651909875269632 9544974885218548039308679396625102456913080231877022939282767337757209111539220576 cert36 = true := by
  exact Certificate.checkMask_split projection candidates clauses 49039857307708443467467104868809893875799651909875269632 9544974885218548039308679396625102456913080231877022939282767337757209111539220576 3794275180128377091639574085804542672244394324990814871254839988570949341916692480 13339250065346925130948253433389787821449031089400732941727713450528506543580643424 ⟨271, of_decide_eq_true rfl⟩ cert37 cert260 (by decide +kernel) checked37 checked260
/-- The coverage subtree at node 261; `checked261` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert261 : Certificate 307 249 2458 := (.reject ⟨1767, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked261 : Certificate.checkMask projection candidates clauses 7588550360256754183279148122569228036780345182514524873699786101342246773958115328 1956424524961793856029531323095731727841178516829602934392875112214614247456374880 cert261 = true := by
  decide +kernel
/-- The coverage subtree at node 35; `checked35` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert35 : Certificate 307 249 2458 := .split ⟨272, of_decide_eq_true rfl⟩ cert36 cert261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked35 : Certificate.checkMask projection candidates clauses 49039857307708443467467104868809893875799651909875269632 1956424524961793856029531323095731727841178516829602934392875112214614247456374880 cert35 = true := by
  exact Certificate.checkMask_split projection candidates clauses 49039857307708443467467104868809893875799651909875269632 1956424524961793856029531323095731727841178516829602934392875112214614247456374880 7588550360256754183279148122569228036780345182514524873699786101342246773958115328 9544974885218548039308679396625102456913080231877022939282767337757209111539220576 ⟨272, of_decide_eq_true rfl⟩ cert36 cert261 (by decide +kernel) checked36 checked261
/-- The coverage subtree at node 33; `checked33` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert33 : Certificate 307 249 2458 := .split ⟨185, of_decide_eq_true rfl⟩ cert34 cert35
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked33 : Certificate.checkMask projection candidates clauses 0 1956424524961793856029531323095731727841178516829602934392875112214614247456374880 cert33 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1956424524961793856029531323095731727841178516829602934392875112214614247456374880 49039857307708443467467104868809893875799651909875269632 1956424524961793856029531372135589035549621984296707803202768988014266157331644512 ⟨185, of_decide_eq_true rfl⟩ cert34 cert35 (by decide +kernel) checked34 checked35
/-- The coverage subtree at node 262; `checked262` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert262 : Certificate 307 249 2458 := (.reject ⟨699, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked262 : Certificate.checkMask projection candidates clauses 9903520314283042199192993792 1956424524961793856029531323095731727841178516829602924489354797931572048263381088 cert262 = true := by
  decide +kernel
/-- The coverage subtree at node 32; `checked32` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert32 : Certificate 307 249 2458 := .split ⟨93, of_decide_eq_true rfl⟩ cert33 cert262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked32 : Certificate.checkMask projection candidates clauses 0 1956424524961793856029531323095731727841178516829602924489354797931572048263381088 cert32 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1956424524961793856029531323095731727841178516829602924489354797931572048263381088 9903520314283042199192993792 1956424524961793856029531323095731727841178516829602934392875112214614247456374880 ⟨93, of_decide_eq_true rfl⟩ cert33 cert262 (by decide +kernel) checked33 checked262
/-- The coverage subtree at node 263; `checked263` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert263 : Certificate 307 249 2458 := (.reject ⟨1690, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked263 : Certificate.checkMask projection candidates clauses 59285549689505892056868344324448208820874232148807968788202283012051522375647232 1897138975272287963972662978771283519020304284680794955701152514919520525887733856 cert263 = true := by
  decide +kernel
/-- The coverage subtree at node 31; `checked31` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert31 : Certificate 307 249 2458 := .split ⟨265, of_decide_eq_true rfl⟩ cert32 cert263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked31 : Certificate.checkMask projection candidates clauses 0 1897138975272287963972662978771283519020304284680794955701152514919520525887733856 cert31 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897138975272287963972662978771283519020304284680794955701152514919520525887733856 59285549689505892056868344324448208820874232148807968788202283012051522375647232 1956424524961793856029531323095731727841178516829602924489354797931572048263381088 ⟨265, of_decide_eq_true rfl⟩ cert32 cert263 (by decide +kernel) checked32 checked263
/-- The coverage subtree at node 264; `checked264` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert264 : Certificate 307 249 2458 := (.reject ⟨1638, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked264 : Certificate.checkMask projection candidates clauses 904625697166532776746648320380374280103671755200316906558262375061821325312 1897138070646590797439886232122963138646024181009039755384245956657145464066408544 cert264 = true := by
  decide +kernel
/-- The coverage subtree at node 30; `checked30` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert30 : Certificate 307 249 2458 := .split ⟨249, of_decide_eq_true rfl⟩ cert31 cert264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked30 : Certificate.checkMask projection candidates clauses 0 1897138070646590797439886232122963138646024181009039755384245956657145464066408544 cert30 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897138070646590797439886232122963138646024181009039755384245956657145464066408544 904625697166532776746648320380374280103671755200316906558262375061821325312 1897138975272287963972662978771283519020304284680794955701152514919520525887733856 ⟨249, of_decide_eq_true rfl⟩ cert31 cert264 (by decide +kernel) checked31 checked264
/-- The coverage subtree at node 265; `checked265` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert265 : Certificate 307 249 2458 := (.reject ⟨1634, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked265 : Certificate.checkMask projection candidates clauses 452312848583266388373324160190187140051835877600158453279131187530910662656 1897137618333742214173497858798802948458884129173162155225792677525957933155745888 cert265 = true := by
  decide +kernel
/-- The coverage subtree at node 29; `checked29` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert29 : Certificate 307 249 2458 := .split ⟨248, of_decide_eq_true rfl⟩ cert30 cert265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked29 : Certificate.checkMask projection candidates clauses 0 1897137618333742214173497858798802948458884129173162155225792677525957933155745888 cert29 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137618333742214173497858798802948458884129173162155225792677525957933155745888 452312848583266388373324160190187140051835877600158453279131187530910662656 1897138070646590797439886232122963138646024181009039755384245956657145464066408544 ⟨248, of_decide_eq_true rfl⟩ cert30 cert265 (by decide +kernel) checked30 checked265
/-- The coverage subtree at node 266; `checked266` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert266 : Certificate 307 249 2458 := (.reject ⟨1602, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked266 : Certificate.checkMask projection candidates clauses 28269553036454149273332760011886696253239742350009903329945699220681916416 1897137590064189177719348585466042936572187875933419805215889347580258712473829472 cert266 = true := by
  decide +kernel
/-- The coverage subtree at node 28; `checked28` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert28 : Certificate 307 249 2458 := .split ⟨244, of_decide_eq_true rfl⟩ cert29 cert266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked28 : Certificate.checkMask projection candidates clauses 0 1897137590064189177719348585466042936572187875933419805215889347580258712473829472 cert28 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064189177719348585466042936572187875933419805215889347580258712473829472 28269553036454149273332760011886696253239742350009903329945699220681916416 1897137618333742214173497858798802948458884129173162155225792677525957933155745888 ⟨244, of_decide_eq_true rfl⟩ cert29 cert266 (by decide +kernel) checked29 checked266
/-- The coverage subtree at node 267; `checked267` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert267 : Certificate 307 249 2458 := (.reject ⟨1184, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked267 : Certificate.checkMask projection candidates clauses 12259964326927110866866776217202473468949912977468817408 1897137590064189177719348573206078609645077009066643588013415878630345735005012064 cert267 = true := by
  decide +kernel
/-- The coverage subtree at node 27; `checked27` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert27 : Certificate 307 249 2458 := .split ⟨183, of_decide_eq_true rfl⟩ cert28 cert267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked27 : Certificate.checkMask projection candidates clauses 0 1897137590064189177719348573206078609645077009066643588013415878630345735005012064 cert27 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064189177719348573206078609645077009066643588013415878630345735005012064 12259964326927110866866776217202473468949912977468817408 1897137590064189177719348585466042936572187875933419805215889347580258712473829472 ⟨183, of_decide_eq_true rfl⟩ cert28 cert267 (by decide +kernel) checked28 checked267
/-- The coverage subtree at node 268; `checked268` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert268 : Certificate 307 249 2458 := (.reject ⟨401, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked268 : Certificate.checkMask projection candidates clauses 72057594037927936 1897137590064189177719348573206078609645077009066643588013415878558288140967084128 cert268 = true := by
  decide +kernel
/-- The coverage subtree at node 26; `checked26` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert26 : Certificate 307 249 2458 := .split ⟨56, of_decide_eq_true rfl⟩ cert27 cert268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked26 : Certificate.checkMask projection candidates clauses 0 1897137590064189177719348573206078609645077009066643588013415878558288140967084128 cert26 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064189177719348573206078609645077009066643588013415878558288140967084128 72057594037927936 1897137590064189177719348573206078609645077009066643588013415878630345735005012064 ⟨56, of_decide_eq_true rfl⟩ cert27 cert268 (by decide +kernel) checked27 checked268
/-- The coverage subtree at node 269; `checked269` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert269 : Certificate 307 249 2458 := (.reject ⟨21, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked269 : Certificate.checkMask projection candidates clauses 64 1897137590064189177719348573206078609645077009066643588013415878558288140967084064 cert269 = true := by
  decide +kernel
/-- The coverage subtree at node 25; `checked25` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert25 : Certificate 307 249 2458 := .split ⟨6, of_decide_eq_true rfl⟩ cert26 cert269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked25 : Certificate.checkMask projection candidates clauses 0 1897137590064189177719348573206078609645077009066643588013415878558288140967084064 cert25 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064189177719348573206078609645077009066643588013415878558288140967084064 64 1897137590064189177719348573206078609645077009066643588013415878558288140967084128 ⟨6, of_decide_eq_true rfl⟩ cert26 cert269 (by decide +kernel) checked26 checked269
/-- The coverage subtree at node 270; `checked270` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert270 : Certificate 307 249 2458 := (.reject ⟨18, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked270 : Certificate.checkMask projection candidates clauses 32 1897137590064189177719348573206078609645077009066643588013415878558288140967084032 cert270 = true := by
  decide +kernel
/-- The coverage subtree at node 24; `checked24` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert24 : Certificate 307 249 2458 := .split ⟨5, of_decide_eq_true rfl⟩ cert25 cert270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked24 : Certificate.checkMask projection candidates clauses 0 1897137590064189177719348573206078609645077009066643588013415878558288140967084032 cert24 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064189177719348573206078609645077009066643588013415878558288140967084032 32 1897137590064189177719348573206078609645077009066643588013415878558288140967084064 ⟨5, of_decide_eq_true rfl⟩ cert25 cert270 (by decide +kernel) checked25 checked270
/-- The coverage subtree at node 271; `checked271` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert271 : Certificate 307 249 2458 := (.reject ⟨1420, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked271 : Certificate.checkMask projection candidates clauses 421249166674228746791672110734681729275580381602196445017243910144 1897137590064188756470181898977331817972966274384914312433034276361843123723173888 cert271 = true := by
  decide +kernel
/-- The coverage subtree at node 23; `checked23` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert23 : Certificate 307 249 2458 := .split ⟨218, of_decide_eq_true rfl⟩ cert24 cert271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked23 : Certificate.checkMask projection candidates clauses 0 1897137590064188756470181898977331817972966274384914312433034276361843123723173888 cert23 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188756470181898977331817972966274384914312433034276361843123723173888 421249166674228746791672110734681729275580381602196445017243910144 1897137590064189177719348573206078609645077009066643588013415878558288140967084032 ⟨218, of_decide_eq_true rfl⟩ cert24 cert271 (by decide +kernel) checked24 checked271
/-- The coverage subtree at node 272; `checked272` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert272 : Certificate 307 249 2458 := (.reject ⟨904, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked272 : Certificate.checkMask projection candidates clauses 2722258935367507707706996859454145691648 1897137590064188756470181898977331817972963552125978944925326569364983669577482240 cert272 = true := by
  decide +kernel
/-- The coverage subtree at node 22; `checked22` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert22 : Certificate 307 249 2458 := .split ⟨131, of_decide_eq_true rfl⟩ cert23 cert272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked22 : Certificate.checkMask projection candidates clauses 0 1897137590064188756470181898977331817972963552125978944925326569364983669577482240 cert22 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188756470181898977331817972963552125978944925326569364983669577482240 2722258935367507707706996859454145691648 1897137590064188756470181898977331817972966274384914312433034276361843123723173888 ⟨131, of_decide_eq_true rfl⟩ cert23 cert272 (by decide +kernel) checked23 checked272
/-- The coverage subtree at node 273; `checked273` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert273 : Certificate 307 249 2458 := (.reject ⟨1412, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked273 : Certificate.checkMask projection candidates clauses 210624583337114373395836055367340864637790190801098222508621955072 1897137590064188545845598561862958422136908184785114307135135768266761160955527168 cert273 = true := by
  decide +kernel
/-- The coverage subtree at node 21; `checked21` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert21 : Certificate 307 249 2458 := .split ⟨217, of_decide_eq_true rfl⟩ cert22 cert273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked21 : Certificate.checkMask projection candidates clauses 0 1897137590064188545845598561862958422136908184785114307135135768266761160955527168 cert21 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545845598561862958422136908184785114307135135768266761160955527168 210624583337114373395836055367340864637790190801098222508621955072 1897137590064188756470181898977331817972963552125978944925326569364983669577482240 ⟨217, of_decide_eq_true rfl⟩ cert22 cert273 (by decide +kernel) checked22 checked273
/-- The coverage subtree at node 274; `checked274` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert274 : Certificate 307 249 2458 := (.reject ⟨1364, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked274 : Certificate.checkMask projection candidates clauses 25711008708143844408671393477458601640355247900524685364822016 1897137590064188545819887553154814577728236791307655705494780520366236475590705152 cert274 = true := by
  decide +kernel
/-- The coverage subtree at node 20; `checked20` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert20 : Certificate 307 249 2458 := .split ⟨204, of_decide_eq_true rfl⟩ cert21 cert274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked20 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819887553154814577728236791307655705494780520366236475590705152 cert20 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819887553154814577728236791307655705494780520366236475590705152 25711008708143844408671393477458601640355247900524685364822016 1897137590064188545845598561862958422136908184785114307135135768266761160955527168 ⟨204, of_decide_eq_true rfl⟩ cert21 cert274 (by decide +kernel) checked21 checked274
/-- The coverage subtree at node 275; `checked275` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert275 : Certificate 307 249 2458 := (.reject ⟨1300, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked275 : Certificate.checkMask projection candidates clauses 100433627766186892221372630771322662657637687111424552206336 1897137590064188545819787119527048390836015418676884382832122882679125051038498816 cert275 = true := by
  decide +kernel
/-- The coverage subtree at node 19; `checked19` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert19 : Certificate 307 249 2458 := .split ⟨196, of_decide_eq_true rfl⟩ cert20 cert275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked19 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787119527048390836015418676884382832122882679125051038498816 cert19 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787119527048390836015418676884382832122882679125051038498816 100433627766186892221372630771322662657637687111424552206336 1897137590064188545819887553154814577728236791307655705494780520366236475590705152 ⟨196, of_decide_eq_true rfl⟩ cert20 cert275 (by decide +kernel) checked20 checked275
/-- The coverage subtree at node 276; `checked276` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert276 : Certificate 307 249 2458 := (.reject ⟨656, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked276 : Certificate.checkMask projection candidates clauses 77371252455336267181195264 1897137590064188545819787119527048390836015418676884382754751630223788783857303552 cert276 = true := by
  decide +kernel
/-- The coverage subtree at node 18; `checked18` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert18 : Certificate 307 249 2458 := .split ⟨86, of_decide_eq_true rfl⟩ cert19 cert276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked18 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787119527048390836015418676884382754751630223788783857303552 cert18 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787119527048390836015418676884382754751630223788783857303552 77371252455336267181195264 1897137590064188545819787119527048390836015418676884382832122882679125051038498816 ⟨86, of_decide_eq_true rfl⟩ cert19 cert276 (by decide +kernel) checked19 checked276
/-- The coverage subtree at node 277; `checked277` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert277 : Certificate 307 249 2458 := (.reject ⟨1242, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked277 : Certificate.checkMask projection candidates clauses 98079714615416886934934209737619787751599303819750539264 1897137590064188545819787021447333775419128483742674645134963878624484964106764288 cert277 = true := by
  decide +kernel
/-- The coverage subtree at node 17; `checked17` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert17 : Certificate 307 249 2458 := .split ⟨186, of_decide_eq_true rfl⟩ cert18 cert277
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked17 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787021447333775419128483742674645134963878624484964106764288 cert17 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787021447333775419128483742674645134963878624484964106764288 98079714615416886934934209737619787751599303819750539264 1897137590064188545819787119527048390836015418676884382754751630223788783857303552 ⟨186, of_decide_eq_true rfl⟩ cert18 cert277 (by decide +kernel) checked18 checked277
/-- The coverage subtree at node 278; `checked278` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert278 : Certificate 307 249 2458 := (.reject ⟨672, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked278 : Certificate.checkMask projection candidates clauses 618970019642690137449562112 1897137590064188545819787021447333775419128483742674644515993858981794826657202176 cert278 = true := by
  decide +kernel
/-- The coverage subtree at node 16; `checked16` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert16 : Certificate 307 249 2458 := .split ⟨89, of_decide_eq_true rfl⟩ cert17 cert278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked16 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787021447333775419128483742674644515993858981794826657202176 cert16 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787021447333775419128483742674644515993858981794826657202176 618970019642690137449562112 1897137590064188545819787021447333775419128483742674645134963878624484964106764288 ⟨89, of_decide_eq_true rfl⟩ cert17 cert278 (by decide +kernel) checked17 checked278
/-- The coverage subtree at node 279; `checked279` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert279 : Certificate 307 249 2458 := (.reject ⟨287, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked279 : Certificate.checkMask projection candidates clauses 35184372088832 1897137590064188545819787021447333775419128483742674644515993858981759642285113344 cert279 = true := by
  decide +kernel
/-- The coverage subtree at node 15; `checked15` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert15 : Certificate 307 249 2458 := .split ⟨45, of_decide_eq_true rfl⟩ cert16 cert279
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked15 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787021447333775419128483742674644515993858981759642285113344 cert15 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787021447333775419128483742674644515993858981759642285113344 35184372088832 1897137590064188545819787021447333775419128483742674644515993858981794826657202176 ⟨45, of_decide_eq_true rfl⟩ cert16 cert279 (by decide +kernel) checked16 checked279
/-- The coverage subtree at node 280; `checked280` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert280 : Certificate 307 249 2458 := (.reject ⟨1178, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked280 : Certificate.checkMask projection candidates clauses 3064991081731777716716694054300618367237478244367204352 1897137590064188545819787018382342693687350767025980590215375491744281397917908992 cert280 = true := by
  decide +kernel
/-- The coverage subtree at node 14; `checked14` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert14 : Certificate 307 249 2458 := .split ⟨181, of_decide_eq_true rfl⟩ cert15 cert280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked14 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787018382342693687350767025980590215375491744281397917908992 cert14 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787018382342693687350767025980590215375491744281397917908992 3064991081731777716716694054300618367237478244367204352 1897137590064188545819787021447333775419128483742674644515993858981759642285113344 ⟨181, of_decide_eq_true rfl⟩ cert15 cert280 (by decide +kernel) checked15 checked280
/-- The coverage subtree at node 281; `checked281` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert281 : Certificate 307 249 2458 := (.reject ⟨281, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked281 : Certificate.checkMask projection candidates clauses 17592186044416 1897137590064188545819787018382342693687350767025980590215375491744263805731864576 cert281 = true := by
  decide +kernel
/-- The coverage subtree at node 13; `checked13` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert13 : Certificate 307 249 2458 := .split ⟨44, of_decide_eq_true rfl⟩ cert14 cert281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked13 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787018382342693687350767025980590215375491744263805731864576 cert13 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787018382342693687350767025980590215375491744263805731864576 17592186044416 1897137590064188545819787018382342693687350767025980590215375491744281397917908992 ⟨44, of_decide_eq_true rfl⟩ cert14 cert281 (by decide +kernel) checked14 checked281
/-- The coverage subtree at node 282; `checked282` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert282 : Certificate 307 249 2458 := (.reject ⟨1047, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked282 : Certificate.checkMask projection candidates clauses 11417981541647679048466287755595961091061972992 1897137590064188545819787018382342682269369225378301541749087736148302714669891584 cert282 = true := by
  decide +kernel
/-- The coverage subtree at node 12; `checked12` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert12 : Certificate 307 249 2458 := .split ⟨153, of_decide_eq_true rfl⟩ cert13 cert282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked12 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787018382342682269369225378301541749087736148302714669891584 cert12 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787018382342682269369225378301541749087736148302714669891584 11417981541647679048466287755595961091061972992 1897137590064188545819787018382342693687350767025980590215375491744263805731864576 ⟨153, of_decide_eq_true rfl⟩ cert13 cert282 (by decide +kernel) checked13 checked282
/-- The coverage subtree at node 283; `checked283` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert283 : Certificate 307 249 2458 := (.reject ⟨993, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked283 : Certificate.checkMask projection candidates clauses 1393796574908163946345982392040522594123776 1897137590064188545819787018382342682267975428803393377802741753756262192075767808 cert283 = true := by
  decide +kernel
/-- The coverage subtree at node 11; `checked11` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert11 : Certificate 307 249 2458 := .split ⟨140, of_decide_eq_true rfl⟩ cert12 cert283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked11 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787018382342682267975428803393377802741753756262192075767808 cert11 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787018382342682267975428803393377802741753756262192075767808 1393796574908163946345982392040522594123776 1897137590064188545819787018382342682269369225378301541749087736148302714669891584 ⟨140, of_decide_eq_true rfl⟩ cert12 cert283 (by decide +kernel) checked12 checked283
/-- The coverage subtree at node 284; `checked284` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert284 : Certificate 307 249 2458 := (.reject ⟨683, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked284 : Certificate.checkMask projection candidates clauses 1237940039285380274899124224 1897137590064188545819787018382342682267975428803393376564801714470881917176643584 cert284 = true := by
  decide +kernel
/-- The coverage subtree at node 10; `checked10` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert10 : Certificate 307 249 2458 := .split ⟨90, of_decide_eq_true rfl⟩ cert11 cert284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked10 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787018382342682267975428803393376564801714470881917176643584 cert10 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787018382342682267975428803393376564801714470881917176643584 1237940039285380274899124224 1897137590064188545819787018382342682267975428803393377802741753756262192075767808 ⟨90, of_decide_eq_true rfl⟩ cert11 cert284 (by decide +kernel) checked11 checked284
/-- The coverage subtree at node 285; `checked285` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert285 : Certificate 307 249 2458 := (.reject ⟨830, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked285 : Certificate.checkMask projection candidates clauses 41538374868278621028243970633760768 1897137590064188545819787018382342682267975428761855001696523093442637946542882816 cert285 = true := by
  decide +kernel
/-- The coverage subtree at node 9; `checked9` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert9 : Certificate 307 249 2458 := .split ⟨115, of_decide_eq_true rfl⟩ cert10 cert285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked9 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001696523093442637946542882816 cert9 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001696523093442637946542882816 41538374868278621028243970633760768 1897137590064188545819787018382342682267975428803393376564801714470881917176643584 ⟨115, of_decide_eq_true rfl⟩ cert10 cert285 (by decide +kernel) checked10 checked285
/-- The coverage subtree at node 286; `checked286` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert286 : Certificate 307 249 2458 := (.reject ⟨670, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked286 : Certificate.checkMask projection candidates clauses 309485009821345068724781056 1897137590064188545819787018382342682267975428761855001387038083621292877818101760 cert286 = true := by
  decide +kernel
/-- The coverage subtree at node 8; `checked8` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert8 : Certificate 307 249 2458 := .split ⟨88, of_decide_eq_true rfl⟩ cert9 cert286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked8 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001387038083621292877818101760 cert8 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001387038083621292877818101760 309485009821345068724781056 1897137590064188545819787018382342682267975428761855001696523093442637946542882816 ⟨88, of_decide_eq_true rfl⟩ cert9 cert286 (by decide +kernel) checked9 checked286
/-- The coverage subtree at node 287; `checked287` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert287 : Certificate 307 249 2458 := (.reject ⟨663, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked287 : Certificate.checkMask projection candidates clauses 154742504910672534362390528 1897137590064188545819787018382342682267975428761855001232295578710620343455711232 cert287 = true := by
  decide +kernel
/-- The coverage subtree at node 7; `checked7` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert7 : Certificate 307 249 2458 := .split ⟨87, of_decide_eq_true rfl⟩ cert8 cert287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked7 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001232295578710620343455711232 cert7 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001232295578710620343455711232 154742504910672534362390528 1897137590064188545819787018382342682267975428761855001387038083621292877818101760 ⟨87, of_decide_eq_true rfl⟩ cert8 cert287 (by decide +kernel) checked8 checked287
/-- The coverage subtree at node 288; `checked288` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert288 : Certificate 307 249 2458 := (.reject ⟨604, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked288 : Certificate.checkMask projection candidates clauses 9671406556917033397649408 1897137590064188545819787018382342682267975428761855001222624172153703310058061824 cert288 = true := by
  decide +kernel
/-- The coverage subtree at node 6; `checked6` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert6 : Certificate 307 249 2458 := .split ⟨83, of_decide_eq_true rfl⟩ cert7 cert288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked6 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001222624172153703310058061824 cert6 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001222624172153703310058061824 9671406556917033397649408 1897137590064188545819787018382342682267975428761855001232295578710620343455711232 ⟨83, of_decide_eq_true rfl⟩ cert7 cert288 (by decide +kernel) checked7 checked288
/-- The coverage subtree at node 289; `checked289` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert289 : Certificate 307 249 2458 := (.reject ⟨573, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked289 : Certificate.checkMask projection candidates clauses 151115727451828646838272 1897137590064188545819787018382342682267975428761855001222473056426251481411223552 cert289 = true := by
  decide +kernel
/-- The coverage subtree at node 5; `checked5` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert5 : Certificate 307 249 2458 := .split ⟨77, of_decide_eq_true rfl⟩ cert6 cert289
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked5 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001222473056426251481411223552 cert5 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001222473056426251481411223552 151115727451828646838272 1897137590064188545819787018382342682267975428761855001222624172153703310058061824 ⟨77, of_decide_eq_true rfl⟩ cert6 cert289 (by decide +kernel) checked6 checked289
/-- The coverage subtree at node 290; `checked290` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert290 : Certificate 307 249 2458 := (.reject ⟨395, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked290 : Certificate.checkMask projection candidates clauses 36028797018963968 1897137590064188545819787018382342682267975428761855001222473056390222684392259584 cert290 = true := by
  decide +kernel
/-- The coverage subtree at node 4; `checked4` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert4 : Certificate 307 249 2458 := .split ⟨55, of_decide_eq_true rfl⟩ cert5 cert290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked4 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001222473056390222684392259584 cert4 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001222473056390222684392259584 36028797018963968 1897137590064188545819787018382342682267975428761855001222473056426251481411223552 ⟨55, of_decide_eq_true rfl⟩ cert5 cert290 (by decide +kernel) checked5 checked290
/-- The coverage subtree at node 291; `checked291` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert291 : Certificate 307 249 2458 := (.reject ⟨374, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked291 : Certificate.checkMask projection candidates clauses 4503599627370496 1897137590064188545819787018382342682267975428761855001222473056385719084764889088 cert291 = true := by
  decide +kernel
/-- The coverage subtree at node 3; `checked3` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert3 : Certificate 307 249 2458 := .split ⟨52, of_decide_eq_true rfl⟩ cert4 cert291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked3 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001222473056385719084764889088 cert3 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001222473056385719084764889088 4503599627370496 1897137590064188545819787018382342682267975428761855001222473056390222684392259584 ⟨52, of_decide_eq_true rfl⟩ cert4 cert291 (by decide +kernel) checked4 checked291
/-- The coverage subtree at node 292; `checked292` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert292 : Certificate 307 249 2458 := (.reject ⟨294, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked292 : Certificate.checkMask projection candidates clauses 70368744177664 1897137590064188545819787018382342682267975428761855001222473056385648716020711424 cert292 = true := by
  decide +kernel
/-- The coverage subtree at node 2; `checked2` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert2 : Certificate 307 249 2458 := .split ⟨46, of_decide_eq_true rfl⟩ cert3 cert292
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked2 : Certificate.checkMask projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001222473056385648716020711424 cert2 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1897137590064188545819787018382342682267975428761855001222473056385648716020711424 70368744177664 1897137590064188545819787018382342682267975428761855001222473056385719084764889088 ⟨46, of_decide_eq_true rfl⟩ cert3 cert292 (by decide +kernel) checked3 checked292
/-- The coverage subtree at node 294; `checked294` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert294 : Certificate 307 249 2458 := (.reject ⟨1751, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked294 : Certificate.checkMask projection candidates clauses 1897137590064188545819787018382342682267975428761855001222473056385648716020711424 137438953472 cert294 = true := by
  decide +kernel
/-- The coverage subtree at node 296; `checked296` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert296 : Certificate 307 249 2458 := (.reject ⟨194, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked296 : Certificate.checkMask projection candidates clauses 1897137590064188545819787018382342682267975428761855001222473056385648853459664896 948568795032094272909893509191171341133987714380927500611236528192824358010355712 cert296 = true := by
  decide +kernel
/-- The coverage subtree at node 298; `checked298` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert298 : Certificate 307 249 2458 := (.reject ⟨1731, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked298 : Certificate.checkMask projection candidates clauses 2845706385096282818729680527573514023401963143142782501833709584578473211470020608 302231454903657293676544 cert298 = true := by
  decide +kernel
/-- The coverage subtree at node 300; `checked300` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert300 : Certificate 307 249 2458 := (.reject ⟨583, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked300 : Certificate.checkMask projection candidates clauses 2845706385096282818729680527573514023401963143142782501834011816033376868763697152 474284397516047136454946754595585670566993857190463750305618264096412179005177856 cert300 = true := by
  decide +kernel
/-- The coverage subtree at node 302; `checked302` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert302 : Certificate 307 249 2458 := (.reject ⟨1732, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked302 : Certificate.checkMask projection candidates clauses 3319990782612329955184627282169099693968957000333246252139630080129789047768875008 6582018229284824168619876730229402019930943462534319453394436096 cert302 = true := by
  decide +kernel
/-- The coverage subtree at node 304; `checked304` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert304 : Certificate 307 249 2458 := (.reject ⟨1733, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked304 : Certificate.checkMask projection candidates clauses 3319990782612329961766645511453923862588833730562648272070573542664108501163311104 237142198758023568227473377297792835283496928595231875152809132048206089502588928 cert304 = true := by
  decide +kernel
/-- The coverage subtree at node 306; `checked306` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert306 : Certificate 307 249 2458 := (.reject ⟨1752, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked306 : Certificate.checkMask projection candidates clauses 3557132981370353529994118888751716697872330659157880147223382674712314590665900032 5575186299632655785383929568162090376495104 cert306 = true := by
  decide +kernel
/-- The coverage subtree at node 308; `checked308` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert308 : Certificate 307 249 2458 := (.reject ⟨995, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked308 : Certificate.checkMask projection candidates clauses 3557132981370353529994118888751716697877905845457512803008766604280476681042395136 22300745198530623141535718272648361505980416 cert308 = true := by
  decide +kernel
/-- The coverage subtree at node 310; `checked310` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert310 : Certificate 307 249 2458 := (.reject ⟨996, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked310 : Certificate.checkMask projection candidates clauses 3557132981370353529994118888751716697900206590656043426150302322553125042548375552 178405961588244985132285746181186892047843328 cert310 = true := by
  decide +kernel
/-- The coverage subtree at node 312; `checked312` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert312 : Certificate 307 249 2458 := (.reject ⟨1001, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked312 : Certificate.checkMask projection candidates clauses 3557132981370353529994118888751716698078612552244288411282588068734311934596218880 248661618204893321077691124073410420050228075398673858720231988446579748506266687766528 cert312 = true := by
  decide +kernel
/-- The coverage subtree at node 314; `checked314` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert314 : Certificate 307 249 2458 := (.reject ⟨1009, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked314 : Certificate.checkMask projection candidates clauses 248665175337874691431221118192299171766926154011226103008643271034648482818201283985408 274877906944 cert314 = true := by
  decide +kernel
/-- The coverage subtree at node 316; `checked316` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert316 : Certificate 307 249 2458 := (.reject ⟨1011, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked316 : Certificate.checkMask projection candidates clauses 248665175337874691431221118192299171766926154011226103008643271034648482818476161892352 8148143905337944345073782753637512644205873574663745002544561797417525199053346824733589504 cert316 = true := by
  decide +kernel
/-- The coverage subtree at node 318; `checked318` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert318 : Certificate 307 249 2458 := (.reject ⟨1013, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked318 : Certificate.checkMask projection candidates clauses 8148392570513282219765213974755704943377640500817756228647570440688559847536165300895481856 7957171782556586274486115970349133441607298412757563479047423630290551952200534008528896 cert318 = true := by
  decide +kernel
/-- The coverage subtree at node 320; `checked320` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert320 : Certificate 307 249 2458 := (.reject ⟨1753, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked320 : Certificate.checkMask projection candidates clauses 8156349742295838806039700090726054076819247799230513792126617864318850399488365834904010752 356811923176489970264571492362373784095686656 cert320 = true := by
  decide +kernel
/-- The coverage subtree at node 322; `checked322` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert322 : Certificate 307 249 2458 := (.reject ⟨1755, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked322 : Certificate.checkMask projection candidates clauses 8156349742295838806039700090726054076819247799587325715303107834583421891850739618999697408 23384026197294446691258957323460528314494920687616 cert322 = true := by
  decide +kernel
/-- The coverage subtree at node 324; `checked324` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert324 : Certificate 307 249 2458 := (.reject ⟨1118, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked324 : Certificate.checkMask projection candidates clauses 8156349742295838806039700090726054076819271183613523009749799093540745352379054113920385024 3291009114642412084309938365114701009965471731267159726697218048 cert324 = true := by
  decide +kernel
/-- The coverage subtree at node 326; `checked326` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert326 : Certificate 307 249 2458 := (.reject ⟨1388, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked326 : Certificate.checkMask projection candidates clauses 8156349742295838806039700094017063191461683267923461374864500103506217083646213840617603072 113078212145816597093331040047546785012958969400039613319782796882727665664 cert326 = true := by
  decide +kernel
/-- The coverage subtree at node 328; `checked328` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert328 : Certificate 307 249 2458 := (.reject ⟨1756, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked328 : Certificate.checkMask projection candidates clauses 8156349742295838919117912239833660284792723315470246387823469503545830403429010723345268736 13164036458569648337239753460458804039861886925068638906788872192 cert328 = true := by
  decide +kernel
/-- The coverage subtree at node 330; `checked330` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert330 : Certificate 307 249 2458 := (.reject ⟨1757, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked330 : Certificate.checkMask projection candidates clauses 8156349742295838919117912252997696743362371652709999848282273543407717328497649630134140928 107839786668602559178668060348078522694548577690162289924414440996864 cert330 = true := by
  decide +kernel
/-- The coverage subtree at node 345; `checked345` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert345 : Certificate 307 249 2458 := (.reject ⟨973, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked345 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 87128568997526786897689872942349766950912 cert345 = true := by
  decide +kernel
/-- The coverage subtree at node 347; `checked347` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert347 : Certificate 307 249 2458 := (.reject ⟨106, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked347 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575399936 87128568997526786897689872942349767213056 cert347 = true := by
  decide +kernel
/-- The coverage subtree at node 354; `checked354` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert354 : Certificate 307 249 2458 := (.reject ⟨1268, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked354 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575924224 59285549689505892056868417884234170383670458343795609755247876191872634247512064 cert354 = true := by
  decide +kernel
/-- The coverage subtree at node 360; `checked360` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert360 : Certificate 307 249 2458 := (.reject ⟨2369, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked360 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365394961407628478791394272072960795301366587225954451193856 65185159013438410796291021640436956123201552695267533401216841728089781025395292501262270464 cert360 = true := by
  decide +kernel
/-- The coverage subtree at node 362; `checked362` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert362 : Certificate 307 249 2458 := (.reject ⟨1738, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked362 : Certificate.checkMask projection candidates clauses 73341500984999393679708282121884466548608396225788751414628567340135502959014000552319909888 7770734856035700759611336854969554564097957573381026500848222693917081493785928597504 cert362 = true := by
  decide +kernel
/-- The coverage subtree at node 364; `checked364` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert364 : Certificate 307 249 2458 := (.reject ⟨2417, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked364 : Certificate.checkMask projection candidates clauses 73341500984999393679708282121884466548608396225788751414794720839608617443126976434854952960 130370310256141965556881283669537057276848541292577493421573336107429982617822067099130986496 cert364 = true := by
  decide +kernel
/-- The coverage subtree at node 396; `checked396` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert396 : Certificate 307 249 2458 := (.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨189, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1265, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨208, of_decide_eq_true rfl⟩)
(.accept ⟨209, of_decide_eq_true rfl⟩))
(.reject ⟨1711, of_decide_eq_true rfl⟩))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1370, of_decide_eq_true rfl⟩))
(.reject ⟨695, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.reject ⟨570, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1548, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1549, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨1002, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨999, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨1004, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1550, of_decide_eq_true rfl⟩)
(.split ⟨258, of_decide_eq_true rfl⟩
(.reject ⟨1761, of_decide_eq_true rfl⟩)
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨212, of_decide_eq_true rfl⟩)
(.accept ⟨213, of_decide_eq_true rfl⟩))
(.reject ⟨1880, of_decide_eq_true rfl⟩))))))))
(.reject ⟨1038, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩)))))
(.reject ⟨706, of_decide_eq_true rfl⟩))
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨1264, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨61, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1561, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨195, of_decide_eq_true rfl⟩
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨150, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨173, of_decide_eq_true rfl⟩
(.split ⟨227, of_decide_eq_true rfl⟩
(.split ⟨222, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨244, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1780, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1781, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1782, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1783, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1785, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨104, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨105, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨299, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨210, of_decide_eq_true rfl⟩)
(.accept ⟨211, of_decide_eq_true rfl⟩))
(.reject ⟨1883, of_decide_eq_true rfl⟩))
(.reject ⟨1876, of_decide_eq_true rfl⟩))
(.reject ⟨1874, of_decide_eq_true rfl⟩))
(.reject ⟨1711, of_decide_eq_true rfl⟩))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1854, of_decide_eq_true rfl⟩))
(.reject ⟨1370, of_decide_eq_true rfl⟩))
(.reject ⟨695, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1779, of_decide_eq_true rfl⟩))
(.reject ⟨1231, of_decide_eq_true rfl⟩))
(.reject ⟨1610, of_decide_eq_true rfl⟩))
(.reject ⟨1603, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.reject ⟨1596, of_decide_eq_true rfl⟩))
(.reject ⟨1599, of_decide_eq_true rfl⟩))
(.reject ⟨1528, of_decide_eq_true rfl⟩))
(.reject ⟨1567, of_decide_eq_true rfl⟩))
(.reject ⟨714, of_decide_eq_true rfl⟩))
(.reject ⟨655, of_decide_eq_true rfl⟩))
(.reject ⟨47, of_decide_eq_true rfl⟩))
(.reject ⟨1565, of_decide_eq_true rfl⟩))
(.reject ⟨1515, of_decide_eq_true rfl⟩))
(.reject ⟨1148, of_decide_eq_true rfl⟩))
(.reject ⟨1097, of_decide_eq_true rfl⟩))
(.reject ⟨1086, of_decide_eq_true rfl⟩))
(.reject ⟨1057, of_decide_eq_true rfl⟩))
(.reject ⟨1020, of_decide_eq_true rfl⟩))
(.reject ⟨1015, of_decide_eq_true rfl⟩))
(.reject ⟨1140, of_decide_eq_true rfl⟩))
(.reject ⟨1293, of_decide_eq_true rfl⟩))
(.reject ⟨1229, of_decide_eq_true rfl⟩)))
(.reject ⟨1405, of_decide_eq_true rfl⟩))
(.reject ⟨5, of_decide_eq_true rfl⟩))
(.reject ⟨1402, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1094, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨875, of_decide_eq_true rfl⟩))
(.reject ⟨692, of_decide_eq_true rfl⟩))
(.reject ⟨87, of_decide_eq_true rfl⟩))
(.reject ⟨1560, of_decide_eq_true rfl⟩))
(.reject ⟨20, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨400, of_decide_eq_true rfl⟩))
(.reject ⟨458, of_decide_eq_true rfl⟩))
(.reject ⟨1559, of_decide_eq_true rfl⟩))
(.reject ⟨1357, of_decide_eq_true rfl⟩))
(.reject ⟨1354, of_decide_eq_true rfl⟩))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨471, of_decide_eq_true rfl⟩))
(.reject ⟨1558, of_decide_eq_true rfl⟩))
(.reject ⟨570, of_decide_eq_true rfl⟩))
(.reject ⟨1550, of_decide_eq_true rfl⟩))
(.reject ⟨1136, of_decide_eq_true rfl⟩))
(.reject ⟨1047, of_decide_eq_true rfl⟩))
(.reject ⟨829, of_decide_eq_true rfl⟩))
(.reject ⟨798, of_decide_eq_true rfl⟩))
(.reject ⟨1397, of_decide_eq_true rfl⟩))
(.reject ⟨1384, of_decide_eq_true rfl⟩)))
(.reject ⟨1620, of_decide_eq_true rfl⟩))
(.reject ⟨1297, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨1063, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨1064, of_decide_eq_true rfl⟩)
(.split ⟨255, of_decide_eq_true rfl⟩
(.reject ⟨1067, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨1069, of_decide_eq_true rfl⟩)
(.split ⟨224, of_decide_eq_true rfl⟩
(.reject ⟨120, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.reject ⟨1764, of_decide_eq_true rfl⟩)
(.split ⟨218, of_decide_eq_true rfl⟩
(.reject ⟨311, of_decide_eq_true rfl⟩)
(.split ⟨230, of_decide_eq_true rfl⟩
(.reject ⟨1427, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨1451, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨304, of_decide_eq_true rfl⟩)
(.split ⟨281, of_decide_eq_true rfl⟩
(.reject ⟨314, of_decide_eq_true rfl⟩)
(.split ⟨289, of_decide_eq_true rfl⟩
(.reject ⟨810, of_decide_eq_true rfl⟩)
(.split ⟨172, of_decide_eq_true rfl⟩
(.reject ⟨1453, of_decide_eq_true rfl⟩)
(.split ⟨257, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨1863, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨999, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1006, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨1004, of_decide_eq_true rfl⟩)
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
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
(.reject ⟨1872, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1265, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨304, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨215, of_decide_eq_true rfl⟩)
(.accept ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨1711, of_decide_eq_true rfl⟩))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1370, of_decide_eq_true rfl⟩))
(.reject ⟨695, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1548, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1550, of_decide_eq_true rfl⟩)
(.split ⟨258, of_decide_eq_true rfl⟩
(.reject ⟨1761, of_decide_eq_true rfl⟩)
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨219, of_decide_eq_true rfl⟩)
(.accept ⟨220, of_decide_eq_true rfl⟩))
(.reject ⟨1880, of_decide_eq_true rfl⟩))))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨1038, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩))))
(.reject ⟨126, of_decide_eq_true rfl⟩))
(.reject ⟨1908, of_decide_eq_true rfl⟩))
(.reject ⟨709, of_decide_eq_true rfl⟩)))
(.reject ⟨706, of_decide_eq_true rfl⟩))
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨1264, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨61, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1561, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨195, of_decide_eq_true rfl⟩
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨150, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨173, of_decide_eq_true rfl⟩
(.split ⟨227, of_decide_eq_true rfl⟩
(.split ⟨222, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1780, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1781, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1782, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1783, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1785, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨104, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨105, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨299, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨217, of_decide_eq_true rfl⟩)
(.accept ⟨218, of_decide_eq_true rfl⟩))
(.reject ⟨1883, of_decide_eq_true rfl⟩))
(.reject ⟨1876, of_decide_eq_true rfl⟩))
(.reject ⟨1874, of_decide_eq_true rfl⟩))
(.reject ⟨1711, of_decide_eq_true rfl⟩))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1854, of_decide_eq_true rfl⟩))
(.reject ⟨1370, of_decide_eq_true rfl⟩))
(.reject ⟨695, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1779, of_decide_eq_true rfl⟩))
(.reject ⟨1231, of_decide_eq_true rfl⟩))
(.reject ⟨1610, of_decide_eq_true rfl⟩))
(.reject ⟨714, of_decide_eq_true rfl⟩))
(.reject ⟨655, of_decide_eq_true rfl⟩))
(.reject ⟨47, of_decide_eq_true rfl⟩))
(.reject ⟨1565, of_decide_eq_true rfl⟩))
(.reject ⟨1515, of_decide_eq_true rfl⟩))
(.reject ⟨1148, of_decide_eq_true rfl⟩))
(.reject ⟨1097, of_decide_eq_true rfl⟩))
(.reject ⟨1086, of_decide_eq_true rfl⟩))
(.reject ⟨1057, of_decide_eq_true rfl⟩))
(.reject ⟨1020, of_decide_eq_true rfl⟩))
(.reject ⟨1015, of_decide_eq_true rfl⟩))
(.reject ⟨1140, of_decide_eq_true rfl⟩))
(.reject ⟨1293, of_decide_eq_true rfl⟩))
(.reject ⟨1229, of_decide_eq_true rfl⟩)))
(.reject ⟨1405, of_decide_eq_true rfl⟩))
(.reject ⟨5, of_decide_eq_true rfl⟩))
(.reject ⟨1402, of_decide_eq_true rfl⟩)))))))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨875, of_decide_eq_true rfl⟩))
(.reject ⟨692, of_decide_eq_true rfl⟩))
(.reject ⟨87, of_decide_eq_true rfl⟩))
(.reject ⟨1560, of_decide_eq_true rfl⟩))
(.reject ⟨1550, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨1136, of_decide_eq_true rfl⟩))
(.reject ⟨1047, of_decide_eq_true rfl⟩))
(.reject ⟨829, of_decide_eq_true rfl⟩))
(.reject ⟨798, of_decide_eq_true rfl⟩))
(.reject ⟨1397, of_decide_eq_true rfl⟩))
(.reject ⟨1384, of_decide_eq_true rfl⟩))))
(.reject ⟨1528, of_decide_eq_true rfl⟩))
(.reject ⟨1672, of_decide_eq_true rfl⟩))
(.reject ⟨1603, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.reject ⟨1596, of_decide_eq_true rfl⟩))
(.reject ⟨1444, of_decide_eq_true rfl⟩))
(.reject ⟨1096, of_decide_eq_true rfl⟩))
(.reject ⟨820, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩))
(.reject ⟨1871, of_decide_eq_true rfl⟩)))
(.reject ⟨634, of_decide_eq_true rfl⟩))
(.reject ⟨1869, of_decide_eq_true rfl⟩))
(.reject ⟨20, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨400, of_decide_eq_true rfl⟩))
(.reject ⟨458, of_decide_eq_true rfl⟩))
(.reject ⟨1423, of_decide_eq_true rfl⟩))
(.reject ⟨1357, of_decide_eq_true rfl⟩))
(.reject ⟨569, of_decide_eq_true rfl⟩))
(.reject ⟨1866, of_decide_eq_true rfl⟩))))))
(.reject ⟨1656, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1233, of_decide_eq_true rfl⟩)))))))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨456, of_decide_eq_true rfl⟩)))
(.reject ⟨1736, of_decide_eq_true rfl⟩))
(.reject ⟨1555, of_decide_eq_true rfl⟩))
(.reject ⟨1277, of_decide_eq_true rfl⟩))
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨502, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨503, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨504, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨262, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨515, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨1022, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨190, of_decide_eq_true rfl⟩
(.split ⟨191, of_decide_eq_true rfl⟩
(.split ⟨192, of_decide_eq_true rfl⟩
(.split ⟨177, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨217, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨221, of_decide_eq_true rfl⟩
(.split ⟨237, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨175, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨176, of_decide_eq_true rfl⟩
(.split ⟨174, of_decide_eq_true rfl⟩
(.split ⟨244, of_decide_eq_true rfl⟩
(.split ⟨250, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.split ⟨252, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨260, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨264, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1265, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨225, of_decide_eq_true rfl⟩)
(.accept ⟨226, of_decide_eq_true rfl⟩))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1370, of_decide_eq_true rfl⟩))
(.reject ⟨695, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1547, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1548, of_decide_eq_true rfl⟩)
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1549, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨1002, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨999, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨1004, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1550, of_decide_eq_true rfl⟩)
(.split ⟨258, of_decide_eq_true rfl⟩
(.reject ⟨1761, of_decide_eq_true rfl⟩)
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨229, of_decide_eq_true rfl⟩)
(.accept ⟨230, of_decide_eq_true rfl⟩))
(.reject ⟨1880, of_decide_eq_true rfl⟩))))))))
(.reject ⟨1038, of_decide_eq_true rfl⟩)))
(.reject ⟨371, of_decide_eq_true rfl⟩))))
(.reject ⟨1620, of_decide_eq_true rfl⟩))
(.reject ⟨1297, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨1063, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨1064, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨255, of_decide_eq_true rfl⟩
(.reject ⟨1067, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨1069, of_decide_eq_true rfl⟩)
(.split ⟨224, of_decide_eq_true rfl⟩
(.reject ⟨120, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.reject ⟨1764, of_decide_eq_true rfl⟩)
(.split ⟨218, of_decide_eq_true rfl⟩
(.reject ⟨311, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.reject ⟨1414, of_decide_eq_true rfl⟩)
(.split ⟨230, of_decide_eq_true rfl⟩
(.reject ⟨1427, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨1451, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨304, of_decide_eq_true rfl⟩)
(.split ⟨281, of_decide_eq_true rfl⟩
(.reject ⟨314, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨289, of_decide_eq_true rfl⟩
(.reject ⟨810, of_decide_eq_true rfl⟩)
(.split ⟨172, of_decide_eq_true rfl⟩
(.reject ⟨1453, of_decide_eq_true rfl⟩)
(.split ⟨257, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨1863, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨999, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1006, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨1004, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨1872, of_decide_eq_true rfl⟩)
(.split ⟨304, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨232, of_decide_eq_true rfl⟩)
(.accept ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1370, of_decide_eq_true rfl⟩))
(.reject ⟨695, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1547, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1548, of_decide_eq_true rfl⟩)
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1550, of_decide_eq_true rfl⟩)
(.split ⟨258, of_decide_eq_true rfl⟩
(.reject ⟨1761, of_decide_eq_true rfl⟩)
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨236, of_decide_eq_true rfl⟩)
(.accept ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨1880, of_decide_eq_true rfl⟩))))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨1038, of_decide_eq_true rfl⟩)))
(.reject ⟨371, of_decide_eq_true rfl⟩))))
(.reject ⟨126, of_decide_eq_true rfl⟩))
(.reject ⟨1908, of_decide_eq_true rfl⟩))))
(.reject ⟨634, of_decide_eq_true rfl⟩))
(.reject ⟨1869, of_decide_eq_true rfl⟩))))))
(.reject ⟨1656, of_decide_eq_true rfl⟩))))
(.reject ⟨709, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1096, of_decide_eq_true rfl⟩))
(.reject ⟨820, of_decide_eq_true rfl⟩))
(.reject ⟨507, of_decide_eq_true rfl⟩))))
(.reject ⟨1404, of_decide_eq_true rfl⟩))
(.reject ⟨1233, of_decide_eq_true rfl⟩)))))
(.reject ⟨13, of_decide_eq_true rfl⟩))))))
(.reject ⟨706, of_decide_eq_true rfl⟩))
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨1264, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨61, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1561, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨195, of_decide_eq_true rfl⟩
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨150, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨173, of_decide_eq_true rfl⟩
(.split ⟨227, of_decide_eq_true rfl⟩
(.split ⟨222, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1780, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1781, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1782, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1783, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1785, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨104, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨105, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨299, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨227, of_decide_eq_true rfl⟩)
(.accept ⟨228, of_decide_eq_true rfl⟩))
(.reject ⟨1620, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨1063, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨1064, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨255, of_decide_eq_true rfl⟩
(.reject ⟨1067, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨1069, of_decide_eq_true rfl⟩)
(.split ⟨224, of_decide_eq_true rfl⟩
(.reject ⟨120, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.reject ⟨1764, of_decide_eq_true rfl⟩)
(.split ⟨218, of_decide_eq_true rfl⟩
(.reject ⟨311, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.reject ⟨1414, of_decide_eq_true rfl⟩)
(.split ⟨230, of_decide_eq_true rfl⟩
(.reject ⟨1427, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨1451, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨304, of_decide_eq_true rfl⟩)
(.split ⟨281, of_decide_eq_true rfl⟩
(.reject ⟨314, of_decide_eq_true rfl⟩)
(.split ⟨289, of_decide_eq_true rfl⟩
(.reject ⟨810, of_decide_eq_true rfl⟩)
(.split ⟨172, of_decide_eq_true rfl⟩
(.reject ⟨1453, of_decide_eq_true rfl⟩)
(.split ⟨257, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨1863, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨999, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1006, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨1004, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨1872, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨234, of_decide_eq_true rfl⟩)
(.accept ⟨235, of_decide_eq_true rfl⟩))))
(.reject ⟨634, of_decide_eq_true rfl⟩))
(.reject ⟨1869, of_decide_eq_true rfl⟩))))))
(.reject ⟨1656, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨507, of_decide_eq_true rfl⟩))))
(.reject ⟨1233, of_decide_eq_true rfl⟩)))))
(.reject ⟨13, of_decide_eq_true rfl⟩)))))
(.reject ⟨1883, of_decide_eq_true rfl⟩))
(.reject ⟨1876, of_decide_eq_true rfl⟩))
(.reject ⟨1874, of_decide_eq_true rfl⟩))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1854, of_decide_eq_true rfl⟩))
(.reject ⟨1370, of_decide_eq_true rfl⟩))
(.reject ⟨695, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1779, of_decide_eq_true rfl⟩))
(.reject ⟨1231, of_decide_eq_true rfl⟩))
(.reject ⟨1610, of_decide_eq_true rfl⟩))
(.reject ⟨1565, of_decide_eq_true rfl⟩))
(.reject ⟨1515, of_decide_eq_true rfl⟩))
(.reject ⟨1148, of_decide_eq_true rfl⟩))
(.reject ⟨1097, of_decide_eq_true rfl⟩))
(.reject ⟨1086, of_decide_eq_true rfl⟩))
(.reject ⟨1057, of_decide_eq_true rfl⟩))
(.reject ⟨1020, of_decide_eq_true rfl⟩))
(.reject ⟨1015, of_decide_eq_true rfl⟩))
(.reject ⟨1140, of_decide_eq_true rfl⟩))
(.reject ⟨1293, of_decide_eq_true rfl⟩))
(.reject ⟨1229, of_decide_eq_true rfl⟩)))
(.reject ⟨1556, of_decide_eq_true rfl⟩))
(.reject ⟨1405, of_decide_eq_true rfl⟩))
(.reject ⟨5, of_decide_eq_true rfl⟩))
(.reject ⟨1402, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1094, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨875, of_decide_eq_true rfl⟩))
(.reject ⟨692, of_decide_eq_true rfl⟩))
(.reject ⟨87, of_decide_eq_true rfl⟩))
(.reject ⟨1560, of_decide_eq_true rfl⟩))
(.reject ⟨1558, of_decide_eq_true rfl⟩))
(.reject ⟨1550, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨1136, of_decide_eq_true rfl⟩))
(.reject ⟨1047, of_decide_eq_true rfl⟩))
(.reject ⟨829, of_decide_eq_true rfl⟩))
(.reject ⟨798, of_decide_eq_true rfl⟩))
(.reject ⟨1397, of_decide_eq_true rfl⟩))
(.reject ⟨1384, of_decide_eq_true rfl⟩)))
(.reject ⟨1832, of_decide_eq_true rfl⟩))
(.reject ⟨1710, of_decide_eq_true rfl⟩))
(.reject ⟨1677, of_decide_eq_true rfl⟩))
(.reject ⟨1528, of_decide_eq_true rfl⟩))
(.reject ⟨1670, of_decide_eq_true rfl⟩))
(.reject ⟨1666, of_decide_eq_true rfl⟩))
(.reject ⟨1645, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨1643, of_decide_eq_true rfl⟩))
(.reject ⟨1641, of_decide_eq_true rfl⟩))
(.reject ⟨1639, of_decide_eq_true rfl⟩))
(.reject ⟨1603, of_decide_eq_true rfl⟩))
(.reject ⟨1150, of_decide_eq_true rfl⟩))
(.reject ⟨1156, of_decide_eq_true rfl⟩))
(.reject ⟨1601, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.reject ⟨1596, of_decide_eq_true rfl⟩))
(.reject ⟨1591, of_decide_eq_true rfl⟩))
(.reject ⟨1152, of_decide_eq_true rfl⟩))
(.reject ⟨989, of_decide_eq_true rfl⟩))
(.reject ⟨983, of_decide_eq_true rfl⟩))
(.reject ⟨877, of_decide_eq_true rfl⟩))
(.reject ⟨1574, of_decide_eq_true rfl⟩))
(.reject ⟨1460, of_decide_eq_true rfl⟩))
(.reject ⟨904, of_decide_eq_true rfl⟩))
(.reject ⟨1411, of_decide_eq_true rfl⟩))
(.reject ⟨1357, of_decide_eq_true rfl⟩))
(.reject ⟨901, of_decide_eq_true rfl⟩))
(.reject ⟨1323, of_decide_eq_true rfl⟩))
(.reject ⟨1321, of_decide_eq_true rfl⟩))
(.reject ⟨1158, of_decide_eq_true rfl⟩))
(.reject ⟨1281, of_decide_eq_true rfl⟩))
(.reject ⟨1279, of_decide_eq_true rfl⟩))
(.reject ⟨1278, of_decide_eq_true rfl⟩))
(.reject ⟨1163, of_decide_eq_true rfl⟩))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨994, of_decide_eq_true rfl⟩))
(.reject ⟨981, of_decide_eq_true rfl⟩))
(.reject ⟨979, of_decide_eq_true rfl⟩))
(.reject ⟨510, of_decide_eq_true rfl⟩))
(.reject ⟨20, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨400, of_decide_eq_true rfl⟩))
(.reject ⟨458, of_decide_eq_true rfl⟩))
(.reject ⟨894, of_decide_eq_true rfl⟩))
(.reject ⟨712, of_decide_eq_true rfl⟩))
(.reject ⟨653, of_decide_eq_true rfl⟩))
(.reject ⟨54, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨1023, of_decide_eq_true rfl⟩))
(.reject ⟨193, of_decide_eq_true rfl⟩)))
(.reject ⟨801, of_decide_eq_true rfl⟩))
(.reject ⟨657, of_decide_eq_true rfl⟩))
(.reject ⟨569, of_decide_eq_true rfl⟩)))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨506, of_decide_eq_true rfl⟩))
(.reject ⟨505, of_decide_eq_true rfl⟩)))))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨483, of_decide_eq_true rfl⟩))
(.reject ⟨501, of_decide_eq_true rfl⟩))
(.reject ⟨500, of_decide_eq_true rfl⟩))
(.reject ⟨499, of_decide_eq_true rfl⟩)))
(.reject ⟨1319, of_decide_eq_true rfl⟩))
(.reject ⟨473, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked396 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 23323468819383686235425122238726402312440859764636727383699846506066380110384809984128 cert396 = true := by
  decide +kernel
/-- The coverage subtree at node 397; `checked397` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert397 : Certificate 307 249 2458 := (.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.reject ⟨80, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.reject ⟨81, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨150, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨173, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨1264, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨61, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1385, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨195, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨227, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1780, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1781, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1782, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1783, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1785, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨104, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨105, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨299, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨189, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨222, of_decide_eq_true rfl⟩)
(.accept ⟨223, of_decide_eq_true rfl⟩))
(.reject ⟨1736, of_decide_eq_true rfl⟩))
(.reject ⟨1277, of_decide_eq_true rfl⟩))
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨237, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨502, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨503, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨504, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨262, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨515, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨1022, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨191, of_decide_eq_true rfl⟩
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨192, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨175, of_decide_eq_true rfl⟩
(.split ⟨177, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨190, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨217, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨221, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨243, of_decide_eq_true rfl⟩
(.split ⟨176, of_decide_eq_true rfl⟩
(.split ⟨174, of_decide_eq_true rfl⟩
(.split ⟨244, of_decide_eq_true rfl⟩
(.split ⟨250, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.split ⟨252, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨260, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨264, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨239, of_decide_eq_true rfl⟩)
(.accept ⟨240, of_decide_eq_true rfl⟩))
(.reject ⟨1883, of_decide_eq_true rfl⟩))
(.reject ⟨1832, of_decide_eq_true rfl⟩))
(.reject ⟨1677, of_decide_eq_true rfl⟩))
(.reject ⟨1528, of_decide_eq_true rfl⟩))
(.reject ⟨1670, of_decide_eq_true rfl⟩))
(.reject ⟨1666, of_decide_eq_true rfl⟩))
(.reject ⟨1645, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨1643, of_decide_eq_true rfl⟩))
(.reject ⟨1641, of_decide_eq_true rfl⟩))
(.reject ⟨1639, of_decide_eq_true rfl⟩))
(.reject ⟨1603, of_decide_eq_true rfl⟩))
(.reject ⟨1150, of_decide_eq_true rfl⟩))
(.reject ⟨1156, of_decide_eq_true rfl⟩))
(.reject ⟨1601, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.reject ⟨1596, of_decide_eq_true rfl⟩))
(.reject ⟨1136, of_decide_eq_true rfl⟩))
(.reject ⟨829, of_decide_eq_true rfl⟩))
(.reject ⟨1564, of_decide_eq_true rfl⟩))
(.reject ⟨1460, of_decide_eq_true rfl⟩))
(.reject ⟨904, of_decide_eq_true rfl⟩))
(.reject ⟨1411, of_decide_eq_true rfl⟩))
(.reject ⟨1357, of_decide_eq_true rfl⟩))
(.reject ⟨901, of_decide_eq_true rfl⟩))
(.reject ⟨1323, of_decide_eq_true rfl⟩))
(.reject ⟨1321, of_decide_eq_true rfl⟩))
(.reject ⟨1308, of_decide_eq_true rfl⟩))
(.reject ⟨1278, of_decide_eq_true rfl⟩))
(.reject ⟨1163, of_decide_eq_true rfl⟩))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨1158, of_decide_eq_true rfl⟩))
(.reject ⟨1152, of_decide_eq_true rfl⟩))
(.reject ⟨1039, of_decide_eq_true rfl⟩))
(.reject ⟨74, of_decide_eq_true rfl⟩))
(.reject ⟨994, of_decide_eq_true rfl⟩))
(.reject ⟨73, of_decide_eq_true rfl⟩))
(.reject ⟨981, of_decide_eq_true rfl⟩))
(.reject ⟨979, of_decide_eq_true rfl⟩))
(.reject ⟨510, of_decide_eq_true rfl⟩))
(.reject ⟨20, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨400, of_decide_eq_true rfl⟩))
(.reject ⟨458, of_decide_eq_true rfl⟩))
(.reject ⟨894, of_decide_eq_true rfl⟩))
(.reject ⟨712, of_decide_eq_true rfl⟩))
(.reject ⟨653, of_decide_eq_true rfl⟩))
(.reject ⟨54, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨1023, of_decide_eq_true rfl⟩))
(.reject ⟨193, of_decide_eq_true rfl⟩)))
(.reject ⟨877, of_decide_eq_true rfl⟩))
(.reject ⟨801, of_decide_eq_true rfl⟩))
(.reject ⟨657, of_decide_eq_true rfl⟩)))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨506, of_decide_eq_true rfl⟩))
(.reject ⟨505, of_decide_eq_true rfl⟩)))))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨76, of_decide_eq_true rfl⟩))
(.reject ⟨483, of_decide_eq_true rfl⟩))
(.reject ⟨501, of_decide_eq_true rfl⟩))
(.reject ⟨500, of_decide_eq_true rfl⟩))
(.reject ⟨499, of_decide_eq_true rfl⟩)))
(.reject ⟨1876, of_decide_eq_true rfl⟩))
(.reject ⟨1874, of_decide_eq_true rfl⟩))
(.reject ⟨1711, of_decide_eq_true rfl⟩))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1854, of_decide_eq_true rfl⟩))
(.reject ⟨1370, of_decide_eq_true rfl⟩))
(.reject ⟨695, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1779, of_decide_eq_true rfl⟩))
(.reject ⟨1620, of_decide_eq_true rfl⟩))
(.reject ⟨1231, of_decide_eq_true rfl⟩))
(.reject ⟨1610, of_decide_eq_true rfl⟩))
(.reject ⟨1592, of_decide_eq_true rfl⟩))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.reject ⟨1549, of_decide_eq_true rfl⟩))
(.reject ⟨1515, of_decide_eq_true rfl⟩))
(.reject ⟨1405, of_decide_eq_true rfl⟩))
(.reject ⟨5, of_decide_eq_true rfl⟩))
(.reject ⟨1402, of_decide_eq_true rfl⟩))
(.reject ⟨1293, of_decide_eq_true rfl⟩))
(.reject ⟨1229, of_decide_eq_true rfl⟩)))
(.reject ⟨1297, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1148, of_decide_eq_true rfl⟩))
(.reject ⟨1146, of_decide_eq_true rfl⟩))
(.reject ⟨1097, of_decide_eq_true rfl⟩))
(.reject ⟨1086, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.reject ⟨1064, of_decide_eq_true rfl⟩))
(.reject ⟨1020, of_decide_eq_true rfl⟩))
(.reject ⟨1015, of_decide_eq_true rfl⟩))
(.reject ⟨184, of_decide_eq_true rfl⟩))
(.reject ⟨1006, of_decide_eq_true rfl⟩))
(.reject ⟨189, of_decide_eq_true rfl⟩))
(.reject ⟨1002, of_decide_eq_true rfl⟩))
(.reject ⟨989, of_decide_eq_true rfl⟩))
(.reject ⟨984, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨875, of_decide_eq_true rfl⟩))
(.reject ⟨567, of_decide_eq_true rfl⟩))
(.reject ⟨874, of_decide_eq_true rfl⟩))
(.reject ⟨692, of_decide_eq_true rfl⟩))
(.reject ⟨352, of_decide_eq_true rfl⟩))
(.reject ⟨82, of_decide_eq_true rfl⟩))))
(.reject ⟨75, of_decide_eq_true rfl⟩))
(.reject ⟨72, of_decide_eq_true rfl⟩))
(.reject ⟨71, of_decide_eq_true rfl⟩))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨63, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked397 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592401408 23323468819383686235425122238726402312440859764636727383699846506066380110384809967744 cert397 = true := by
  decide +kernel
/-- The coverage subtree at node 395; `checked395` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert395 : Certificate 307 249 2458 := .split ⟨14, of_decide_eq_true rfl⟩ cert396 cert397
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked395 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 23323468819383686235425122238726402312440859764636727383699846506066380110384809967744 cert395 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 23323468819383686235425122238726402312440859764636727383699846506066380110384809967744 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592401408 23323468819383686235425122238726402312440859764636727383699846506066380110384809984128 ⟨14, of_decide_eq_true rfl⟩ cert396 cert397 (by decide +kernel) checked396 checked397
/-- The coverage subtree at node 398; `checked398` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert398 : Certificate 307 249 2458 := (.reject ⟨1817, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked398 : Certificate.checkMask projection candidates clauses 203711819011757641006721373535779923444053626559663383872623879612788298539214807272260370432 7782117681577853668069426984138251059301605052219611213685347228155145828743141982336 cert398 = true := by
  decide +kernel
/-- The coverage subtree at node 394; `checked394` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert394 : Certificate 307 249 2458 := .split ⟨283, of_decide_eq_true rfl⟩ cert395 cert398
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked394 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7782117681577853668069426984138251059301605052219611213685347228155145828743141982336 cert394 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7782117681577853668069426984138251059301605052219611213685347228155145828743141982336 203711819011757641006721373535779923444053626559663383872623879612788298539214807272260370432 23323468819383686235425122238726402312440859764636727383699846506066380110384809967744 ⟨283, of_decide_eq_true rfl⟩ cert395 cert398 (by decide +kernel) checked395 checked398
/-- The coverage subtree at node 399; `checked399` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert399 : Certificate 307 249 2458 := (.reject ⟨1768, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked399 : Certificate.checkMask projection candidates clauses 203711803474200778381017183271724242892667058784944622313031419600733966740751823062633807872 7778323406397725290977787410101486373937069101362087503682902282042374531311100559488 cert399 = true := by
  decide +kernel
/-- The coverage subtree at node 393; `checked393` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert393 : Certificate 307 249 2458 := .split ⟨271, of_decide_eq_true rfl⟩ cert394 cert399
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked393 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7778323406397725290977787410101486373937069101362087503682902282042374531311100559488 cert393 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7778323406397725290977787410101486373937069101362087503682902282042374531311100559488 203711803474200778381017183271724242892667058784944622313031419600733966740751823062633807872 7782117681577853668069426984138251059301605052219611213685347228155145828743141982336 ⟨271, of_decide_eq_true rfl⟩ cert394 cert399 (by decide +kernel) checked394 checked399
/-- The coverage subtree at node 400; `checked400` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert400 : Certificate 307 249 2458 := (.reject ⟨1765, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked400 : Certificate.checkMask projection candidates clauses 203711803477995053561145560363363816929431744149480573170555129603178912853523120494675230720 7770734856037468536794508262027957003207997199647040083678012389816831936447017713792 cert400 = true := by
  decide +kernel
/-- The coverage subtree at node 392; `checked392` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert392 : Certificate 307 249 2458 := .split ⟨272, of_decide_eq_true rfl⟩ cert393 cert400
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked392 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856037468536794508262027957003207997199647040083678012389816831936447017713792 cert392 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856037468536794508262027957003207997199647040083678012389816831936447017713792 203711803477995053561145560363363816929431744149480573170555129603178912853523120494675230720 7778323406397725290977787410101486373937069101362087503682902282042374531311100559488 ⟨272, of_decide_eq_true rfl⟩ cert393 cert400 (by decide +kernel) checked393 checked400
/-- The coverage subtree at node 401; `checked401` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert401 : Certificate 307 249 2458 := (.reject ⟨1714, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked401 : Certificate.checkMask projection candidates clauses 203711803470406503200888819660058002431222270753916214965323046416861231898266766182397509632 7770734856037468523314534928452637105874489656137224746859440178546545695895212589184 cert401 = true := by
  decide +kernel
/-- The coverage subtree at node 391; `checked391` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert391 : Certificate 307 249 2458 := .split ⟨223, of_decide_eq_true rfl⟩ cert392 cert401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked391 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856037468523314534928452637105874489656137224746859440178546545695895212589184 cert391 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856037468523314534928452637105874489656137224746859440178546545695895212589184 203711803470406503200888819660058002431222270753916214965323046416861231898266766182397509632 7770734856037468536794508262027957003207997199647040083678012389816831936447017713792 ⟨223, of_decide_eq_true rfl⟩ cert392 cert401 (by decide +kernel) checked392 checked401
/-- The coverage subtree at node 402; `checked402` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert402 : Certificate 307 249 2458 := (.reject ⟨110, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked402 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630593433600 7770734856037468523314534928452637105874489656137224746859440178546545695895211540608 cert402 = true := by
  decide +kernel
/-- The coverage subtree at node 390; `checked390` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert390 : Certificate 307 249 2458 := .split ⟨20, of_decide_eq_true rfl⟩ cert391 cert402
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked390 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856037468523314534928452637105874489656137224746859440178546545695895211540608 cert390 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856037468523314534928452637105874489656137224746859440178546545695895211540608 203711803470406503200888806180084668855902373420408671455507709598289020627980525630593433600 7770734856037468523314534928452637105874489656137224746859440178546545695895212589184 ⟨20, of_decide_eq_true rfl⟩ cert391 cert402 (by decide +kernel) checked391 checked402
/-- The coverage subtree at node 403; `checked403` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert403 : Certificate 307 249 2458 := (.reject ⟨1712, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked403 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630659493888 7770734856037468523314534928452637105874489656137224746859440178546545695895144431744 cert403 = true := by
  decide +kernel
/-- The coverage subtree at node 389; `checked389` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert389 : Certificate 307 249 2458 := .split ⟨26, of_decide_eq_true rfl⟩ cert390 cert403
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked389 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856037468523314534928452637105874489656137224746859440178546545695895144431744 cert389 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856037468523314534928452637105874489656137224746859440178546545695895144431744 203711803470406503200888806180084668855902373420408671455507709598289020627980525630659493888 7770734856037468523314534928452637105874489656137224746859440178546545695895211540608 ⟨26, of_decide_eq_true rfl⟩ cert390 cert403 (by decide +kernel) checked390 checked403
/-- The coverage subtree at node 404; `checked404` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert404 : Certificate 307 249 2458 := (.reject ⟨1593, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked404 : Certificate.checkMask projection candidates clauses 203711803470406503202655653244863053185485670921151589971335193495164639586102131831885004800 7770734856035701676249756544123053808373746737621397262962564559588424089693851811968 cert404 = true := by
  decide +kernel
/-- The coverage subtree at node 388; `checked388` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert388 : Certificate 307 249 2458 := .split ⟨240, of_decide_eq_true rfl⟩ cert389 cert404
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked388 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035701676249756544123053808373746737621397262962564559588424089693851811968 cert388 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035701676249756544123053808373746737621397262962564559588424089693851811968 203711803470406503202655653244863053185485670921151589971335193495164639586102131831885004800 7770734856037468523314534928452637105874489656137224746859440178546545695895144431744 ⟨240, of_decide_eq_true rfl⟩ cert389 cert404 (by decide +kernel) checked389 checked404
/-- The coverage subtree at node 405; `checked405` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert405 : Certificate 307 249 2458 := (.reject ⟨1518, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked405 : Certificate.checkMask projection candidates clauses 203711803470406503200889668898378017676375802764891456083689265986910541926299920946120359936 7770734856035700813531463195302580379029263952993215706573943038290104694378323837056 cert405 = true := by
  decide +kernel
/-- The coverage subtree at node 387; `checked387` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert387 : Certificate 307 249 2458 := .split ⟨229, of_decide_eq_true rfl⟩ cert388 cert405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked387 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700813531463195302580379029263952993215706573943038290104694378323837056 cert387 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700813531463195302580379029263952993215706573943038290104694378323837056 203711803470406503200889668898378017676375802764891456083689265986910541926299920946120359936 7770734856035701676249756544123053808373746737621397262962564559588424089693851811968 ⟨229, of_decide_eq_true rfl⟩ cert388 cert405 (by decide +kernel) checked388 checked405
/-- The coverage subtree at node 406; `checked406` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert406 : Certificate 307 249 2458 := (.reject ⟨1498, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked406 : Certificate.checkMask projection candidates clauses 203711803470406503200888860099978003157181962754438845494769056872577865709125487837812883456 7770734856035700759611569861001300789695233778953954359299654193208959732171103338624 cert406 = true := by
  decide +kernel
/-- The coverage subtree at node 386; `checked386` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert386 : Certificate 307 249 2458 := .split ⟨225, of_decide_eq_true rfl⟩ cert387 cert406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked386 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611569861001300789695233778953954359299654193208959732171103338624 cert386 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611569861001300789695233778953954359299654193208959732171103338624 203711803470406503200888860099978003157181962754438845494769056872577865709125487837812883456 7770734856035700813531463195302580379029263952993215706573943038290104694378323837056 ⟨225, of_decide_eq_true rfl⟩ cert387 cert406 (by decide +kernel) checked387 checked406
/-- The coverage subtree at node 407; `checked407` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert407 : Certificate 307 249 2458 := (.reject ⟨1374, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked407 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180290356925567524175678042603327378411411862611184723113510961152 7770734856035700759611364172931635638939964407806134690486531351225755534688184762496 cert407 = true := by
  decide +kernel
/-- The coverage subtree at node 385; `checked385` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert385 : Certificate 307 249 2458 := .split ⟨207, of_decide_eq_true rfl⟩ cert386 cert407
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked385 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611364172931635638939964407806134690486531351225755534688184762496 cert385 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611364172931635638939964407806134690486531351225755534688184762496 203711803470406503200888806180290356925567524175678042603327378411411862611184723113510961152 7770734856035700759611569861001300789695233778953954359299654193208959732171103338624 ⟨207, of_decide_eq_true rfl⟩ cert386 cert407 (by decide +kernel) checked386 checked407
/-- The coverage subtree at node 408; `checked408` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert408 : Certificate 307 249 2458 := (.reject ⟨1364, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked408 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180110379864610517264817342848985168199929375875881050315957207040 7770734856035700759611338461922927495095555736412657231884890995977855010002819940480 cert408 = true := by
  decide +kernel
/-- The coverage subtree at node 384; `checked384` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert384 : Certificate 307 249 2458 := .split ⟨204, of_decide_eq_true rfl⟩ cert385 cert408
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked384 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611338461922927495095555736412657231884890995977855010002819940480 cert384 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611338461922927495095555736412657231884890995977855010002819940480 203711803470406503200888806180110379864610517264817342848985168199929375875881050315957207040 7770734856035700759611364172931635638939964407806134690486531351225755534688184762496 ⟨204, of_decide_eq_true rfl⟩ cert385 cert408 (by decide +kernel) checked385 checked408
/-- The coverage subtree at node 409; `checked409` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert409 : Certificate 307 249 2458 := (.reject ⟨1336, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked409 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180086275793946632410684213417600050760891542830974308423427686400 7770734856035700759611336854984883236105280194450564890722288473774861227209984639104 cert409 = true := by
  decide +kernel
/-- The coverage subtree at node 383; `checked383` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert383 : Certificate 307 249 2458 := .split ⟨200, of_decide_eq_true rfl⟩ cert384 cert409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked383 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854984883236105280194450564890722288473774861227209984639104 cert383 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854984883236105280194450564890722288473774861227209984639104 203711803470406503200888806180086275793946632410684213417600050760891542830974308423427686400 7770734856035700759611338461922927495095555736412657231884890995977855010002819940480 ⟨200, of_decide_eq_true rfl⟩ cert384 cert409 (by decide +kernel) checked384 checked409
/-- The coverage subtree at node 410; `checked410` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert410 : Certificate 307 249 2458 := (.reject ⟨1183, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked410 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668868162337747335782322374485815491494096930438608061202432 7770734856035700759611336854972623271778353083583698114505086000305911314232515821696 cert410 = true := by
  decide +kernel
/-- The coverage subtree at node 382; `checked382` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert382 : Certificate 307 249 2458 := .split ⟨183, of_decide_eq_true rfl⟩ cert383 cert410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked382 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854972623271778353083583698114505086000305911314232515821696 cert382 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854972623271778353083583698114505086000305911314232515821696 203711803470406503200888806180084668868162337747335782322374485815491494096930438608061202432 7770734856035700759611336854984883236105280194450564890722288473774861227209984639104 ⟨183, of_decide_eq_true rfl⟩ cert383 cert410 (by decide +kernel) checked383 checked410
/-- The coverage subtree at node 411; `checked411` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert411 : Certificate 307 249 2458 := (.reject ⟨682, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked411 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709599526960667265905905491509248 7770734856035700759611336854972623271778353083583698114503848060266625933957616697472 cert411 = true := by
  decide +kernel
/-- The coverage subtree at node 381; `checked381` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert381 : Certificate 307 249 2458 := .split ⟨90, of_decide_eq_true rfl⟩ cert382 cert411
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked381 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854972623271778353083583698114503848060266625933957616697472 cert381 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854972623271778353083583698114503848060266625933957616697472 203711803470406503200888806180084668855902373420408671455507709599526960667265905905491509248 7770734856035700759611336854972623271778353083583698114505086000305911314232515821696 ⟨90, of_decide_eq_true rfl⟩ cert382 cert411 (by decide +kernel) checked382 checked411
/-- The coverage subtree at node 412; `checked412` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert412 : Certificate 307 249 2458 := (.reject ⟨672, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked412 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598907990647623215768041947136 7770734856035700759611336854972623271778353083583698114503229090246983243820167135360 cert412 = true := by
  decide +kernel
/-- The coverage subtree at node 380; `checked380` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert380 : Certificate 307 249 2458 := .split ⟨89, of_decide_eq_true rfl⟩ cert381 cert412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked380 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854972623271778353083583698114503229090246983243820167135360 cert380 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854972623271778353083583698114503229090246983243820167135360 203711803470406503200888806180084668855902373420408671455507709598907990647623215768041947136 7770734856035700759611336854972623271778353083583698114503848060266625933957616697472 ⟨89, of_decide_eq_true rfl⟩ cert381 cert412 (by decide +kernel) checked381 checked412
/-- The coverage subtree at node 413; `checked413` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert413 : Certificate 307 249 2458 := (.reject ⟨287, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked413 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980560814964473856 7770734856035700759611336854972623271778353083583698114503229090246983208635795046528 cert413 = true := by
  decide +kernel
/-- The coverage subtree at node 379; `checked379` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert379 : Certificate 307 249 2458 := .split ⟨45, of_decide_eq_true rfl⟩ cert380 cert413
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked379 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854972623271778353083583698114503229090246983208635795046528 cert379 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854972623271778353083583698114503229090246983208635795046528 203711803470406503200888806180084668855902373420408671455507709598289020627980560814964473856 7770734856035700759611336854972623271778353083583698114503229090246983243820167135360 ⟨45, of_decide_eq_true rfl⟩ cert380 cert413 (by decide +kernel) checked380 checked413
/-- The coverage subtree at node 414; `checked414` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert414 : Certificate 307 249 2458 := (.reject ⟨1167, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked414 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668858967364502140449172224403652589638995218003874959589376 7770734856035700759611336854969558280696621305866981420448928471879745730391427842176 cert414 = true := by
  decide +kernel
/-- The coverage subtree at node 378; `checked378` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert378 : Certificate 307 249 2458 := .split ⟨181, of_decide_eq_true rfl⟩ cert379 cert414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked378 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969558280696621305866981420448928471879745730391427842176 cert378 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969558280696621305866981420448928471879745730391427842176 203711803470406503200888806180084668858967364502140449172224403652589638995218003874959589376 7770734856035700759611336854972623271778353083583698114503229090246983208635795046528 ⟨181, of_decide_eq_true rfl⟩ cert379 cert414 (by decide +kernel) checked379 checked414
/-- The coverage subtree at node 415; `checked415` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert415 : Certificate 307 249 2458 := (.reject ⟨1141, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked415 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855905366575761925144684190744826423575604780980440399872 7770734856035700759611336854969555287541268052177804939302391068932121475041579827328 cert415 = true := by
  decide +kernel
/-- The coverage subtree at node 377; `checked377` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert377 : Certificate 307 249 2458 := .split ⟨171, of_decide_eq_true rfl⟩ cert378 cert415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked377 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969555287541268052177804939302391068932121475041579827328 cert377 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969555287541268052177804939302391068932121475041579827328 203711803470406503200888806180084668855905366575761925144684190744826423575604780980440399872 7770734856035700759611336854969558280696621305866981420448928471879745730391427842176 ⟨171, of_decide_eq_true rfl⟩ cert378 cert415 (by decide +kernel) checked378 checked415
/-- The coverage subtree at node 416; `checked416` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert416 : Certificate 307 249 2458 := (.reject ⟨1131, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked416 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902747564827828166654769741606195996433557549323386880 7770734856035700759611336854969554913396848895466657879159073893563668443122848825472 cert416 = true := by
  decide +kernel
/-- The coverage subtree at node 376; `checked376` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert376 : Certificate 307 249 2458 := .split ⟨168, of_decide_eq_true rfl⟩ cert377 cert416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked376 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969554913396848895466657879159073893563668443122848825472 cert376 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969554913396848895466657879159073893563668443122848825472 203711803470406503200888806180084668855902747564827828166654769741606195996433557549323386880 7770734856035700759611336854969555287541268052177804939302391068932121475041579827328 ⟨168, of_decide_eq_true rfl⟩ cert377 cert416 (by decide +kernel) checked377 checked416
/-- The coverage subtree at node 417; `checked417` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert417 : Certificate 307 249 2458 := (.reject ⟨1127, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked417 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902560492618249811081239669947608312207041589957885952 7770734856035700759611336854969554726324639317111084349087415305879441927163483324544 cert417 = true := by
  decide +kernel
/-- The coverage subtree at node 375; `checked375` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert375 : Certificate 307 249 2458 := .split ⟨167, of_decide_eq_true rfl⟩ cert376 cert417
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked375 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969554726324639317111084349087415305879441927163483324544 cert375 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969554726324639317111084349087415305879441927163483324544 203711803470406503200888806180084668855902560492618249811081239669947608312207041589957885952 7770734856035700759611336854969554913396848895466657879159073893563668443122848825472 ⟨167, of_decide_eq_true rfl⟩ cert376 cert417 (by decide +kernel) checked376 checked417
/-- The coverage subtree at node 418; `checked418` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert418 : Certificate 307 249 2458 := (.reject ⟨1114, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked418 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902385112421770102731055227767682358244682878052728832 7770734856035700759611336854969554714632626218463861003457936644149177769916022980736 cert418 = true := by
  decide +kernel
/-- The coverage subtree at node 374; `checked374` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert374 : Certificate 307 249 2458 := .split ⟨163, of_decide_eq_true rfl⟩ cert375 cert418
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked374 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969554714632626218463861003457936644149177769916022980736 cert374 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969554714632626218463861003457936644149177769916022980736 203711803470406503200888806180084668855902385112421770102731055227767682358244682878052728832 7770734856035700759611336854969554726324639317111084349087415305879441927163483324544 ⟨163, of_decide_eq_true rfl⟩ cert375 cert418 (by decide +kernel) checked375 checked418
/-- The coverage subtree at node 419; `checked419` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert419 : Certificate 307 249 2458 := (.reject ⟨1124, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked419 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902466956513460633294474634118314470093783610275135488 7770734856035700759611336854969554621096521429286074238422107350307064511936340230272 cert419 = true := by
  decide +kernel
/-- The coverage subtree at node 373; `checked373` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert373 : Certificate 307 249 2458 := .split ⟨166, of_decide_eq_true rfl⟩ cert374 cert419
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked373 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969554621096521429286074238422107350307064511936340230272 cert373 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969554621096521429286074238422107350307064511936340230272 203711803470406503200888806180084668855902466956513460633294474634118314470093783610275135488 7770734856035700759611336854969554714632626218463861003457936644149177769916022980736 ⟨166, of_decide_eq_true rfl⟩ cert374 cert419 (by decide +kernel) checked374 checked419
/-- The coverage subtree at node 420; `checked420` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert420 : Certificate 307 249 2458 := (.reject ⟨1103, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked420 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902376343411946117313546005658686060546564942457470976 7770734856035700759611336854969554618173518154624268402014737684874498472624475144320 cert420 = true := by
  decide +kernel
/-- The coverage subtree at node 372; `checked372` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert372 : Certificate 307 249 2458 := .split ⟨161, of_decide_eq_true rfl⟩ cert373 cert420
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked372 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969554618173518154624268402014737684874498472624475144320 cert372 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969554618173518154624268402014737684874498472624475144320 203711803470406503200888806180084668855902376343411946117313546005658686060546564942457470976 7770734856035700759611336854969554621096521429286074238422107350307064511936340230272 ⟨161, of_decide_eq_true rfl⟩ cert373 cert420 (by decide +kernel) checked373 checked420
/-- The coverage subtree at node 421; `checked421` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert421 : Certificate 307 249 2458 := (.reject ⟨1101, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked421 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902374881910308786410627801973853344263545286524928000 7770734856035700759611336854969554616712016517293365483811052852158215452968542601344 cert421 = true := by
  decide +kernel
/-- The coverage subtree at node 371; `checked371` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert371 : Certificate 307 249 2458 := .split ⟨160, of_decide_eq_true rfl⟩ cert372 cert421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked371 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969554616712016517293365483811052852158215452968542601344 cert371 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969554616712016517293365483811052852158215452968542601344 203711803470406503200888806180084668855902374881910308786410627801973853344263545286524928000 7770734856035700759611336854969554618173518154624268402014737684874498472624475144320 ⟨160, of_decide_eq_true rfl⟩ cert372 cert421 (by decide +kernel) checked372 checked421
/-- The coverage subtree at node 422; `checked422` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert422 : Certificate 307 249 2458 := (.reject ⟨1121, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked422 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902420188461066044401092116203667549037154620433760256 7770734856035700759611336854969554569943964122704472101293138205237158823978701226112 cert422 = true := by
  decide +kernel
/-- The coverage subtree at node 370; `checked370` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert370 : Certificate 307 249 2458 := .split ⟨165, of_decide_eq_true rfl⟩ cert371 cert422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked370 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969554569943964122704472101293138205237158823978701226112 cert370 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969554569943964122704472101293138205237158823978701226112 203711803470406503200888806180084668855902420188461066044401092116203667549037154620433760256 7770734856035700759611336854969554616712016517293365483811052852158215452968542601344 ⟨165, of_decide_eq_true rfl⟩ cert371 cert422 (by decide +kernel) checked371 checked422
/-- The coverage subtree at node 423; `checked423` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert423 : Certificate 307 249 2458 := (.reject ⟨612, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked423 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598298692034537442663990034432 7770734856035700759611336854969554569943964122704472101293128533830601906945303576704 cert423 = true := by
  decide +kernel
/-- The coverage subtree at node 369; `checked369` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert369 : Certificate 307 249 2458 := .split ⟨83, of_decide_eq_true rfl⟩ cert370 cert423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked369 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969554569943964122704472101293128533830601906945303576704 cert369 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969554569943964122704472101293128533830601906945303576704 203711803470406503200888806180084668855902373420408671455507709598298692034537442663990034432 7770734856035700759611336854969554569943964122704472101293138205237158823978701226112 ⟨83, of_decide_eq_true rfl⟩ cert370 cert423 (by decide +kernel) checked370 checked423
/-- The coverage subtree at node 424; `checked424` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert424 : Certificate 307 249 2458 := (.reject ⟨1105, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked424 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902379266415220779119382413028351493112604254322556928 7770734856035700759611336854969554564097957573380860428478389202965469828321573404800 cert424 = true := by
  decide +kernel
/-- The coverage subtree at node 368; `checked368` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert368 : Certificate 307 249 2458 := .split ⟨162, of_decide_eq_true rfl⟩ cert369 cert424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked368 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969554564097957573380860428478389202965469828321573404800 cert368 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969554564097957573380860428478389202965469828321573404800 203711803470406503200888806180084668855902379266415220779119382413028351493112604254322556928 7770734856035700759611336854969554569943964122704472101293128533830601906945303576704 ⟨162, of_decide_eq_true rfl⟩ cert369 cert424 (by decide +kernel) checked369 checked424
/-- The coverage subtree at node 425; `checked425` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert425 : Certificate 307 249 2458 := (.reject ⟨585, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked425 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598290229553800140259767091200 7770734856035700759611336854969554564097957573380860428478387994039650213692398698624 cert425 = true := by
  decide +kernel
/-- The coverage subtree at node 367; `checked367` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert367 : Certificate 307 249 2458 := .split ⟨80, of_decide_eq_true rfl⟩ cert368 cert425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked367 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969554564097957573380860428478387994039650213692398698624 cert367 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969554564097957573380860428478387994039650213692398698624 203711803470406503200888806180084668855902373420408671455507709598290229553800140259767091200 7770734856035700759611336854969554564097957573380860428478389202965469828321573404800 ⟨80, of_decide_eq_true rfl⟩ cert368 cert425 (by decide +kernel) checked368 checked425
/-- The coverage subtree at node 426; `checked426` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert426 : Certificate 307 249 2458 := (.reject ⟨23, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked426 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385152 7770734856035700759611336854969554564097957573380860428478387994039650213692398698496 cert426 = true := by
  decide +kernel
/-- The coverage subtree at node 366; `checked366` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert366 : Certificate 307 249 2458 := .split ⟨7, of_decide_eq_true rfl⟩ cert367 cert426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked366 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969554564097957573380860428478387994039650213692398698496 cert366 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969554564097957573380860428478387994039650213692398698496 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385152 7770734856035700759611336854969554564097957573380860428478387994039650213692398698624 ⟨7, of_decide_eq_true rfl⟩ cert367 cert426 (by decide +kernel) checked367 checked426
/-- The coverage subtree at node 427; `checked427` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert427 : Certificate 307 249 2458 := (.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨773, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨61, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨774, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨775, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.reject ⟨776, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨777, of_decide_eq_true rfl⟩)
(.split ⟨301, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨786, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨798, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.reject ⟨799, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1397, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1548, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1549, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨1002, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨999, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨1004, of_decide_eq_true rfl⟩)
(.split ⟨258, of_decide_eq_true rfl⟩
(.reject ⟨1761, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨781, of_decide_eq_true rfl⟩)
(.split ⟨160, of_decide_eq_true rfl⟩
(.split ⟨161, of_decide_eq_true rfl⟩
(.split ⟨162, of_decide_eq_true rfl⟩
(.split ⟨163, of_decide_eq_true rfl⟩
(.split ⟨166, of_decide_eq_true rfl⟩
(.split ⟨167, of_decide_eq_true rfl⟩
(.split ⟨168, of_decide_eq_true rfl⟩
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨223, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.accept ⟨214, of_decide_eq_true rfl⟩)
(.accept ⟨231, of_decide_eq_true rfl⟩))
(.reject ⟨1768, of_decide_eq_true rfl⟩))
(.reject ⟨1765, of_decide_eq_true rfl⟩))
(.reject ⟨1714, of_decide_eq_true rfl⟩))
(.reject ⟨706, of_decide_eq_true rfl⟩))
(.reject ⟨1384, of_decide_eq_true rfl⟩))
(.reject ⟨1336, of_decide_eq_true rfl⟩))
(.reject ⟨1297, of_decide_eq_true rfl⟩))
(.reject ⟨1131, of_decide_eq_true rfl⟩))
(.reject ⟨1127, of_decide_eq_true rfl⟩))
(.reject ⟨1124, of_decide_eq_true rfl⟩))
(.reject ⟨1113, of_decide_eq_true rfl⟩))
(.reject ⟨1105, of_decide_eq_true rfl⟩))
(.reject ⟨1103, of_decide_eq_true rfl⟩))
(.reject ⟨1099, of_decide_eq_true rfl⟩)))
(.reject ⟨771, of_decide_eq_true rfl⟩))
(.reject ⟨604, of_decide_eq_true rfl⟩))
(.reject ⟨564, of_decide_eq_true rfl⟩))
(.reject ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨473, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))
(.reject ⟨159, of_decide_eq_true rfl⟩))
(.reject ⟨71, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨1063, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨1064, of_decide_eq_true rfl⟩)
(.split ⟨255, of_decide_eq_true rfl⟩
(.reject ⟨1067, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨1069, of_decide_eq_true rfl⟩)
(.split ⟨224, of_decide_eq_true rfl⟩
(.reject ⟨120, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.reject ⟨1764, of_decide_eq_true rfl⟩)
(.split ⟨218, of_decide_eq_true rfl⟩
(.reject ⟨311, of_decide_eq_true rfl⟩)
(.split ⟨230, of_decide_eq_true rfl⟩
(.reject ⟨1427, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨1451, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨304, of_decide_eq_true rfl⟩)
(.split ⟨281, of_decide_eq_true rfl⟩
(.reject ⟨314, of_decide_eq_true rfl⟩)
(.split ⟨289, of_decide_eq_true rfl⟩
(.reject ⟨810, of_decide_eq_true rfl⟩)
(.split ⟨172, of_decide_eq_true rfl⟩
(.reject ⟨1453, of_decide_eq_true rfl⟩)
(.split ⟨257, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨1872, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨782, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨162, of_decide_eq_true rfl⟩
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨223, of_decide_eq_true rfl⟩
(.split ⟨304, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.accept ⟨221, of_decide_eq_true rfl⟩)
(.accept ⟨238, of_decide_eq_true rfl⟩))
(.reject ⟨126, of_decide_eq_true rfl⟩))
(.reject ⟨1908, of_decide_eq_true rfl⟩))
(.reject ⟨1714, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))
(.reject ⟨1712, of_decide_eq_true rfl⟩))
(.reject ⟨1384, of_decide_eq_true rfl⟩))
(.reject ⟨1336, of_decide_eq_true rfl⟩))
(.reject ⟨1105, of_decide_eq_true rfl⟩))
(.reject ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨31, of_decide_eq_true rfl⟩))
(.reject ⟨606, of_decide_eq_true rfl⟩))
(.reject ⟨704, of_decide_eq_true rfl⟩))
(.reject ⟨709, of_decide_eq_true rfl⟩)))
(.reject ⟨473, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨22, of_decide_eq_true rfl⟩)
(.split ⟨170, of_decide_eq_true rfl⟩
(.reject ⟨25, of_decide_eq_true rfl⟩)
(.split ⟨197, of_decide_eq_true rfl⟩
(.reject ⟨26, of_decide_eq_true rfl⟩)
(.split ⟨223, of_decide_eq_true rfl⟩
(.reject ⟨27, of_decide_eq_true rfl⟩)
(.split ⟨200, of_decide_eq_true rfl⟩
(.reject ⟨28, of_decide_eq_true rfl⟩)
(.split ⟨303, of_decide_eq_true rfl⟩
(.reject ⟨29, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.reject ⟨80, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.reject ⟨81, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨110, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨111, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨157, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨124, of_decide_eq_true rfl⟩)
(.split ⟨261, of_decide_eq_true rfl⟩
(.reject ⟨125, of_decide_eq_true rfl⟩)
(.split ⟨304, of_decide_eq_true rfl⟩
(.reject ⟨126, of_decide_eq_true rfl⟩)
(.split ⟨150, of_decide_eq_true rfl⟩
(.reject ⟨158, of_decide_eq_true rfl⟩)
(.split ⟨156, of_decide_eq_true rfl⟩
(.reject ⟨160, of_decide_eq_true rfl⟩)
(.split ⟨195, of_decide_eq_true rfl⟩
(.reject ⟨162, of_decide_eq_true rfl⟩)
(.split ⟨298, of_decide_eq_true rfl⟩
(.reject ⟨163, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨602, of_decide_eq_true rfl⟩)
(.split ⟨81, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨181, of_decide_eq_true rfl⟩
(.reject ⟨287, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.accept ⟨224, of_decide_eq_true rfl⟩)
(.reject ⟨499, of_decide_eq_true rfl⟩))))))
(.reject ⟨600, of_decide_eq_true rfl⟩))
(.reject ⟨592, of_decide_eq_true rfl⟩))
(.reject ⟨422, of_decide_eq_true rfl⟩))
(.reject ⟨434, of_decide_eq_true rfl⟩))
(.reject ⟨375, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨3, of_decide_eq_true rfl⟩))
(.reject ⟨123, of_decide_eq_true rfl⟩))))))))
(.reject ⟨75, of_decide_eq_true rfl⟩))
(.reject ⟨44, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨64, of_decide_eq_true rfl⟩)))))
(.reject ⟨634, of_decide_eq_true rfl⟩))
(.reject ⟨1869, of_decide_eq_true rfl⟩))
(.reject ⟨1656, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1233, of_decide_eq_true rfl⟩)))))))))))))))))
(.reject ⟨359, of_decide_eq_true rfl⟩)))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked427 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507790727927435234662221419597529088 7770734856035700759611336854969554564097957573380860347348749579432968517903393554432 cert427 = true := by
  decide +kernel
/-- The coverage subtree at node 365; `checked365` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert365 : Certificate 307 249 2458 := .split ⟨106, of_decide_eq_true rfl⟩ cert366 cert427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked365 : Certificate.checkMask projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969554564097957573380860347348749579432968517903393554432 cert365 = true := by
  exact Certificate.checkMask_split projection candidates clauses 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 7770734856035700759611336854969554564097957573380860347348749579432968517903393554432 203711803470406503200888806180084668855902373420408671455507790727927435234662221419597529088 7770734856035700759611336854969554564097957573380860428478387994039650213692398698496 ⟨106, of_decide_eq_true rfl⟩ cert366 cert427 (by decide +kernel) checked366 checked427
/-- The coverage subtree at node 363; `checked363` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert363 : Certificate 307 249 2458 := .split ⟨306, of_decide_eq_true rfl⟩ cert364 cert365
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked363 : Certificate.checkMask projection candidates clauses 73341500984999393679708282121884466548608396225788751414794720839608617443126976434854952960 7770734856035700759611336854969554564097957573380860347348749579432968517903393554432 cert363 = true := by
  exact Certificate.checkMask_split projection candidates clauses 73341500984999393679708282121884466548608396225788751414794720839608617443126976434854952960 7770734856035700759611336854969554564097957573380860347348749579432968517903393554432 203711803470406503200888806180084668855902373420408671455507709598289020627980525630592385024 130370310256141965556881283669537057276848541292577493421573336107429982617822067099130986496 ⟨306, of_decide_eq_true rfl⟩ cert364 cert365 (by decide +kernel) checked364 checked365
/-- The coverage subtree at node 361; `checked361` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert361 : Certificate 307 249 2458 := .split ⟨117, of_decide_eq_true rfl⟩ cert362 cert363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked361 : Certificate.checkMask projection candidates clauses 73341500984999393679708282121884466548608396225788751414628567340135502959014000552319909888 7770734856035700759611336854969554564097957573380860347348749579432968517903393554432 cert361 = true := by
  exact Certificate.checkMask_split projection candidates clauses 73341500984999393679708282121884466548608396225788751414628567340135502959014000552319909888 7770734856035700759611336854969554564097957573380860347348749579432968517903393554432 73341500984999393679708282121884466548608396225788751414794720839608617443126976434854952960 7770734856035700759611336854969554564097957573381026500848222693917081493785928597504 ⟨117, of_decide_eq_true rfl⟩ cert362 cert363 (by decide +kernel) checked362 checked363
/-- The coverage subtree at node 359; `checked359` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert359 : Certificate 307 249 2458 := .split ⟨305, of_decide_eq_true rfl⟩ cert360 cert361
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked359 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365394961407628478791394272072960795301366587225954451193856 7770734856035700759611336854969554564097957573380860347348749579432968517903393554432 cert359 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365394961407628478791394272072960795301366587225954451193856 7770734856035700759611336854969554564097957573380860347348749579432968517903393554432 73341500984999393679708282121884466548608396225788751414628567340135502959014000552319909888 65185159013438410796291021640436956123201552695267533401216841728089781025395292501262270464 ⟨305, of_decide_eq_true rfl⟩ cert360 cert361 (by decide +kernel) checked360 checked361
/-- The coverage subtree at node 428; `checked428` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert428 : Certificate 307 249 2458 := (.reject ⟨1815, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked428 : Certificate.checkMask projection candidates clauses 8156357512971407822034303770631992689037034198106147602830157968044940322204366775285186560 59287132784475933489227675478937528330217172302262341499940477351377082559561728 cert428 = true := by
  decide +kernel
/-- The coverage subtree at node 358; `checked358` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert358 : Certificate 307 249 2458 := .split ⟨282, of_decide_eq_true rfl⟩ cert359 cert428
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked358 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365394961407628478791394272072960795301366587225954451193856 59287132784475933489227675478937528330217172302262341499940477351377082559561728 cert358 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365394961407628478791394272072960795301366587225954451193856 59287132784475933489227675478937528330217172302262341499940477351377082559561728 8156357512971407822034303770631992689037034198106147602830157968044940322204366775285186560 7770734856035700759611336854969554564097957573380860347348749579432968517903393554432 ⟨282, of_decide_eq_true rfl⟩ cert359 cert428 (by decide +kernel) checked359 checked428
/-- The coverage subtree at node 429; `checked429` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert429 : Certificate 307 249 2458 := (.reject ⟨1636, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked429 : Certificate.checkMask projection candidates clauses 8156349742295839823743717259317142141609728008853071497943828161112207924849601016272519168 59286228158778766956450928830617147955937068630507141183033919089002020738236416 cert429 = true := by
  decide +kernel
/-- The coverage subtree at node 357; `checked357` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert357 : Certificate 307 249 2458 := .split ⟨249, of_decide_eq_true rfl⟩ cert358 cert429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked357 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365394961407628478791394272072960795301366587225954451193856 59286228158778766956450928830617147955937068630507141183033919089002020738236416 cert357 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365394961407628478791394272072960795301366587225954451193856 59286228158778766956450928830617147955937068630507141183033919089002020738236416 8156349742295839823743717259317142141609728008853071497943828161112207924849601016272519168 59287132784475933489227675478937528330217172302262341499940477351377082559561728 ⟨249, of_decide_eq_true rfl⟩ cert358 cert429 (by decide +kernel) checked358 checked429
/-- The coverage subtree at node 430; `checked430` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert430 : Certificate 307 249 2458 := (.reject ⟨1632, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked430 : Certificate.checkMask projection candidates clauses 8156349742295839371430868676050753768285567818665931446107950560953754645718413485361856512 59285775845930183690062555506456957768797016794629541024580639957814489827573760 cert430 = true := by
  decide +kernel
/-- The coverage subtree at node 356; `checked356` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert356 : Certificate 307 249 2458 := .split ⟨248, of_decide_eq_true rfl⟩ cert357 cert430
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked356 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365394961407628478791394272072960795301366587225954451193856 59285775845930183690062555506456957768797016794629541024580639957814489827573760 cert356 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365394961407628478791394272072960795301366587225954451193856 59285775845930183690062555506456957768797016794629541024580639957814489827573760 8156349742295839371430868676050753768285567818665931446107950560953754645718413485361856512 59286228158778766956450928830617147955937068630507141183033919089002020738236416 ⟨248, of_decide_eq_true rfl⟩ cert357 cert430 (by decide +kernel) checked357 checked430
/-- The coverage subtree at node 431; `checked431` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert431 : Certificate 307 249 2458 := (.reject ⟨1629, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked431 : Certificate.checkMask projection candidates clauses 8156349742295839145274444384417559581623487723572361420190011760874528006152819719906525184 59285549689505892056868368844376862675226990876690740945354000392220724372242432 cert431 = true := by
  decide +kernel
/-- The coverage subtree at node 355; `checked355` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert355 : Certificate 307 249 2458 := .split ⟨247, of_decide_eq_true rfl⟩ cert356 cert431
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked355 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365394961407628478791394272072960795301366587225954451193856 59285549689505892056868368844376862675226990876690740945354000392220724372242432 cert355 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365394961407628478791394272072960795301366587225954451193856 59285549689505892056868368844376862675226990876690740945354000392220724372242432 8156349742295839145274444384417559581623487723572361420190011760874528006152819719906525184 59285775845930183690062555506456957768797016794629541024580639957814489827573760 ⟨247, of_decide_eq_true rfl⟩ cert356 cert431 (by decide +kernel) checked356 checked431
/-- The coverage subtree at node 353; `checked353` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert353 : Certificate 307 249 2458 := .split ⟨185, of_decide_eq_true rfl⟩ cert354 cert355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked353 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575924224 59285549689505892056868368844376862675226990876690740945354000392220724372242432 cert353 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575924224 59285549689505892056868368844376862675226990876690740945354000392220724372242432 8156349742295838919118020092784365394961407628478791394272072960795301366587225954451193856 59285549689505892056868417884234170383670458343795609755247876191872634247512064 ⟨185, of_decide_eq_true rfl⟩ cert354 cert355 (by decide +kernel) checked354 checked355
/-- The coverage subtree at node 432; `checked432` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert432 : Certificate 307 249 2458 := (.reject ⟨1201, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked432 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365370441478974624569660538520526390354428687399999513559040 59285549689505892056868344324448208821005257143138306540407062492394769434607616 cert432 = true := by
  decide +kernel
/-- The coverage subtree at node 352; `checked352` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert352 : Certificate 307 249 2458 := .split ⟨184, of_decide_eq_true rfl⟩ cert353 cert432
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked352 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575924224 59285549689505892056868344324448208821005257143138306540407062492394769434607616 cert352 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575924224 59285549689505892056868344324448208821005257143138306540407062492394769434607616 8156349742295838919118020092784365370441478974624569660538520526390354428687399999513559040 59285549689505892056868368844376862675226990876690740945354000392220724372242432 ⟨184, of_decide_eq_true rfl⟩ cert353 cert432 (by decide +kernel) checked353 checked432
/-- The coverage subtree at node 433; `checked433` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert433 : Certificate 307 249 2458 := (.reject ⟨886, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked433 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770348267087335012923870954162181476344135680 59285549689505892056868344324448208821004916860771385601943599117787337666396160 cert433 = true := by
  decide +kernel
/-- The coverage subtree at node 351; `checked351` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert351 : Certificate 307 249 2458 := .split ⟨128, of_decide_eq_true rfl⟩ cert352 cert433
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked351 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575924224 59285549689505892056868344324448208821004916860771385601943599117787337666396160 cert351 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575924224 59285549689505892056868344324448208821004916860771385601943599117787337666396160 8156349742295838919118020092784365345921550320770348267087335012923870954162181476344135680 59285549689505892056868344324448208821005257143138306540407062492394769434607616 ⟨128, of_decide_eq_true rfl⟩ cert352 cert433 (by decide +kernel) checked352 checked433
/-- The coverage subtree at node 434; `checked434` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert434 : Certificate 307 249 2458 := (.reject ⟨950, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked434 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770391482947933972108730802737325310906990592 59285549689505892056868344324448208820961360717805505478620287168036071335329792 cert434 = true := by
  decide +kernel
/-- The coverage subtree at node 350; `checked350` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert350 : Certificate 307 249 2458 := .split ⟨135, of_decide_eq_true rfl⟩ cert351 cert434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked350 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575924224 59285549689505892056868344324448208820961360717805505478620287168036071335329792 cert350 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575924224 59285549689505892056868344324448208820961360717805505478620287168036071335329792 8156349742295838919118020092784365345921550320770391482947933972108730802737325310906990592 59285549689505892056868344324448208821004916860771385601943599117787337666396160 ⟨135, of_decide_eq_true rfl⟩ cert351 cert434 (by decide +kernel) checked351 checked434
/-- The coverage subtree at node 435; `checked435` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert435 : Certificate 307 249 2458 := (.reject ⟨699, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked435 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968101888927805070616243768918016 59285549689505892056868344324448208820961360717805495575099972884993872142336000 cert435 = true := by
  decide +kernel
/-- The coverage subtree at node 349; `checked349` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert349 : Certificate 307 249 2458 := .split ⟨93, of_decide_eq_true rfl⟩ cert350 cert435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked349 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575924224 59285549689505892056868344324448208820961360717805495575099972884993872142336000 cert349 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575924224 59285549689505892056868344324448208820961360717805495575099972884993872142336000 8156349742295838919118020092784365345921550320770347926804968101888927805070616243768918016 59285549689505892056868344324448208820961360717805505478620287168036071335329792 ⟨93, of_decide_eq_true rfl⟩ cert350 cert435 (by decide +kernel) checked350 checked435
/-- The coverage subtree at node 436; `checked436` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert436 : Certificate 307 249 2458 := (.reject ⟨107, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked436 : Certificate.checkMask projection candidates clauses 8156349742355124468807525984841233690245998529591222158953776060773609773799625566951571456 87128568997526786897689872942349766688768 cert436 = true := by
  decide +kernel
/-- The coverage subtree at node 348; `checked348` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert348 : Certificate 307 249 2458 := .split ⟨265, of_decide_eq_true rfl⟩ cert349 cert436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked348 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575924224 87128568997526786897689872942349766688768 cert348 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575924224 87128568997526786897689872942349766688768 8156349742355124468807525984841233690245998529591222158953776060773609773799625566951571456 59285549689505892056868344324448208820961360717805495575099972884993872142336000 ⟨265, of_decide_eq_true rfl⟩ cert349 cert436 (by decide +kernel) checked349 checked436
/-- The coverage subtree at node 346; `checked346` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert346 : Certificate 307 249 2458 := .split ⟨19, of_decide_eq_true rfl⟩ cert347 cert348
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked346 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575399936 87128568997526786897689872942349766688768 cert346 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575399936 87128568997526786897689872942349766688768 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575924224 87128568997526786897689872942349767213056 ⟨19, of_decide_eq_true rfl⟩ cert347 cert348 (by decide +kernel) checked347 checked348
/-- The coverage subtree at node 344; `checked344` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert344 : Certificate 307 249 2458 := .split ⟨18, of_decide_eq_true rfl⟩ cert345 cert346
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked344 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 87128568997526786897689872942349766688768 cert344 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 87128568997526786897689872942349766688768 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575399936 87128568997526786897689872942349766950912 ⟨18, of_decide_eq_true rfl⟩ cert345 cert346 (by decide +kernel) checked345 checked346
/-- The coverage subtree at node 437; `checked437` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert437 : Certificate 307 249 2458 := (.reject ⟨871, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked437 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347937438792058264734474018030526817894400 87117935173560507570706642485867523932160 cert437 = true := by
  decide +kernel
/-- The coverage subtree at node 343; `checked343` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert343 : Certificate 307 249 2458 := .split ⟨123, of_decide_eq_true rfl⟩ cert344 cert437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked343 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 87117935173560507570706642485867523932160 cert343 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 87117935173560507570706642485867523932160 8156349742295838919118020092784365345921550320770347937438792058264734474018030526817894400 87128568997526786897689872942349766688768 ⟨123, of_decide_eq_true rfl⟩ cert344 cert437 (by decide +kernel) checked344 checked437
/-- The coverage subtree at node 438; `checked438` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert438 : Certificate 307 249 2458 := (.reject ⟨954, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked438 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770435039090899852232054114687076577237270528 5649241800260924082742983334861799424 cert438 = true := by
  decide +kernel
/-- The coverage subtree at node 342; `checked342` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert342 : Certificate 307 249 2458 := .split ⟨136, of_decide_eq_true rfl⟩ cert343 cert438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked342 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 5649241800260924082742983334861799424 cert342 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 5649241800260924082742983334861799424 8156349742295838919118020092784365345921550320770435039090899852232054114687076577237270528 87117935173560507570706642485867523932160 ⟨136, of_decide_eq_true rfl⟩ cert343 cert438 (by decide +kernel) checked343 checked438
/-- The coverage subtree at node 439; `checked439` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert439 : Certificate 307 249 2458 := (.reject ⟨856, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked439 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347932121880075125070982402802285696516096 332329817121260591127755093740421120 cert439 = true := by
  decide +kernel
/-- The coverage subtree at node 341; `checked341` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert341 : Certificate 307 249 2458 := .split ⟨122, of_decide_eq_true rfl⟩ cert342 cert439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked341 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 332329817121260591127755093740421120 cert341 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 332329817121260591127755093740421120 8156349742295838919118020092784365345921550320770347932121880075125070982402802285696516096 5649241800260924082742983334861799424 ⟨122, of_decide_eq_true rfl⟩ cert342 cert439 (by decide +kernel) checked342 checked439
/-- The coverage subtree at node 440; `checked440` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert440 : Certificate 307 249 2458 := (.reject ⟨756, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked440 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804988374395011142457997991826423808 332309534711656939457331146489135104 cert440 = true := by
  decide +kernel
/-- The coverage subtree at node 340; `checked340` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert340 : Certificate 307 249 2458 := .split ⟨104, of_decide_eq_true rfl⟩ cert341 cert440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked340 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 332309534711656939457331146489135104 cert340 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 332309534711656939457331146489135104 8156349742295838919118020092784365345921550320770347926804988374395011142457997991826423808 332329817121260591127755093740421120 ⟨104, of_decide_eq_true rfl⟩ cert341 cert440 (by decide +kernel) checked341 checked440
/-- The coverage subtree at node 441; `checked441` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert441 : Certificate 307 249 2458 := (.reject ⟨195, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked441 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347927137275090931636459013525809645223936 2535765427971231379381419048960 cert441 = true := by
  decide +kernel
/-- The coverage subtree at node 339; `checked339` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert339 : Certificate 307 249 2458 := .split ⟨118, of_decide_eq_true rfl⟩ cert340 cert441
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked339 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 2535765427971231379381419048960 cert339 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 2535765427971231379381419048960 8156349742295838919118020092784365345921550320770347927137275090931636459013525809645223936 332309534711656939457331146489135104 ⟨118, of_decide_eq_true rfl⟩ cert340 cert441 (by decide +kernel) checked340 checked441
/-- The coverage subtree at node 442; `checked442` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert442 : Certificate 307 249 2458 := (.reject ⟨102, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked442 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575203328 2535765427971231379381418983424 cert442 = true := by
  decide +kernel
/-- The coverage subtree at node 338; `checked338` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert338 : Certificate 307 249 2458 := .split ⟨16, of_decide_eq_true rfl⟩ cert339 cert442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked338 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 2535765427971231379381418983424 cert338 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 2535765427971231379381418983424 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575203328 2535765427971231379381419048960 ⟨16, of_decide_eq_true rfl⟩ cert339 cert442 (by decide +kernel) checked339 checked442
/-- The coverage subtree at node 443; `checked443` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert443 : Certificate 307 249 2458 := (.reject ⟨729, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked443 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804970627286607947246377037981548544 464227514772576388012572672 cert443 = true := by
  decide +kernel
/-- The coverage subtree at node 337; `checked337` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert337 : Certificate 307 249 2458 := .split ⟨101, of_decide_eq_true rfl⟩ cert338 cert443
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked337 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 464227514772576388012572672 cert337 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 464227514772576388012572672 8156349742295838919118020092784365345921550320770347926804970627286607947246377037981548544 2535765427971231379381418983424 ⟨101, of_decide_eq_true rfl⟩ cert338 cert443 (by decide +kernel) checked338 checked443
/-- The coverage subtree at node 444; `checked444` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert444 : Certificate 307 249 2458 := (.reject ⟨670, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked444 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968092294892500608919113299918848 154742504951231319287791616 cert444 = true := by
  decide +kernel
/-- The coverage subtree at node 336; `checked336` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert336 : Certificate 307 249 2458 := .split ⟨88, of_decide_eq_true rfl⟩ cert337 cert444
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked336 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 154742504951231319287791616 cert336 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 154742504951231319287791616 8156349742295838919118020092784365345921550320770347926804968092294892500608919113299918848 464227514772576388012572672 ⟨88, of_decide_eq_true rfl⟩ cert337 cert444 (by decide +kernel) checked337 checked444
/-- The coverage subtree at node 445; `checked445` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert445 : Certificate 307 249 2458 := (.reject ⟨662, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked445 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968092140149995698246578937528320 40558784925401088 cert445 = true := by
  decide +kernel
/-- The coverage subtree at node 335; `checked335` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert335 : Certificate 307 249 2458 := .split ⟨87, of_decide_eq_true rfl⟩ cert336 cert445
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked335 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 40558784925401088 cert335 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 40558784925401088 8156349742295838919118020092784365345921550320770347926804968092140149995698246578937528320 154742504951231319287791616 ⟨87, of_decide_eq_true rfl⟩ cert336 cert445 (by decide +kernel) checked336 checked445
/-- The coverage subtree at node 446; `checked446` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert446 : Certificate 307 249 2458 := (.reject ⟨391, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked446 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490823602841594101760 4529987906437120 cert446 = true := by
  decide +kernel
/-- The coverage subtree at node 334; `checked334` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert334 : Certificate 307 249 2458 := .split ⟨55, of_decide_eq_true rfl⟩ cert335 cert446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked334 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 4529987906437120 cert334 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 4529987906437120 8156349742295838919118020092784365345921550320770347926804968091985407490823602841594101760 40558784925401088 ⟨55, of_decide_eq_true rfl⟩ cert335 cert446 (by decide +kernel) checked335 checked446
/-- The coverage subtree at node 447; `checked447` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert447 : Certificate 307 249 2458 := (.reject ⟨372, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked447 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490792077644202508288 26388279066624 cert447 = true := by
  decide +kernel
/-- The coverage subtree at node 333; `checked333` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert333 : Certificate 307 249 2458 := .split ⟨52, of_decide_eq_true rfl⟩ cert334 cert447
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked333 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 26388279066624 cert333 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 26388279066624 8156349742295838919118020092784365345921550320770347926804968091985407490792077644202508288 4529987906437120 ⟨52, of_decide_eq_true rfl⟩ cert334 cert447 (by decide +kernel) checked334 checked447
/-- The coverage subtree at node 448; `checked448` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert448 : Certificate 307 249 2458 := (.reject ⟨279, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked448 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787591636761182208 8796093022208 cert448 = true := by
  decide +kernel
/-- The coverage subtree at node 332; `checked332` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert332 : Certificate 307 249 2458 := .split ⟨44, of_decide_eq_true rfl⟩ cert333 cert448
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked332 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 8796093022208 cert332 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 8796093022208 8156349742295838919118020092784365345921550320770347926804968091985407490787591636761182208 26388279066624 ⟨44, of_decide_eq_true rfl⟩ cert333 cert448 (by decide +kernel) checked333 checked448
/-- The coverage subtree at node 449; `checked449` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert449 : Certificate 307 249 2458 := (.split ⟨217, of_decide_eq_true rfl⟩
(.reject ⟨218, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨220, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨221, of_decide_eq_true rfl⟩)
(.split ⟨172, of_decide_eq_true rfl⟩
(.reject ⟨222, of_decide_eq_true rfl⟩)
(.split ⟨189, of_decide_eq_true rfl⟩
(.reject ⟨223, of_decide_eq_true rfl⟩)
(.split ⟨199, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨237, of_decide_eq_true rfl⟩
(.reject ⟨225, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨226, of_decide_eq_true rfl⟩)
(.split ⟨290, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨42, of_decide_eq_true rfl⟩
(.reject ⟨264, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨265, of_decide_eq_true rfl⟩)
(.split ⟨187, of_decide_eq_true rfl⟩
(.reject ⟨266, of_decide_eq_true rfl⟩)
(.split ⟨186, of_decide_eq_true rfl⟩
(.reject ⟨308, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨502, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨503, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨504, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨515, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨983, of_decide_eq_true rfl⟩)
(.split ⟨175, of_decide_eq_true rfl⟩
(.reject ⟨876, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨984, of_decide_eq_true rfl⟩)
(.split ⟨140, of_decide_eq_true rfl⟩
(.reject ⟨986, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨991, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨1006, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨1004, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨1022, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨180, of_decide_eq_true rfl⟩
(.reject ⟨1024, of_decide_eq_true rfl⟩)
(.split ⟨198, of_decide_eq_true rfl⟩
(.reject ⟨1027, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨1028, of_decide_eq_true rfl⟩)
(.split ⟨260, of_decide_eq_true rfl⟩
(.reject ⟨1029, of_decide_eq_true rfl⟩)
(.split ⟨174, of_decide_eq_true rfl⟩
(.reject ⟨1153, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.reject ⟨1150, of_decide_eq_true rfl⟩)
(.split ⟨250, of_decide_eq_true rfl⟩
(.reject ⟨1151, of_decide_eq_true rfl⟩)
(.split ⟨251, of_decide_eq_true rfl⟩
(.reject ⟨1154, of_decide_eq_true rfl⟩)
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨1155, of_decide_eq_true rfl⟩)
(.split ⟨252, of_decide_eq_true rfl⟩
(.reject ⟨0, of_decide_eq_true rfl⟩)
(.split ⟨243, of_decide_eq_true rfl⟩
(.reject ⟨1156, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.reject ⟨1165, of_decide_eq_true rfl⟩)
(.split ⟨262, of_decide_eq_true rfl⟩
(.reject ⟨1166, of_decide_eq_true rfl⟩)
(.split ⟨208, of_decide_eq_true rfl⟩
(.reject ⟨1245, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨1249, of_decide_eq_true rfl⟩)
(.split ⟨256, of_decide_eq_true rfl⟩
(.reject ⟨806, of_decide_eq_true rfl⟩)
(.split ⟨81, of_decide_eq_true rfl⟩
(.reject ⟨807, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨590, of_decide_eq_true rfl⟩)
(.split ⟨219, of_decide_eq_true rfl⟩
(.reject ⟨301, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨304, of_decide_eq_true rfl⟩)
(.split ⟨218, of_decide_eq_true rfl⟩
(.reject ⟨311, of_decide_eq_true rfl⟩)
(.split ⟨281, of_decide_eq_true rfl⟩
(.reject ⟨314, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨508, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨808, of_decide_eq_true rfl⟩)
(.split ⟨289, of_decide_eq_true rfl⟩
(.reject ⟨810, of_decide_eq_true rfl⟩)
(.split ⟨236, of_decide_eq_true rfl⟩
(.reject ⟨1250, of_decide_eq_true rfl⟩)
(.split ⟨264, of_decide_eq_true rfl⟩
(.reject ⟨1251, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.reject ⟨1382, of_decide_eq_true rfl⟩)
(.split ⟨230, of_decide_eq_true rfl⟩
(.reject ⟨1427, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.reject ⟨1452, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨1063, of_decide_eq_true rfl⟩)
(.split ⟨255, of_decide_eq_true rfl⟩
(.reject ⟨1067, of_decide_eq_true rfl⟩)
(.split ⟨239, of_decide_eq_true rfl⟩
(.reject ⟨1589, of_decide_eq_true rfl⟩)
(.split ⟨191, of_decide_eq_true rfl⟩
(.reject ⟨1601, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨1279, of_decide_eq_true rfl⟩)
(.split ⟨190, of_decide_eq_true rfl⟩
(.reject ⟨1280, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨1639, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨981, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨1641, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨1655, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨1872, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨203, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨973, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨106, of_decide_eq_true rfl⟩)
(.split ⟨265, of_decide_eq_true rfl⟩
(.split ⟨224, of_decide_eq_true rfl⟩
(.reject ⟨121, of_decide_eq_true rfl⟩)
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
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨1232, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
(.split ⟨185, of_decide_eq_true rfl⟩
(.reject ⟨1268, of_decide_eq_true rfl⟩)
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
(.split ⟨305, of_decide_eq_true rfl⟩
(.reject ⟨2363, of_decide_eq_true rfl⟩)
(.split ⟨306, of_decide_eq_true rfl⟩
(.reject ⟨2411, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨1265, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨249, of_decide_eq_true rfl⟩
(.split ⟨304, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.accept ⟨241, of_decide_eq_true rfl⟩)
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.reject ⟨1548, of_decide_eq_true rfl⟩))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨255, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.accept ⟨242, of_decide_eq_true rfl⟩)
(.accept ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨1370, of_decide_eq_true rfl⟩))
(.reject ⟨695, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))
(.reject ⟨1136, of_decide_eq_true rfl⟩))
(.reject ⟨1396, of_decide_eq_true rfl⟩))
(.reject ⟨670, of_decide_eq_true rfl⟩))
(.reject ⟨641, of_decide_eq_true rfl⟩))
(.reject ⟨393, of_decide_eq_true rfl⟩))
(.reject ⟨42, of_decide_eq_true rfl⟩))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨798, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.reject ⟨799, of_decide_eq_true rfl⟩)
(.accept ⟨246, of_decide_eq_true rfl⟩))))
(.reject ⟨1404, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨281, of_decide_eq_true rfl⟩))
(.reject ⟨217, of_decide_eq_true rfl⟩))
(.reject ⟨1038, of_decide_eq_true rfl⟩))
(.reject ⟨835, of_decide_eq_true rfl⟩))
(.reject ⟨659, of_decide_eq_true rfl⟩))
(.reject ⟨468, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩))))
(.reject ⟨126, of_decide_eq_true rfl⟩))
(.reject ⟨1908, of_decide_eq_true rfl⟩))
(.reject ⟨1637, of_decide_eq_true rfl⟩))
(.reject ⟨709, of_decide_eq_true rfl⟩)))
(.reject ⟨706, of_decide_eq_true rfl⟩))
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨214, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨196, of_decide_eq_true rfl⟩
(.split ⟨233, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨201, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨1264, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨61, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨222, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨1561, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨195, of_decide_eq_true rfl⟩
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨150, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨173, of_decide_eq_true rfl⟩
(.split ⟨227, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1780, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1781, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1782, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1783, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1785, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨104, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨105, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨205, of_decide_eq_true rfl⟩
(.split ⟨293, of_decide_eq_true rfl⟩
(.split ⟨294, of_decide_eq_true rfl⟩
(.split ⟨266, of_decide_eq_true rfl⟩
(.split ⟨298, of_decide_eq_true rfl⟩
(.split ⟨299, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨243, of_decide_eq_true rfl⟩)
(.accept ⟨244, of_decide_eq_true rfl⟩))
(.reject ⟨1883, of_decide_eq_true rfl⟩))
(.reject ⟨1876, of_decide_eq_true rfl⟩))
(.reject ⟨1874, of_decide_eq_true rfl⟩))
(.reject ⟨1711, of_decide_eq_true rfl⟩))
(.reject ⟨1859, of_decide_eq_true rfl⟩))
(.reject ⟨1854, of_decide_eq_true rfl⟩))
(.reject ⟨1370, of_decide_eq_true rfl⟩))
(.reject ⟨695, of_decide_eq_true rfl⟩))
(.reject ⟨1849, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1779, of_decide_eq_true rfl⟩))
(.reject ⟨1231, of_decide_eq_true rfl⟩))
(.reject ⟨1610, of_decide_eq_true rfl⟩))
(.reject ⟨1515, of_decide_eq_true rfl⟩))
(.reject ⟨1148, of_decide_eq_true rfl⟩))
(.reject ⟨1097, of_decide_eq_true rfl⟩))
(.reject ⟨1086, of_decide_eq_true rfl⟩))
(.reject ⟨1057, of_decide_eq_true rfl⟩))
(.reject ⟨1020, of_decide_eq_true rfl⟩))
(.reject ⟨1015, of_decide_eq_true rfl⟩))
(.reject ⟨1140, of_decide_eq_true rfl⟩))
(.reject ⟨1293, of_decide_eq_true rfl⟩))
(.reject ⟨1229, of_decide_eq_true rfl⟩)))
(.reject ⟨714, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨1556, of_decide_eq_true rfl⟩))
(.reject ⟨1405, of_decide_eq_true rfl⟩))
(.reject ⟨5, of_decide_eq_true rfl⟩))
(.reject ⟨1402, of_decide_eq_true rfl⟩)))))))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨875, of_decide_eq_true rfl⟩))
(.reject ⟨692, of_decide_eq_true rfl⟩))
(.reject ⟨664, of_decide_eq_true rfl⟩))
(.reject ⟨87, of_decide_eq_true rfl⟩))
(.reject ⟨1560, of_decide_eq_true rfl⟩))
(.reject ⟨1550, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨1136, of_decide_eq_true rfl⟩))
(.reject ⟨281, of_decide_eq_true rfl⟩))
(.reject ⟨1047, of_decide_eq_true rfl⟩))
(.reject ⟨829, of_decide_eq_true rfl⟩))
(.reject ⟨670, of_decide_eq_true rfl⟩))
(.reject ⟨641, of_decide_eq_true rfl⟩))
(.reject ⟨393, of_decide_eq_true rfl⟩))
(.reject ⟨42, of_decide_eq_true rfl⟩))
(.reject ⟨258, of_decide_eq_true rfl⟩))
(.reject ⟨798, of_decide_eq_true rfl⟩))
(.reject ⟨1397, of_decide_eq_true rfl⟩))
(.reject ⟨1384, of_decide_eq_true rfl⟩)))))
(.reject ⟨1817, of_decide_eq_true rfl⟩))
(.reject ⟨861, of_decide_eq_true rfl⟩))
(.reject ⟨1812, of_decide_eq_true rfl⟩))
(.reject ⟨1768, of_decide_eq_true rfl⟩))
(.reject ⟨1765, of_decide_eq_true rfl⟩))
(.reject ⟨1714, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))
(.reject ⟨1712, of_decide_eq_true rfl⟩))
(.reject ⟨1656, of_decide_eq_true rfl⟩))
(.reject ⟨1603, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.reject ⟨1596, of_decide_eq_true rfl⟩))
(.reject ⟨1577, of_decide_eq_true rfl⟩))
(.reject ⟨1528, of_decide_eq_true rfl⟩))
(.reject ⟨1518, of_decide_eq_true rfl⟩))
(.reject ⟨1448, of_decide_eq_true rfl⟩))
(.reject ⟨1435, of_decide_eq_true rfl⟩))
(.reject ⟨510, of_decide_eq_true rfl⟩))
(.reject ⟨20, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨400, of_decide_eq_true rfl⟩))
(.reject ⟨458, of_decide_eq_true rfl⟩))
(.reject ⟨1423, of_decide_eq_true rfl⟩))
(.reject ⟨1374, of_decide_eq_true rfl⟩))
(.reject ⟨1364, of_decide_eq_true rfl⟩))
(.reject ⟨1357, of_decide_eq_true rfl⟩))
(.reject ⟨1336, of_decide_eq_true rfl⟩)))))
(.reject ⟨1208, of_decide_eq_true rfl⟩))
(.reject ⟨1183, of_decide_eq_true rfl⟩))
(.reject ⟨682, of_decide_eq_true rfl⟩))
(.reject ⟨672, of_decide_eq_true rfl⟩))
(.reject ⟨287, of_decide_eq_true rfl⟩))
(.reject ⟨187, of_decide_eq_true rfl⟩))
(.reject ⟨1167, of_decide_eq_true rfl⟩))
(.reject ⟨1141, of_decide_eq_true rfl⟩))
(.reject ⟨1131, of_decide_eq_true rfl⟩))
(.reject ⟨1127, of_decide_eq_true rfl⟩))
(.reject ⟨1114, of_decide_eq_true rfl⟩))
(.reject ⟨1124, of_decide_eq_true rfl⟩))
(.reject ⟨1103, of_decide_eq_true rfl⟩))
(.reject ⟨1101, of_decide_eq_true rfl⟩))
(.reject ⟨1121, of_decide_eq_true rfl⟩))
(.reject ⟨1105, of_decide_eq_true rfl⟩))
(.reject ⟨1092, of_decide_eq_true rfl⟩))
(.reject ⟨699, of_decide_eq_true rfl⟩))
(.reject ⟨634, of_decide_eq_true rfl⟩))
(.reject ⟨250, of_decide_eq_true rfl⟩)))
(.reject ⟨107, of_decide_eq_true rfl⟩))))
(.reject ⟨886, of_decide_eq_true rfl⟩))
(.reject ⟨946, of_decide_eq_true rfl⟩))
(.reject ⟨871, of_decide_eq_true rfl⟩))
(.reject ⟨955, of_decide_eq_true rfl⟩))
(.reject ⟨820, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩))
(.reject ⟨755, of_decide_eq_true rfl⟩))
(.reject ⟨229, of_decide_eq_true rfl⟩))
(.reject ⟨195, of_decide_eq_true rfl⟩))
(.reject ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨597, of_decide_eq_true rfl⟩))
(.reject ⟨585, of_decide_eq_true rfl⟩))
(.reject ⟨569, of_decide_eq_true rfl⟩))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨507, of_decide_eq_true rfl⟩))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨487, of_decide_eq_true rfl⟩))
(.reject ⟨473, of_decide_eq_true rfl⟩))
(.reject ⟨188, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.reject ⟨71, of_decide_eq_true rfl⟩))
(.reject ⟨23, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨91, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨108, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨169, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨168, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨170, of_decide_eq_true rfl⟩)
(.split ⟨300, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨773, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨61, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨774, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨775, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.reject ⟨776, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨777, of_decide_eq_true rfl⟩)
(.split ⟨301, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨786, of_decide_eq_true rfl⟩)
(.split ⟨214, of_decide_eq_true rfl⟩
(.reject ⟨798, of_decide_eq_true rfl⟩)
(.split ⟨233, of_decide_eq_true rfl⟩
(.reject ⟨799, of_decide_eq_true rfl⟩)
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1395, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨1397, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1548, of_decide_eq_true rfl⟩)
(.split ⟨258, of_decide_eq_true rfl⟩
(.reject ⟨1761, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨197, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨781, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨973, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨106, of_decide_eq_true rfl⟩)
(.split ⟨265, of_decide_eq_true rfl⟩
(.split ⟨224, of_decide_eq_true rfl⟩
(.reject ⟨121, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨162, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨1232, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
(.split ⟨185, of_decide_eq_true rfl⟩
(.reject ⟨1268, of_decide_eq_true rfl⟩)
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.accept ⟨247, of_decide_eq_true rfl⟩)
(.reject ⟨1384, of_decide_eq_true rfl⟩))
(.reject ⟨1336, of_decide_eq_true rfl⟩)))))
(.reject ⟨1208, of_decide_eq_true rfl⟩))
(.reject ⟨1105, of_decide_eq_true rfl⟩))
(.reject ⟨699, of_decide_eq_true rfl⟩))
(.reject ⟨634, of_decide_eq_true rfl⟩))
(.reject ⟨250, of_decide_eq_true rfl⟩)))
(.reject ⟨107, of_decide_eq_true rfl⟩))))
(.reject ⟨955, of_decide_eq_true rfl⟩))
(.reject ⟨886, of_decide_eq_true rfl⟩))
(.reject ⟨866, of_decide_eq_true rfl⟩))
(.reject ⟨937, of_decide_eq_true rfl⟩)))
(.reject ⟨755, of_decide_eq_true rfl⟩))
(.reject ⟨704, of_decide_eq_true rfl⟩))
(.reject ⟨708, of_decide_eq_true rfl⟩))
(.reject ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨31, of_decide_eq_true rfl⟩))
(.reject ⟨595, of_decide_eq_true rfl⟩))
(.reject ⟨229, of_decide_eq_true rfl⟩))
(.reject ⟨195, of_decide_eq_true rfl⟩))
(.reject ⟨102, of_decide_eq_true rfl⟩))
(.reject ⟨726, of_decide_eq_true rfl⟩))
(.reject ⟨473, of_decide_eq_true rfl⟩))
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨65, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨192, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨7, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨22, of_decide_eq_true rfl⟩)
(.split ⟨170, of_decide_eq_true rfl⟩
(.reject ⟨25, of_decide_eq_true rfl⟩)
(.split ⟨197, of_decide_eq_true rfl⟩
(.reject ⟨26, of_decide_eq_true rfl⟩)
(.split ⟨223, of_decide_eq_true rfl⟩
(.reject ⟨27, of_decide_eq_true rfl⟩)
(.split ⟨200, of_decide_eq_true rfl⟩
(.reject ⟨28, of_decide_eq_true rfl⟩)
(.split ⟨303, of_decide_eq_true rfl⟩
(.reject ⟨29, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨76, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.reject ⟨80, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.reject ⟨81, of_decide_eq_true rfl⟩)
(.accept ⟨248, of_decide_eq_true rfl⟩))))
(.reject ⟨44, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨68, of_decide_eq_true rfl⟩)))))))))))))))))))))
(.reject ⟨353, of_decide_eq_true rfl⟩))))))
(.reject ⟨165, of_decide_eq_true rfl⟩)))))))))))))))))))))))))))))))))))))))))))))))
(.reject ⟨193, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨657, of_decide_eq_true rfl⟩))
(.reject ⟨523, of_decide_eq_true rfl⟩)))))))))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked449 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787582840668160000 0 cert449 = true := by
  decide +kernel
/-- The coverage subtree at node 331; `checked331` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert331 : Certificate 307 249 2458 := .split ⟨43, of_decide_eq_true rfl⟩ cert332 cert449
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked331 : Certificate.checkMask projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 0 cert331 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 0 8156349742295838919118020092784365345921550320770347926804968091985407490787582840668160000 8796093022208 ⟨43, of_decide_eq_true rfl⟩ cert332 cert449 (by decide +kernel) checked332 checked449
/-- The coverage subtree at node 329; `checked329` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert329 : Certificate 307 249 2458 := .split ⟨226, of_decide_eq_true rfl⟩ cert330 cert331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked329 : Certificate.checkMask projection candidates clauses 8156349742295838919117912252997696743362371652709999848282273543407717328497649630134140928 0 cert329 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919117912252997696743362371652709999848282273543407717328497649630134140928 0 8156349742295838919118020092784365345921550320770347926804968091985407490787574044575137792 107839786668602559178668060348078522694548577690162289924414440996864 ⟨226, of_decide_eq_true rfl⟩ cert330 cert331 (by decide +kernel) checked330 checked331
/-- The coverage subtree at node 327; `checked327` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert327 : Certificate 307 249 2458 := .split ⟨213, of_decide_eq_true rfl⟩ cert328 cert329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked327 : Certificate.checkMask projection candidates clauses 8156349742295838919117912239833660284792723315470246387823469503545830403429010723345268736 0 cert327 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838919117912239833660284792723315470246387823469503545830403429010723345268736 0 8156349742295838919117912252997696743362371652709999848282273543407717328497649630134140928 13164036458569648337239753460458804039861886925068638906788872192 ⟨213, of_decide_eq_true rfl⟩ cert328 cert329 (by decide +kernel) checked328 checked329
/-- The coverage subtree at node 325; `checked325` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert325 : Certificate 307 249 2458 := .split ⟨246, of_decide_eq_true rfl⟩ cert326 cert327
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked325 : Certificate.checkMask projection candidates clauses 8156349742295838806039700094017063191461683267923461374864500103506217083646213840617603072 0 cert325 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838806039700094017063191461683267923461374864500103506217083646213840617603072 0 8156349742295838919117912239833660284792723315470246387823469503545830403429010723345268736 113078212145816597093331040047546785012958969400039613319782796882727665664 ⟨246, of_decide_eq_true rfl⟩ cert326 cert327 (by decide +kernel) checked326 checked327
/-- The coverage subtree at node 323; `checked323` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert323 : Certificate 307 249 2458 := .split ⟨211, of_decide_eq_true rfl⟩ cert324 cert325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked323 : Certificate.checkMask projection candidates clauses 8156349742295838806039700090726054076819271183613523009749799093540745352379054113920385024 0 cert323 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838806039700090726054076819271183613523009749799093540745352379054113920385024 0 8156349742295838806039700094017063191461683267923461374864500103506217083646213840617603072 3291009114642412084309938365114701009965471731267159726697218048 ⟨211, of_decide_eq_true rfl⟩ cert324 cert325 (by decide +kernel) checked324 checked325
/-- The coverage subtree at node 321; `checked321` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert321 : Certificate 307 249 2458 := .split ⟨164, of_decide_eq_true rfl⟩ cert322 cert323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked321 : Certificate.checkMask projection candidates clauses 8156349742295838806039700090726054076819247799587325715303107834583421891850739618999697408 0 cert321 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838806039700090726054076819247799587325715303107834583421891850739618999697408 0 8156349742295838806039700090726054076819271183613523009749799093540745352379054113920385024 23384026197294446691258957323460528314494920687616 ⟨164, of_decide_eq_true rfl⟩ cert322 cert323 (by decide +kernel) checked322 checked323
/-- The coverage subtree at node 319; `checked319` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert319 : Certificate 307 249 2458 := .split ⟨148, of_decide_eq_true rfl⟩ cert320 cert321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked319 : Certificate.checkMask projection candidates clauses 8156349742295838806039700090726054076819247799230513792126617864318850399488365834904010752 0 cert319 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8156349742295838806039700090726054076819247799230513792126617864318850399488365834904010752 0 8156349742295838806039700090726054076819247799587325715303107834583421891850739618999697408 356811923176489970264571492362373784095686656 ⟨148, of_decide_eq_true rfl⟩ cert320 cert321 (by decide +kernel) checked320 checked321
/-- The coverage subtree at node 317; `checked317` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert317 : Certificate 307 249 2458 := .split ⟨292, of_decide_eq_true rfl⟩ cert318 cert319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked317 : Certificate.checkMask projection candidates clauses 8148392570513282219765213974755704943377640500817756228647570440688559847536165300895481856 0 cert317 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8148392570513282219765213974755704943377640500817756228647570440688559847536165300895481856 0 8156349742295838806039700090726054076819247799230513792126617864318850399488365834904010752 7957171782556586274486115970349133441607298412757563479047423630290551952200534008528896 ⟨292, of_decide_eq_true rfl⟩ cert318 cert319 (by decide +kernel) checked318 checked319
/-- The coverage subtree at node 315; `checked315` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert315 : Certificate 307 249 2458 := .split ⟨302, of_decide_eq_true rfl⟩ cert316 cert317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked315 : Certificate.checkMask projection candidates clauses 248665175337874691431221118192299171766926154011226103008643271034648482818476161892352 0 cert315 = true := by
  exact Certificate.checkMask_split projection candidates clauses 248665175337874691431221118192299171766926154011226103008643271034648482818476161892352 0 8148392570513282219765213974755704943377640500817756228647570440688559847536165300895481856 8148143905337944345073782753637512644205873574663745002544561797417525199053346824733589504 ⟨302, of_decide_eq_true rfl⟩ cert316 cert317 (by decide +kernel) checked316 checked317
/-- The coverage subtree at node 313; `checked313` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert313 : Certificate 307 249 2458 := .split ⟨38, of_decide_eq_true rfl⟩ cert314 cert315
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked313 : Certificate.checkMask projection candidates clauses 248665175337874691431221118192299171766926154011226103008643271034648482818201283985408 0 cert313 = true := by
  exact Certificate.checkMask_split projection candidates clauses 248665175337874691431221118192299171766926154011226103008643271034648482818201283985408 0 248665175337874691431221118192299171766926154011226103008643271034648482818476161892352 274877906944 ⟨38, of_decide_eq_true rfl⟩ cert314 cert315 (by decide +kernel) checked314 checked315
/-- The coverage subtree at node 311; `checked311` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert311 : Certificate 307 249 2458 := .split ⟨287, of_decide_eq_true rfl⟩ cert312 cert313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked311 : Certificate.checkMask projection candidates clauses 3557132981370353529994118888751716698078612552244288411282588068734311934596218880 0 cert311 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3557132981370353529994118888751716698078612552244288411282588068734311934596218880 0 248665175337874691431221118192299171766926154011226103008643271034648482818201283985408 248661618204893321077691124073410420050228075398673858720231988446579748506266687766528 ⟨287, of_decide_eq_true rfl⟩ cert312 cert313 (by decide +kernel) checked312 checked313
/-- The coverage subtree at node 309; `checked309` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert309 : Certificate 307 249 2458 := .split ⟨147, of_decide_eq_true rfl⟩ cert310 cert311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked309 : Certificate.checkMask projection candidates clauses 3557132981370353529994118888751716697900206590656043426150302322553125042548375552 0 cert309 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3557132981370353529994118888751716697900206590656043426150302322553125042548375552 0 3557132981370353529994118888751716698078612552244288411282588068734311934596218880 178405961588244985132285746181186892047843328 ⟨147, of_decide_eq_true rfl⟩ cert310 cert311 (by decide +kernel) checked310 checked311
/-- The coverage subtree at node 307; `checked307` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert307 : Certificate 307 249 2458 := .split ⟨144, of_decide_eq_true rfl⟩ cert308 cert309
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked307 : Certificate.checkMask projection candidates clauses 3557132981370353529994118888751716697877905845457512803008766604280476681042395136 0 cert307 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3557132981370353529994118888751716697877905845457512803008766604280476681042395136 0 3557132981370353529994118888751716697900206590656043426150302322553125042548375552 22300745198530623141535718272648361505980416 ⟨144, of_decide_eq_true rfl⟩ cert308 cert309 (by decide +kernel) checked308 checked309
/-- The coverage subtree at node 305; `checked305` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert305 : Certificate 307 249 2458 := .split ⟨142, of_decide_eq_true rfl⟩ cert306 cert307
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked305 : Certificate.checkMask projection candidates clauses 3557132981370353529994118888751716697872330659157880147223382674712314590665900032 0 cert305 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3557132981370353529994118888751716697872330659157880147223382674712314590665900032 0 3557132981370353529994118888751716697877905845457512803008766604280476681042395136 5575186299632655785383929568162090376495104 ⟨142, of_decide_eq_true rfl⟩ cert306 cert307 (by decide +kernel) checked306 checked307
/-- The coverage subtree at node 303; `checked303` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert303 : Certificate 307 249 2458 := .split ⟨267, of_decide_eq_true rfl⟩ cert304 cert305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked303 : Certificate.checkMask projection candidates clauses 3319990782612329961766645511453923862588833730562648272070573542664108501163311104 0 cert303 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3319990782612329961766645511453923862588833730562648272070573542664108501163311104 0 3557132981370353529994118888751716697872330659157880147223382674712314590665900032 237142198758023568227473377297792835283496928595231875152809132048206089502588928 ⟨267, of_decide_eq_true rfl⟩ cert304 cert305 (by decide +kernel) checked304 checked305
/-- The coverage subtree at node 301; `checked301` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert301 : Certificate 307 249 2458 := .split ⟨212, of_decide_eq_true rfl⟩ cert302 cert303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked301 : Certificate.checkMask projection candidates clauses 3319990782612329955184627282169099693968957000333246252139630080129789047768875008 0 cert301 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3319990782612329955184627282169099693968957000333246252139630080129789047768875008 0 3319990782612329961766645511453923862588833730562648272070573542664108501163311104 6582018229284824168619876730229402019930943462534319453394436096 ⟨212, of_decide_eq_true rfl⟩ cert302 cert303 (by decide +kernel) checked302 checked303
/-- The coverage subtree at node 299; `checked299` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert299 : Certificate 307 249 2458 := .split ⟨268, of_decide_eq_true rfl⟩ cert300 cert301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked299 : Certificate.checkMask projection candidates clauses 2845706385096282818729680527573514023401963143142782501834011816033376868763697152 0 cert299 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2845706385096282818729680527573514023401963143142782501834011816033376868763697152 0 3319990782612329955184627282169099693968957000333246252139630080129789047768875008 474284397516047136454946754595585670566993857190463750305618264096412179005177856 ⟨268, of_decide_eq_true rfl⟩ cert300 cert301 (by decide +kernel) checked300 checked301
/-- The coverage subtree at node 297; `checked297` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert297 : Certificate 307 249 2458 := .split ⟨78, of_decide_eq_true rfl⟩ cert298 cert299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked297 : Certificate.checkMask projection candidates clauses 2845706385096282818729680527573514023401963143142782501833709584578473211470020608 0 cert297 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2845706385096282818729680527573514023401963143142782501833709584578473211470020608 0 2845706385096282818729680527573514023401963143142782501834011816033376868763697152 302231454903657293676544 ⟨78, of_decide_eq_true rfl⟩ cert298 cert299 (by decide +kernel) checked298 checked299
/-- The coverage subtree at node 295; `checked295` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert295 : Certificate 307 249 2458 := .split ⟨269, of_decide_eq_true rfl⟩ cert296 cert297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked295 : Certificate.checkMask projection candidates clauses 1897137590064188545819787018382342682267975428761855001222473056385648853459664896 0 cert295 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1897137590064188545819787018382342682267975428761855001222473056385648853459664896 0 2845706385096282818729680527573514023401963143142782501833709584578473211470020608 948568795032094272909893509191171341133987714380927500611236528192824358010355712 ⟨269, of_decide_eq_true rfl⟩ cert296 cert297 (by decide +kernel) checked296 checked297
/-- The coverage subtree at node 293; `checked293` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert293 : Certificate 307 249 2458 := .split ⟨37, of_decide_eq_true rfl⟩ cert294 cert295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked293 : Certificate.checkMask projection candidates clauses 1897137590064188545819787018382342682267975428761855001222473056385648716020711424 0 cert293 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1897137590064188545819787018382342682267975428761855001222473056385648716020711424 0 1897137590064188545819787018382342682267975428761855001222473056385648853459664896 137438953472 ⟨37, of_decide_eq_true rfl⟩ cert294 cert295 (by decide +kernel) checked294 checked295
/-- The coverage subtree at node 1; `checked1` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert1 : Certificate 307 249 2458 := .split ⟨270, of_decide_eq_true rfl⟩ cert2 cert293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked1 : Certificate.checkMask projection candidates clauses 0 0 cert1 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 0 1897137590064188545819787018382342682267975428761855001222473056385648716020711424 1897137590064188545819787018382342682267975428761855001222473056385648716020711424 ⟨270, of_decide_eq_true rfl⟩ cert2 cert293 (by decide +kernel) checked2 checked293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem coverage (r : Row 307) (h : ∀ i, Satisfies (clauses i) r) :
    ∃ j, (fun i ↦ r (projection i)) = candidates j :=
  Certificate.coversMask projection candidates clauses cert1 checked1 r h
end TopologyByExample.Slices.WeakSeparation.Candidates
