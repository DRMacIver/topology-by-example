/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
public import TopologyByExample.Slices.Sparse
public import TopologyByExample.Generated.StudyTheory

/-!
Generated candidate coverage for every topological space, using canonical
implication proofs. Candidate realizability is not asserted.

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
namespace TopologyByExample.Slices.CompactHausdorff.Candidates
@[expose] section
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 0 of `rowValue` covering candidate indices `0` to `127`. -/
def rowValueChunk0 (i : Fin 598) : Nat := (if i.val < 64 then (if i.val < 32 then (if i.val < 16 then (if i.val < 8 then (if i.val < 4 then (if i.val < 2 then (if i.val < 1 then 0 else 134217728) else (if i.val < 3 then 1048576 else 131072)) else (if i.val < 6 then (if i.val < 5 then 134348800 else 1179648) else (if i.val < 7 then 16384 else 134234112))) else (if i.val < 12 then (if i.val < 10 then (if i.val < 9 then 4210688 else 138428416) else (if i.val < 11 then 1064960 else 5259264)) else (if i.val < 14 then (if i.val < 13 then 7356416 else 8192) else (if i.val < 15 then 134225920 else 1056768)))) else (if i.val < 24 then (if i.val < 20 then (if i.val < 18 then (if i.val < 17 then 139264 else 134356992) else (if i.val < 19 then 1187840 else 24576)) else (if i.val < 22 then (if i.val < 21 then 134242304 else 1073152) else (if i.val < 23 then 12288 else 134230016))) else (if i.val < 28 then (if i.val < 26 then (if i.val < 25 then 1060864 else 1585152) else (if i.val < 27 then 143360 else 134361088)) else (if i.val < 30 then (if i.val < 29 then 1191936 else 1716224) else (if i.val < 31 then 14336 else 134232064))))) else (if i.val < 48 then (if i.val < 40 then (if i.val < 36 then (if i.val < 34 then (if i.val < 33 then 1062912 else 1587200) else (if i.val < 35 then 145408 else 134363136)) else (if i.val < 38 then (if i.val < 37 then 8534016 else 142751744) else (if i.val < 39 then 1193984 else 9582592))) else (if i.val < 44 then (if i.val < 42 then (if i.val < 41 then 1718272 else 10106880) else (if i.val < 43 then 1024 else 134218752)) else (if i.val < 46 then (if i.val < 45 then 1049600 else 132096) else (if i.val < 47 then 134349824 else 1180672)))) else (if i.val < 56 then (if i.val < 52 then (if i.val < 50 then (if i.val < 49 then 9216 else 134226944) else (if i.val < 51 then 1057792 else 140288)) else (if i.val < 54 then (if i.val < 53 then 134358016 else 1188864) else (if i.val < 55 then 13312 else 134231040))) else (if i.val < 60 then (if i.val < 58 then (if i.val < 57 then 1061888 else 1586176) else (if i.val < 59 then 144384 else 134362112)) else (if i.val < 62 then (if i.val < 61 then 1192960 else 1717248) else (if i.val < 63 then 13824 else 134231552)))))) else (if i.val < 96 then (if i.val < 80 then (if i.val < 72 then (if i.val < 68 then (if i.val < 66 then (if i.val < 65 then 1062400 else 1586688) else (if i.val < 67 then 16128 else 134233856)) else (if i.val < 70 then (if i.val < 69 then 67124992 else 201342720) else (if i.val < 71 then 100679424 else 234897152))) else (if i.val < 76 then (if i.val < 74 then (if i.val < 73 then 1064704 else 68173568) else (if i.val < 75 then 101728000 else 1588992)) else (if i.val < 78 then (if i.val < 77 then 102252288 else 147200) else (if i.val < 79 then 134364928 else 67256064)))) else (if i.val < 88 then (if i.val < 84 then (if i.val < 82 then (if i.val < 81 then 201473792 else 100810496) else (if i.val < 83 then 235028224 else 1195776)) else (if i.val < 86 then (if i.val < 85 then 68304640 else 101859072) else (if i.val < 87 then 1720064 else 102383360))) else (if i.val < 92 then (if i.val < 90 then (if i.val < 89 then 212736 else 134430464) else (if i.val < 91 then 67321600 else 201539328)) else (if i.val < 94 then (if i.val < 93 then 100876032 else 235093760) else (if i.val < 95 then 1261312 else 68370176))))) else (if i.val < 112 then (if i.val < 104 then (if i.val < 100 then (if i.val < 98 then (if i.val < 97 then 101924608 else 102448896) else (if i.val < 99 then 16448 else 134234176)) else (if i.val < 102 then (if i.val < 101 then 1065024 else 7356480) else (if i.val < 103 then 24640 else 134242368))) else (if i.val < 108 then (if i.val < 106 then (if i.val < 105 then 16801856 else 151019584) else (if i.val < 107 then 1073216 else 17850432)) else (if i.val < 110 then (if i.val < 109 then 8 else 134217736) else (if i.val < 111 then 1048584 else 131080)))) else (if i.val < 120 then (if i.val < 116 then (if i.val < 114 then (if i.val < 113 then 134348808 else 1179656) else (if i.val < 115 then 16392 else 134234120)) else (if i.val < 118 then (if i.val < 117 then 4210696 else 138428424) else (if i.val < 119 then 1064968 else 5259272))) else (if i.val < 124 then (if i.val < 122 then (if i.val < 121 then 7356424 else 8200) else (if i.val < 123 then 134225928 else 1056776)) else (if i.val < 126 then (if i.val < 125 then 139272 else 134357000) else (if i.val < 127 then 1187848 else 24584)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 1 of `rowValue` covering candidate indices `128` to `255`. -/
def rowValueChunk1 (i : Fin 598) : Nat := (if i.val < 192 then (if i.val < 160 then (if i.val < 144 then (if i.val < 136 then (if i.val < 132 then (if i.val < 130 then (if i.val < 129 then 134242312 else 1073160) else (if i.val < 131 then 12296 else 134230024)) else (if i.val < 134 then (if i.val < 133 then 1060872 else 143368) else (if i.val < 135 then 134361096 else 1191944))) else (if i.val < 140 then (if i.val < 138 then (if i.val < 137 then 14344 else 134232072) else (if i.val < 139 then 1062920 else 145416)) else (if i.val < 142 then (if i.val < 141 then 134363144 else 8534024) else (if i.val < 143 then 142751752 else 1193992)))) else (if i.val < 152 then (if i.val < 148 then (if i.val < 146 then (if i.val < 145 then 9582600 else 1032) else (if i.val < 147 then 134218760 else 1049608)) else (if i.val < 150 then (if i.val < 149 then 132104 else 134349832) else (if i.val < 151 then 1180680 else 9224))) else (if i.val < 156 then (if i.val < 154 then (if i.val < 153 then 134226952 else 1057800) else (if i.val < 155 then 140296 else 134358024)) else (if i.val < 158 then (if i.val < 157 then 1188872 else 13320) else (if i.val < 159 then 134231048 else 1061896))))) else (if i.val < 176 then (if i.val < 168 then (if i.val < 164 then (if i.val < 162 then (if i.val < 161 then 144392 else 134362120) else (if i.val < 163 then 1192968 else 72)) else (if i.val < 166 then (if i.val < 165 then 134217800 else 1048648) else (if i.val < 167 then 131144 else 134348872))) else (if i.val < 172 then (if i.val < 170 then (if i.val < 169 then 1179720 else 16456) else (if i.val < 171 then 134234184 else 1065032)) else (if i.val < 174 then (if i.val < 173 then 7356488 else 8264) else (if i.val < 175 then 134225992 else 1056840)))) else (if i.val < 184 then (if i.val < 180 then (if i.val < 178 then (if i.val < 177 then 139336 else 134357064) else (if i.val < 179 then 1187912 else 24648)) else (if i.val < 182 then (if i.val < 181 then 134242376 else 1073224) else (if i.val < 183 then 12360 else 134230088))) else (if i.val < 188 then (if i.val < 186 then (if i.val < 185 then 1060936 else 143432) else (if i.val < 187 then 134361160 else 1192008)) else (if i.val < 190 then (if i.val < 189 then 1096 else 134218824) else (if i.val < 191 then 1049672 else 132168)))))) else (if i.val < 224 then (if i.val < 208 then (if i.val < 200 then (if i.val < 196 then (if i.val < 194 then (if i.val < 193 then 134349896 else 1180744) else (if i.val < 195 then 9288 else 134227016)) else (if i.val < 198 then (if i.val < 197 then 1057864 else 140360) else (if i.val < 199 then 134358088 else 1188936))) else (if i.val < 204 then (if i.val < 202 then (if i.val < 201 then 13384 else 134231112) else (if i.val < 203 then 1061960 else 144456)) else (if i.val < 206 then (if i.val < 205 then 134362184 else 1193032) else (if i.val < 207 then 104 else 134217832)))) else (if i.val < 216 then (if i.val < 212 then (if i.val < 210 then (if i.val < 209 then 1048680 else 131176) else (if i.val < 211 then 134348904 else 1179752)) else (if i.val < 214 then (if i.val < 213 then 16488 else 134234216) else (if i.val < 215 then 1065064 else 7356520))) else (if i.val < 220 then (if i.val < 218 then (if i.val < 217 then 8296 else 134226024) else (if i.val < 219 then 16785512 else 151003240)) else (if i.val < 222 then (if i.val < 221 then 1056872 else 17834088) else (if i.val < 223 then 139368 else 134357096))))) else (if i.val < 240 then (if i.val < 232 then (if i.val < 228 then (if i.val < 226 then (if i.val < 225 then 1187944 else 24680) else (if i.val < 227 then 134242408 else 16801896)) else (if i.val < 230 then (if i.val < 229 then 151019624 else 1073256) else (if i.val < 231 then 17850472 else 12392))) else (if i.val < 236 then (if i.val < 234 then (if i.val < 233 then 134230120 else 16789608) else (if i.val < 235 then 151007336 else 1060968)) else (if i.val < 238 then (if i.val < 237 then 17838184 else 143464) else (if i.val < 239 then 134361192 else 1192040)))) else (if i.val < 248 then (if i.val < 244 then (if i.val < 242 then (if i.val < 241 then 1128 else 134218856) else (if i.val < 243 then 1049704 else 263272)) else (if i.val < 246 then (if i.val < 245 then 134481000 else 1311848) else (if i.val < 247 then 132200 else 134349928))) else (if i.val < 252 then (if i.val < 250 then (if i.val < 249 then 1180776 else 394344) else (if i.val < 251 then 134612072 else 1442920)) else (if i.val < 254 then (if i.val < 253 then 9320 else 134227048) else (if i.val < 255 then 1057896 else 271464)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 2 of `rowValue` covering candidate indices `256` to `383`. -/
def rowValueChunk2 (i : Fin 598) : Nat := (if i.val < 320 then (if i.val < 288 then (if i.val < 272 then (if i.val < 264 then (if i.val < 260 then (if i.val < 258 then (if i.val < 257 then 134489192 else 1320040) else (if i.val < 259 then 140392 else 134358120)) else (if i.val < 262 then (if i.val < 261 then 1188968 else 402536) else (if i.val < 263 then 134620264 else 1451112))) else (if i.val < 268 then (if i.val < 266 then (if i.val < 265 then 13416 else 134231144) else (if i.val < 267 then 1061992 else 275560)) else (if i.val < 270 then (if i.val < 269 then 134493288 else 1324136) else (if i.val < 271 then 144488 else 134362216)))) else (if i.val < 280 then (if i.val < 276 then (if i.val < 274 then (if i.val < 273 then 1193064 else 406632) else (if i.val < 275 then 134624360 else 1455208)) else (if i.val < 278 then (if i.val < 277 then 12 else 134217740) else (if i.val < 279 then 1048588 else 131084))) else (if i.val < 284 then (if i.val < 282 then (if i.val < 281 then 134348812 else 1179660) else (if i.val < 283 then 8204 else 134225932)) else (if i.val < 286 then (if i.val < 285 then 1056780 else 139276) else (if i.val < 287 then 134357004 else 1187852))))) else (if i.val < 304 then (if i.val < 296 then (if i.val < 292 then (if i.val < 290 then (if i.val < 289 then 12300 else 134230028) else (if i.val < 291 then 1060876 else 1585164)) else (if i.val < 294 then (if i.val < 293 then 143372 else 134361100) else (if i.val < 295 then 1191948 else 1716236))) else (if i.val < 300 then (if i.val < 298 then (if i.val < 297 then 14348 else 134232076) else (if i.val < 299 then 1062924 else 1587212)) else (if i.val < 302 then (if i.val < 301 then 145420 else 134363148) else (if i.val < 303 then 8534028 else 142751756)))) else (if i.val < 312 then (if i.val < 308 then (if i.val < 306 then (if i.val < 305 then 1193996 else 9582604) else (if i.val < 307 then 1718284 else 10106892)) else (if i.val < 310 then (if i.val < 309 then 1036 else 134218764) else (if i.val < 311 then 1049612 else 132108))) else (if i.val < 316 then (if i.val < 314 then (if i.val < 313 then 134349836 else 1180684) else (if i.val < 315 then 9228 else 134226956)) else (if i.val < 318 then (if i.val < 317 then 1057804 else 140300) else (if i.val < 319 then 134358028 else 1188876)))))) else (if i.val < 352 then (if i.val < 336 then (if i.val < 328 then (if i.val < 324 then (if i.val < 322 then (if i.val < 321 then 13324 else 134231052) else (if i.val < 323 then 1061900 else 1586188)) else (if i.val < 326 then (if i.val < 325 then 144396 else 134362124) else (if i.val < 327 then 1192972 else 1717260))) else (if i.val < 332 then (if i.val < 330 then (if i.val < 329 then 13836 else 134231564) else (if i.val < 331 then 1062412 else 1586700)) else (if i.val < 334 then (if i.val < 333 then 16140 else 134233868) else (if i.val < 335 then 67125004 else 201342732)))) else (if i.val < 344 then (if i.val < 340 then (if i.val < 338 then (if i.val < 337 then 100679436 else 234897164) else (if i.val < 339 then 1064716 else 68173580)) else (if i.val < 342 then (if i.val < 341 then 101728012 else 1589004) else (if i.val < 343 then 102252300 else 147212))) else (if i.val < 348 then (if i.val < 346 then (if i.val < 345 then 134364940 else 67256076) else (if i.val < 347 then 201473804 else 100810508)) else (if i.val < 350 then (if i.val < 349 then 235028236 else 1195788) else (if i.val < 351 then 68304652 else 101859084))))) else (if i.val < 368 then (if i.val < 360 then (if i.val < 356 then (if i.val < 354 then (if i.val < 353 then 1720076 else 102383372) else (if i.val < 355 then 212748 else 134430476)) else (if i.val < 358 then (if i.val < 357 then 67321612 else 201539340) else (if i.val < 359 then 100876044 else 235093772))) else (if i.val < 364 then (if i.val < 362 then (if i.val < 361 then 1261324 else 68370188) else (if i.val < 363 then 101924620 else 102448908)) else (if i.val < 366 then (if i.val < 365 then 16268 else 134233996) else (if i.val < 367 then 67125132 else 201342860)))) else (if i.val < 376 then (if i.val < 372 then (if i.val < 370 then (if i.val < 369 then 100679564 else 234897292) else (if i.val < 371 then 1064844 else 68173708)) else (if i.val < 374 then (if i.val < 373 then 101728140 else 147340) else (if i.val < 375 then 134365068 else 67256204))) else (if i.val < 380 then (if i.val < 378 then (if i.val < 377 then 201473932 else 100810636) else (if i.val < 379 then 235028364 else 1195916)) else (if i.val < 382 then (if i.val < 381 then 68304780 else 101859212) else (if i.val < 383 then 212876 else 134430604)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 3 of `rowValue` covering candidate indices `384` to `511`. -/
def rowValueChunk3 (i : Fin 598) : Nat := (if i.val < 448 then (if i.val < 416 then (if i.val < 400 then (if i.val < 392 then (if i.val < 388 then (if i.val < 386 then (if i.val < 385 then 67321740 else 201539468) else (if i.val < 387 then 100876172 else 235093900)) else (if i.val < 390 then (if i.val < 389 then 8601484 else 142819212) else (if i.val < 391 then 1261452 else 68370316))) else (if i.val < 396 then (if i.val < 394 then (if i.val < 393 then 101924748 else 9650060) else (if i.val < 395 then 76 else 134217804)) else (if i.val < 398 then (if i.val < 397 then 1048652 else 131148) else (if i.val < 399 then 134348876 else 1179724)))) else (if i.val < 408 then (if i.val < 404 then (if i.val < 402 then (if i.val < 401 then 8268 else 134225996) else (if i.val < 403 then 1056844 else 139340)) else (if i.val < 406 then (if i.val < 405 then 134357068 else 1187916) else (if i.val < 407 then 12364 else 134230092))) else (if i.val < 412 then (if i.val < 410 then (if i.val < 409 then 1060940 else 143436) else (if i.val < 411 then 134361164 else 1192012)) else (if i.val < 414 then (if i.val < 413 then 14412 else 134232140) else (if i.val < 415 then 1062988 else 145484))))) else (if i.val < 432 then (if i.val < 424 then (if i.val < 420 then (if i.val < 418 then (if i.val < 417 then 134363212 else 1194060) else (if i.val < 419 then 1100 else 134218828)) else (if i.val < 422 then (if i.val < 421 then 1049676 else 132172) else (if i.val < 423 then 134349900 else 1180748))) else (if i.val < 428 then (if i.val < 426 then (if i.val < 425 then 9292 else 134227020) else (if i.val < 427 then 1057868 else 140364)) else (if i.val < 430 then (if i.val < 429 then 134358092 else 1188940) else (if i.val < 431 then 13388 else 134231116)))) else (if i.val < 440 then (if i.val < 436 then (if i.val < 434 then (if i.val < 433 then 1061964 else 144460) else (if i.val < 435 then 134362188 else 1193036)) else (if i.val < 438 then (if i.val < 437 then 13900 else 134231628) else (if i.val < 439 then 1062476 else 16204))) else (if i.val < 444 then (if i.val < 442 then (if i.val < 441 then 134233932 else 67125068) else (if i.val < 443 then 201342796 else 1064780)) else (if i.val < 446 then (if i.val < 445 then 68173644 else 147276) else (if i.val < 447 then 134365004 else 67256140)))))) else (if i.val < 480 then (if i.val < 464 then (if i.val < 456 then (if i.val < 452 then (if i.val < 450 then (if i.val < 449 then 201473868 else 1195852) else (if i.val < 451 then 68304716 else 16332)) else (if i.val < 454 then (if i.val < 453 then 134234060 else 67125196) else (if i.val < 455 then 201342924 else 1064908))) else (if i.val < 460 then (if i.val < 458 then (if i.val < 457 then 68173772 else 147404) else (if i.val < 459 then 134365132 else 67256268)) else (if i.val < 462 then (if i.val < 461 then 201473996 else 1195980) else (if i.val < 463 then 68304844 else 245708)))) else (if i.val < 472 then (if i.val < 468 then (if i.val < 466 then (if i.val < 465 then 134463436 else 67354572) else (if i.val < 467 then 201572300 else 8634316)) else (if i.val < 470 then (if i.val < 469 then 142852044 else 1294284) else (if i.val < 471 then 68403148 else 9682892))) else (if i.val < 476 then (if i.val < 474 then (if i.val < 473 then 108 else 134217836) else (if i.val < 475 then 1048684 else 131180)) else (if i.val < 478 then (if i.val < 477 then 134348908 else 1179756) else (if i.val < 479 then 8300 else 134226028))))) else (if i.val < 496 then (if i.val < 488 then (if i.val < 484 then (if i.val < 482 then (if i.val < 481 then 16785516 else 151003244) else (if i.val < 483 then 1056876 else 17834092)) else (if i.val < 486 then (if i.val < 485 then 139372 else 134357100) else (if i.val < 487 then 1187948 else 12396))) else (if i.val < 492 then (if i.val < 490 then (if i.val < 489 then 134230124 else 16789612) else (if i.val < 491 then 151007340 else 1060972)) else (if i.val < 494 then (if i.val < 493 then 17838188 else 1585260) else (if i.val < 495 then 143468 else 134361196)))) else (if i.val < 504 then (if i.val < 500 then (if i.val < 498 then (if i.val < 497 then 1192044 else 1716332) else (if i.val < 499 then 14444 else 134232172)) else (if i.val < 502 then (if i.val < 501 then 1063020 else 1587308) else (if i.val < 503 then 145516 else 134363244))) else (if i.val < 508 then (if i.val < 506 then (if i.val < 505 then 1194092 else 1718380) else (if i.val < 507 then 1132 else 134218860)) else (if i.val < 510 then (if i.val < 509 then 1049708 else 263276) else (if i.val < 511 then 134481004 else 1311852)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 4 of `rowValue` covering candidate indices `512` to `597`. -/
def rowValueChunk4 (i : Fin 598) : Nat := (if i.val < 555 then (if i.val < 533 then (if i.val < 522 then (if i.val < 517 then (if i.val < 514 then (if i.val < 513 then 132204 else 134349932) else (if i.val < 515 then 1180780 else (if i.val < 516 then 394348 else 134612076))) else (if i.val < 519 then (if i.val < 518 then 1442924 else 9324) else (if i.val < 520 then 134227052 else (if i.val < 521 then 1057900 else 271468)))) else (if i.val < 527 then (if i.val < 524 then (if i.val < 523 then 134489196 else 1320044) else (if i.val < 525 then 140396 else (if i.val < 526 then 134358124 else 1188972))) else (if i.val < 530 then (if i.val < 528 then 402540 else (if i.val < 529 then 134620268 else 1451116)) else (if i.val < 531 then 13420 else (if i.val < 532 then 134231148 else 1061996))))) else (if i.val < 544 then (if i.val < 538 then (if i.val < 535 then (if i.val < 534 then 1586284 else 275564) else (if i.val < 536 then 134493292 else (if i.val < 537 then 1324140 else 1848428))) else (if i.val < 541 then (if i.val < 539 then 144492 else (if i.val < 540 then 134362220 else 1193068)) else (if i.val < 542 then 1717356 else (if i.val < 543 then 406636 else 134624364)))) else (if i.val < 549 then (if i.val < 546 then (if i.val < 545 then 1455212 else 1979500) else (if i.val < 547 then 13932 else (if i.val < 548 then 134231660 else 1062508))) else (if i.val < 552 then (if i.val < 550 then 1586796 else (if i.val < 551 then 276076 else 134493804)) else (if i.val < 553 then 1324652 else (if i.val < 554 then 1848940 else 16236)))))) else (if i.val < 576 then (if i.val < 565 then (if i.val < 560 then (if i.val < 557 then (if i.val < 556 then 134233964 else 1064812) else (if i.val < 558 then 1589100 else (if i.val < 559 then 278380 else 134496108))) else (if i.val < 562 then (if i.val < 561 then 1326956 else 1851244) else (if i.val < 563 then 147308 else (if i.val < 564 then 134365036 else 1195884)))) else (if i.val < 570 then (if i.val < 567 then (if i.val < 566 then 1720172 else 409452) else (if i.val < 568 then 134627180 else (if i.val < 569 then 1458028 else 1982316))) else (if i.val < 573 then (if i.val < 571 then 16364 else (if i.val < 572 then 134234092 else 1064940)) else (if i.val < 574 then 278508 else (if i.val < 575 then 134496236 else 1327084))))) else (if i.val < 587 then (if i.val < 581 then (if i.val < 578 then (if i.val < 577 then 147436 else 134365164) else (if i.val < 579 then 1196012 else (if i.val < 580 then 409580 else 134627308))) else (if i.val < 584 then (if i.val < 582 then 1458156 else (if i.val < 583 then 245740 else 134463468)) else (if i.val < 585 then 1294316 else (if i.val < 586 then 507884 else 134725612)))) else (if i.val < 592 then (if i.val < 589 then (if i.val < 588 then 8896492 else 1556460) else (if i.val < 590 then 9945068 else (if i.val < 591 then 117948412 else 252166140))) else (if i.val < 595 then (if i.val < 593 then 126337020 else (if i.val < 594 then 260554748 else 127385596)) else (if i.val < 596 then 127909886 else (if i.val < 597 then 134193151 else 268410879)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The natural-number encoding of each candidate, with the first coordinate as bit zero. -/
def rowValue (i : Fin 598) : Nat := (if i.val < 256 then (if i.val < 128 then rowValueChunk0 i else rowValueChunk1 i) else (if i.val < 384 then rowValueChunk2 i else (if i.val < 512 then rowValueChunk3 i else rowValueChunk4 i)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The finite table of candidate assignments to the projected study coordinates. -/
def candidates (i : Fin 598) (j : Fin 28) : Bool := (rowValue i).testBit j.val
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The inclusion of the ordered study coordinates into the full Boolean theory. -/
def projection (i : Fin 28) : Fin 135 := (if i.val < 14 then (if i.val < 7 then (if i.val < 3 then (if i.val < 1 then ⟨50, of_decide_eq_true rfl⟩ else (if i.val < 2 then ⟨35, of_decide_eq_true rfl⟩ else ⟨12, of_decide_eq_true rfl⟩)) else (if i.val < 5 then (if i.val < 4 then ⟨130, of_decide_eq_true rfl⟩ else ⟨81, of_decide_eq_true rfl⟩) else (if i.val < 6 then ⟨103, of_decide_eq_true rfl⟩ else ⟨29, of_decide_eq_true rfl⟩))) else (if i.val < 10 then (if i.val < 8 then ⟨52, of_decide_eq_true rfl⟩ else (if i.val < 9 then ⟨54, of_decide_eq_true rfl⟩ else ⟨104, of_decide_eq_true rfl⟩)) else (if i.val < 12 then (if i.val < 11 then ⟨34, of_decide_eq_true rfl⟩ else ⟨94, of_decide_eq_true rfl⟩) else (if i.val < 13 then ⟨105, of_decide_eq_true rfl⟩ else ⟨62, of_decide_eq_true rfl⟩)))) else (if i.val < 21 then (if i.val < 17 then (if i.val < 15 then ⟨25, of_decide_eq_true rfl⟩ else (if i.val < 16 then ⟨90, of_decide_eq_true rfl⟩ else ⟨65, of_decide_eq_true rfl⟩)) else (if i.val < 19 then (if i.val < 18 then ⟨22, of_decide_eq_true rfl⟩ else ⟨66, of_decide_eq_true rfl⟩) else (if i.val < 20 then ⟨98, of_decide_eq_true rfl⟩ else ⟨132, of_decide_eq_true rfl⟩))) else (if i.val < 24 then (if i.val < 22 then ⟨45, of_decide_eq_true rfl⟩ else (if i.val < 23 then ⟨46, of_decide_eq_true rfl⟩ else ⟨74, of_decide_eq_true rfl⟩)) else (if i.val < 26 then (if i.val < 25 then ⟨42, of_decide_eq_true rfl⟩ else ⟨43, of_decide_eq_true rfl⟩) else (if i.val < 27 then ⟨28, of_decide_eq_true rfl⟩ else ⟨24, of_decide_eq_true rfl⟩)))))
end
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The clauses of the encoded Boolean theory, indexed in certificate order. -/
noncomputable def clauses (i : Fin 891) : List (Literal 135) := (if i.val < 445 then (if i.val < 222 then (if i.val < 111 then (if i.val < 55 then (if i.val < 27 then (if i.val < 13 then (if i.val < 6 then (if i.val < 3 then (if i.val < 1 then [(⟨1, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 2 then [(⟨1, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨1, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)])) else (if i.val < 4 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else (if i.val < 5 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 9 then (if i.val < 7 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else (if i.val < 8 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])) else (if i.val < 11 then (if i.val < 10 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 12 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 20 then (if i.val < 16 then (if i.val < 14 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 15 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)])) else (if i.val < 18 then (if i.val < 17 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 19 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 23 then (if i.val < 21 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 22 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)])) else (if i.val < 25 then (if i.val < 24 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)]) else (if i.val < 26 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true), (⟨115, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 41 then (if i.val < 34 then (if i.val < 30 then (if i.val < 28 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 29 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])) else (if i.val < 32 then (if i.val < 31 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true), (⟨98, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]) else (if i.val < 33 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true), (⟨98, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨22, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 37 then (if i.val < 35 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 36 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)])) else (if i.val < 39 then (if i.val < 38 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)]) else (if i.val < 40 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 48 then (if i.val < 44 then (if i.val < 42 then [(⟨9, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else (if i.val < 43 then [(⟨9, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)])) else (if i.val < 46 then (if i.val < 45 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]) else (if i.val < 47 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 51 then (if i.val < 49 then [(⟨12, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else (if i.val < 50 then [(⟨12, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)])) else (if i.val < 53 then (if i.val < 52 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false)]) else (if i.val < 54 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 83 then (if i.val < 69 then (if i.val < 62 then (if i.val < 58 then (if i.val < 56 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false)] else (if i.val < 57 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 60 then (if i.val < 59 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]) else (if i.val < 61 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 65 then (if i.val < 63 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else (if i.val < 64 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)])) else (if i.val < 67 then (if i.val < 66 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 68 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 76 then (if i.val < 72 then (if i.val < 70 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)] else (if i.val < 71 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 74 then (if i.val < 73 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨17, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]) else (if i.val < 75 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 79 then (if i.val < 77 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else (if i.val < 78 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)])) else (if i.val < 81 then (if i.val < 80 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]) else (if i.val < 82 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 97 then (if i.val < 90 then (if i.val < 86 then (if i.val < 84 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 85 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, true)])) else (if i.val < 88 then (if i.val < 87 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]) else (if i.val < 89 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 93 then (if i.val < 91 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else (if i.val < 92 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)])) else (if i.val < 95 then (if i.val < 94 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨30, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)]) else (if i.val < 96 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨1, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨97, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 104 then (if i.val < 100 then (if i.val < 98 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else (if i.val < 99 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])) else (if i.val < 102 then (if i.val < 101 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]) else (if i.val < 103 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 107 then (if i.val < 105 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 106 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨23, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 109 then (if i.val < 108 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨23, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 110 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 166 then (if i.val < 138 then (if i.val < 124 then (if i.val < 117 then (if i.val < 114 then (if i.val < 112 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)] else (if i.val < 113 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)])) else (if i.val < 115 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else (if i.val < 116 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 120 then (if i.val < 118 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 119 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)])) else (if i.val < 122 then (if i.val < 121 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)]) else (if i.val < 123 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 131 then (if i.val < 127 then (if i.val < 125 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else (if i.val < 126 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)])) else (if i.val < 129 then (if i.val < 128 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)]) else (if i.val < 130 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 134 then (if i.val < 132 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 133 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 136 then (if i.val < 135 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨25, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false)]) else (if i.val < 137 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false)] else [(⟨25, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 152 then (if i.val < 145 then (if i.val < 141 then (if i.val < 139 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false)] else (if i.val < 140 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)])) else (if i.val < 143 then (if i.val < 142 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)]) else (if i.val < 144 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 148 then (if i.val < 146 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 147 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)])) else (if i.val < 150 then (if i.val < 149 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)]) else (if i.val < 151 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 159 then (if i.val < 155 then (if i.val < 153 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 154 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 157 then (if i.val < 156 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 158 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 162 then (if i.val < 160 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else (if i.val < 161 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)])) else (if i.val < 164 then (if i.val < 163 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]) else (if i.val < 165 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 194 then (if i.val < 180 then (if i.val < 173 then (if i.val < 169 then (if i.val < 167 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else (if i.val < 168 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true), (⟨30, of_decide_eq_true rfl⟩, false)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)])) else (if i.val < 171 then (if i.val < 170 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)]) else (if i.val < 172 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 176 then (if i.val < 174 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else (if i.val < 175 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)])) else (if i.val < 178 then (if i.val < 177 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)]) else (if i.val < 179 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 187 then (if i.val < 183 then (if i.val < 181 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 182 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)])) else (if i.val < 185 then (if i.val < 184 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)]) else (if i.val < 186 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 190 then (if i.val < 188 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else (if i.val < 189 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 192 then (if i.val < 191 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]) else (if i.val < 193 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 208 then (if i.val < 201 then (if i.val < 197 then (if i.val < 195 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 196 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 199 then (if i.val < 198 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 200 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 204 then (if i.val < 202 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else (if i.val < 203 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)])) else (if i.val < 206 then (if i.val < 205 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)]) else (if i.val < 207 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 215 then (if i.val < 211 then (if i.val < 209 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 210 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])) else (if i.val < 213 then (if i.val < 212 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]) else (if i.val < 214 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 218 then (if i.val < 216 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)] else (if i.val < 217 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)])) else (if i.val < 220 then (if i.val < 219 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)]) else (if i.val < 221 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 333 then (if i.val < 277 then (if i.val < 249 then (if i.val < 235 then (if i.val < 228 then (if i.val < 225 then (if i.val < 223 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else (if i.val < 224 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])) else (if i.val < 226 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else (if i.val < 227 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨62, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 231 then (if i.val < 229 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 230 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)])) else (if i.val < 233 then (if i.val < 232 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]) else (if i.val < 234 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨30, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 242 then (if i.val < 238 then (if i.val < 236 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨1, of_decide_eq_true rfl⟩, true)] else (if i.val < 237 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨76, of_decide_eq_true rfl⟩, true)])) else (if i.val < 240 then (if i.val < 239 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨19, of_decide_eq_true rfl⟩, false)]) else (if i.val < 241 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 245 then (if i.val < 243 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else (if i.val < 244 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true), (⟨97, of_decide_eq_true rfl⟩, false)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])) else (if i.val < 247 then (if i.val < 246 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)]) else (if i.val < 248 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 263 then (if i.val < 256 then (if i.val < 252 then (if i.val < 250 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else (if i.val < 251 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])) else (if i.val < 254 then (if i.val < 253 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 255 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 259 then (if i.val < 257 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)] else (if i.val < 258 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)])) else (if i.val < 261 then (if i.val < 260 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]) else (if i.val < 262 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 270 then (if i.val < 266 then (if i.val < 264 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else (if i.val < 265 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)])) else (if i.val < 268 then (if i.val < 267 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false)]) else (if i.val < 269 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 273 then (if i.val < 271 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, true)] else (if i.val < 272 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])) else (if i.val < 275 then (if i.val < 274 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)]) else (if i.val < 276 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 305 then (if i.val < 291 then (if i.val < 284 then (if i.val < 280 then (if i.val < 278 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 279 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])) else (if i.val < 282 then (if i.val < 281 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)]) else (if i.val < 283 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 287 then (if i.val < 285 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else (if i.val < 286 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else [(⟨54, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)])) else (if i.val < 289 then (if i.val < 288 then [(⟨54, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 290 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 298 then (if i.val < 294 then (if i.val < 292 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 293 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)])) else (if i.val < 296 then (if i.val < 295 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨61, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false)]) else (if i.val < 297 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 301 then (if i.val < 299 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 300 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨63, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 303 then (if i.val < 302 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨63, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)]) else (if i.val < 304 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 319 then (if i.val < 312 then (if i.val < 308 then (if i.val < 306 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else (if i.val < 307 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)])) else (if i.val < 310 then (if i.val < 309 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]) else (if i.val < 311 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨66, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 315 then (if i.val < 313 then [(⟨66, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else (if i.val < 314 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨68, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)])) else (if i.val < 317 then (if i.val < 316 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨68, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]) else (if i.val < 318 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨68, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 326 then (if i.val < 322 then (if i.val < 320 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else (if i.val < 321 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨68, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])) else (if i.val < 324 then (if i.val < 323 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨68, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true), (⟨84, of_decide_eq_true rfl⟩, true)]) else (if i.val < 325 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 329 then (if i.val < 327 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 328 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)])) else (if i.val < 331 then (if i.val < 330 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]) else (if i.val < 332 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 389 then (if i.val < 361 then (if i.val < 347 then (if i.val < 340 then (if i.val < 336 then (if i.val < 334 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 335 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)])) else (if i.val < 338 then (if i.val < 337 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)]) else (if i.val < 339 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 343 then (if i.val < 341 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else (if i.val < 342 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 345 then (if i.val < 344 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]) else (if i.val < 346 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 354 then (if i.val < 350 then (if i.val < 348 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 349 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false)])) else (if i.val < 352 then (if i.val < 351 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]) else (if i.val < 353 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 357 then (if i.val < 355 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else (if i.val < 356 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨132, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨132, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨1, of_decide_eq_true rfl⟩, true)])) else (if i.val < 359 then (if i.val < 358 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨132, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨97, of_decide_eq_true rfl⟩, false)] else [(⟨72, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)]) else (if i.val < 360 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨73, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 375 then (if i.val < 368 then (if i.val < 364 then (if i.val < 362 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else (if i.val < 363 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)])) else (if i.val < 366 then (if i.val < 365 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨73, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)]) else (if i.val < 367 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 371 then (if i.val < 369 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else (if i.val < 370 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)])) else (if i.val < 373 then (if i.val < 372 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 374 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 382 then (if i.val < 378 then (if i.val < 376 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else (if i.val < 377 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨75, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)])) else (if i.val < 380 then (if i.val < 379 then [(⟨75, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨75, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]) else (if i.val < 381 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 385 then (if i.val < 383 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, true)] else (if i.val < 384 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])) else (if i.val < 387 then (if i.val < 386 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨68, of_decide_eq_true rfl⟩, true)]) else (if i.val < 388 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 417 then (if i.val < 403 then (if i.val < 396 then (if i.val < 392 then (if i.val < 390 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else (if i.val < 391 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)])) else (if i.val < 394 then (if i.val < 393 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)]) else (if i.val < 395 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 399 then (if i.val < 397 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else (if i.val < 398 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)])) else (if i.val < 401 then (if i.val < 400 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]) else (if i.val < 402 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 410 then (if i.val < 406 then (if i.val < 404 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else (if i.val < 405 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)])) else (if i.val < 408 then (if i.val < 407 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 409 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 413 then (if i.val < 411 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 412 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)])) else (if i.val < 415 then (if i.val < 414 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)]) else (if i.val < 416 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 431 then (if i.val < 424 then (if i.val < 420 then (if i.val < 418 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else (if i.val < 419 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])) else (if i.val < 422 then (if i.val < 421 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)]) else (if i.val < 423 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 427 then (if i.val < 425 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)] else (if i.val < 426 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)])) else (if i.val < 429 then (if i.val < 428 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 430 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 438 then (if i.val < 434 then (if i.val < 432 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else (if i.val < 433 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)])) else (if i.val < 436 then (if i.val < 435 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 437 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true), (⟨22, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 441 then (if i.val < 439 then [(⟨118, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 440 then [(⟨118, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true), (⟨77, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true), (⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])) else (if i.val < 443 then (if i.val < 442 then [(⟨118, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true), (⟨89, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true), (⟨89, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]) else (if i.val < 444 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 668 then (if i.val < 556 then (if i.val < 500 then (if i.val < 472 then (if i.val < 458 then (if i.val < 451 then (if i.val < 448 then (if i.val < 446 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else (if i.val < 447 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)])) else (if i.val < 449 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 450 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 454 then (if i.val < 452 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 453 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 456 then (if i.val < 455 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]) else (if i.val < 457 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 465 then (if i.val < 461 then (if i.val < 459 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 460 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)])) else (if i.val < 463 then (if i.val < 462 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)]) else (if i.val < 464 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 468 then (if i.val < 466 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 467 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)])) else (if i.val < 470 then (if i.val < 469 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨124, of_decide_eq_true rfl⟩, true)]) else (if i.val < 471 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 486 then (if i.val < 479 then (if i.val < 475 then (if i.val < 473 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 474 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])) else (if i.val < 477 then (if i.val < 476 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, false)] else [(⟨23, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)]) else (if i.val < 478 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else [(⟨93, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 482 then (if i.val < 480 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 481 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)])) else (if i.val < 484 then (if i.val < 483 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)]) else (if i.val < 485 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 493 then (if i.val < 489 then (if i.val < 487 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else (if i.val < 488 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)])) else (if i.val < 491 then (if i.val < 490 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]) else (if i.val < 492 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 496 then (if i.val < 494 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 495 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)])) else (if i.val < 498 then (if i.val < 497 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)]) else (if i.val < 499 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 528 then (if i.val < 514 then (if i.val < 507 then (if i.val < 503 then (if i.val < 501 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else (if i.val < 502 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)])) else (if i.val < 505 then (if i.val < 504 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true), (⟨1, of_decide_eq_true rfl⟩, false)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true), (⟨115, of_decide_eq_true rfl⟩, true)]) else (if i.val < 506 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 510 then (if i.val < 508 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else (if i.val < 509 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])) else (if i.val < 512 then (if i.val < 511 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨26, of_decide_eq_true rfl⟩, false)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨60, of_decide_eq_true rfl⟩, false)]) else (if i.val < 513 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, false)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨1, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 521 then (if i.val < 517 then (if i.val < 515 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨84, of_decide_eq_true rfl⟩, true)] else (if i.val < 516 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])) else (if i.val < 519 then (if i.val < 518 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)]) else (if i.val < 520 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 524 then (if i.val < 522 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 523 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)])) else (if i.val < 526 then (if i.val < 525 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)]) else (if i.val < 527 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 542 then (if i.val < 535 then (if i.val < 531 then (if i.val < 529 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else (if i.val < 530 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)])) else (if i.val < 533 then (if i.val < 532 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)]) else (if i.val < 534 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 538 then (if i.val < 536 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 537 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 540 then (if i.val < 539 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]) else (if i.val < 541 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 549 then (if i.val < 545 then (if i.val < 543 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 544 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])) else (if i.val < 547 then (if i.val < 546 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨62, of_decide_eq_true rfl⟩, true)]) else (if i.val < 548 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 552 then (if i.val < 550 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else (if i.val < 551 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)])) else (if i.val < 554 then (if i.val < 553 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]) else (if i.val < 555 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false)]))))))) else (if i.val < 612 then (if i.val < 584 then (if i.val < 570 then (if i.val < 563 then (if i.val < 559 then (if i.val < 557 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false)] else (if i.val < 558 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false)])) else (if i.val < 561 then (if i.val < 560 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)]) else (if i.val < 562 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 566 then (if i.val < 564 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else (if i.val < 565 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)])) else (if i.val < 568 then (if i.val < 567 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)]) else (if i.val < 569 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 577 then (if i.val < 573 then (if i.val < 571 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 572 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])) else (if i.val < 575 then (if i.val < 574 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)]) else (if i.val < 576 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true), (⟨122, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 580 then (if i.val < 578 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 579 then [(⟨112, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨112, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 582 then (if i.val < 581 then [(⟨112, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨112, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)]) else (if i.val < 583 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 598 then (if i.val < 591 then (if i.val < 587 then (if i.val < 585 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 586 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])) else (if i.val < 589 then (if i.val < 588 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)]) else (if i.val < 590 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 594 then (if i.val < 592 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else (if i.val < 593 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)])) else (if i.val < 596 then (if i.val < 595 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)]) else (if i.val < 597 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 605 then (if i.val < 601 then (if i.val < 599 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 600 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)])) else (if i.val < 603 then (if i.val < 602 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)]) else (if i.val < 604 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 608 then (if i.val < 606 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else (if i.val < 607 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 610 then (if i.val < 609 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)]) else (if i.val < 611 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 640 then (if i.val < 626 then (if i.val < 619 then (if i.val < 615 then (if i.val < 613 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else (if i.val < 614 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 617 then (if i.val < 616 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)]) else (if i.val < 618 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 622 then (if i.val < 620 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else (if i.val < 621 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, false)])) else (if i.val < 624 then (if i.val < 623 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)]) else (if i.val < 625 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 633 then (if i.val < 629 then (if i.val < 627 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else (if i.val < 628 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])) else (if i.val < 631 then (if i.val < 630 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)]) else (if i.val < 632 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 636 then (if i.val < 634 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else (if i.val < 635 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)])) else (if i.val < 638 then (if i.val < 637 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]) else (if i.val < 639 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 654 then (if i.val < 647 then (if i.val < 643 then (if i.val < 641 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else (if i.val < 642 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 645 then (if i.val < 644 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)]) else (if i.val < 646 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 650 then (if i.val < 648 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)] else (if i.val < 649 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)])) else (if i.val < 652 then (if i.val < 651 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)]) else (if i.val < 653 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 661 then (if i.val < 657 then (if i.val < 655 then [(⟨125, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else (if i.val < 656 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)])) else (if i.val < 659 then (if i.val < 658 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)]) else (if i.val < 660 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 664 then (if i.val < 662 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 663 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)])) else (if i.val < 666 then (if i.val < 665 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]) else (if i.val < 667 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 779 then (if i.val < 723 then (if i.val < 695 then (if i.val < 681 then (if i.val < 674 then (if i.val < 671 then (if i.val < 669 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 670 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)])) else (if i.val < 672 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 673 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 677 then (if i.val < 675 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else (if i.val < 676 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)])) else (if i.val < 679 then (if i.val < 678 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)]) else (if i.val < 680 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 688 then (if i.val < 684 then (if i.val < 682 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else (if i.val < 683 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)])) else (if i.val < 686 then (if i.val < 685 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false)]) else (if i.val < 687 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 691 then (if i.val < 689 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else (if i.val < 690 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, true)])) else (if i.val < 693 then (if i.val < 692 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 694 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 709 then (if i.val < 702 then (if i.val < 698 then (if i.val < 696 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else (if i.val < 697 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)])) else (if i.val < 700 then (if i.val < 699 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]) else (if i.val < 701 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 705 then (if i.val < 703 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else (if i.val < 704 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)])) else (if i.val < 707 then (if i.val < 706 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)]) else (if i.val < 708 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 716 then (if i.val < 712 then (if i.val < 710 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else (if i.val < 711 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])) else (if i.val < 714 then (if i.val < 713 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 715 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 719 then (if i.val < 717 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else (if i.val < 718 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])) else (if i.val < 721 then (if i.val < 720 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]) else (if i.val < 722 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 751 then (if i.val < 737 then (if i.val < 730 then (if i.val < 726 then (if i.val < 724 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else (if i.val < 725 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])) else (if i.val < 728 then (if i.val < 727 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)]) else (if i.val < 729 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 733 then (if i.val < 731 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 732 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)])) else (if i.val < 735 then (if i.val < 734 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)]) else (if i.val < 736 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 744 then (if i.val < 740 then (if i.val < 738 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)] else (if i.val < 739 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)])) else (if i.val < 742 then (if i.val < 741 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]) else (if i.val < 743 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 747 then (if i.val < 745 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else (if i.val < 746 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)])) else (if i.val < 749 then (if i.val < 748 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 750 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 765 then (if i.val < 758 then (if i.val < 754 then (if i.val < 752 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else (if i.val < 753 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])) else (if i.val < 756 then (if i.val < 755 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]) else (if i.val < 757 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 761 then (if i.val < 759 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else (if i.val < 760 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)])) else (if i.val < 763 then (if i.val < 762 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]) else (if i.val < 764 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 772 then (if i.val < 768 then (if i.val < 766 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else (if i.val < 767 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 770 then (if i.val < 769 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)]) else (if i.val < 771 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 775 then (if i.val < 773 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else (if i.val < 774 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)])) else (if i.val < 777 then (if i.val < 776 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)]) else (if i.val < 778 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 835 then (if i.val < 807 then (if i.val < 793 then (if i.val < 786 then (if i.val < 782 then (if i.val < 780 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else (if i.val < 781 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)])) else (if i.val < 784 then (if i.val < 783 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)]) else (if i.val < 785 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 789 then (if i.val < 787 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else (if i.val < 788 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)])) else (if i.val < 791 then (if i.val < 790 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 792 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 800 then (if i.val < 796 then (if i.val < 794 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else (if i.val < 795 then [(⟨52, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 798 then (if i.val < 797 then [(⟨103, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨73, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 799 then [(⟨81, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 803 then (if i.val < 801 then [(⟨19, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 802 then [(⟨107, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 805 then (if i.val < 804 then [(⟨105, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 806 then [(⟨117, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 821 then (if i.val < 814 then (if i.val < 810 then (if i.val < 808 then [(⟨127, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 809 then [(⟨96, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨23, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 812 then (if i.val < 811 then [(⟨83, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 813 then [(⟨90, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 817 then (if i.val < 815 then [(⟨89, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 816 then [(⟨77, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 819 then (if i.val < 818 then [(⟨121, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 820 then [(⟨132, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 828 then (if i.val < 824 then (if i.val < 822 then [(⟨29, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 823 then [(⟨41, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 826 then (if i.val < 825 then [(⟨102, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 827 then [(⟨79, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 831 then (if i.val < 829 then [(⟨88, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 830 then [(⟨38, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 833 then (if i.val < 832 then [(⟨124, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨112, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 834 then [(⟨122, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 863 then (if i.val < 849 then (if i.val < 842 then (if i.val < 838 then (if i.val < 836 then [(⟨98, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 837 then [(⟨21, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 840 then (if i.val < 839 then [(⟨2, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨63, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 841 then [(⟨4, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 845 then (if i.val < 843 then [(⟨52, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 844 then [(⟨101, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 847 then (if i.val < 846 then [(⟨73, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 848 then [(⟨119, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 856 then (if i.val < 852 then (if i.val < 850 then [(⟨107, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 851 then [(⟨36, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 854 then (if i.val < 853 then [(⟨129, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 855 then [(⟨118, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 859 then (if i.val < 857 then [(⟨96, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 858 then [(⟨23, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 861 then (if i.val < 860 then [(⟨22, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 862 then [(⟨24, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 877 then (if i.val < 870 then (if i.val < 866 then (if i.val < 864 then [(⟨77, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 865 then [(⟨78, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 868 then (if i.val < 867 then [(⟨123, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 869 then [(⟨72, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨29, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 873 then (if i.val < 871 then [(⟨41, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 872 then [(⟨57, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨102, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 875 then (if i.val < 874 then [(⟨91, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 876 then [(⟨108, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 884 then (if i.val < 880 then (if i.val < 878 then [(⟨38, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 879 then [(⟨69, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 882 then (if i.val < 881 then [(⟨112, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 883 then [(⟨45, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 887 then (if i.val < 885 then [(⟨21, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 886 then [(⟨2, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨63, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 889 then (if i.val < 888 then [(⟨4, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 890 then [(⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, true)]))))))))))
/-- The coverage subtree at node 2; `checked2` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert2 : Certificate 135 598 891 := (.reject ⟨889, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked2 : Certificate.checkMask projection candidates clauses 0 524288 cert2 = true := by
  decide +kernel
/-- The coverage subtree at node 4; `checked4` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert4 : Certificate 135 598 891 := (.reject ⟨62, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked4 : Certificate.checkMask projection candidates clauses 524288 68719476736 cert4 = true := by
  decide +kernel
/-- The coverage subtree at node 6; `checked6` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert6 : Certificate 135 598 891 := (.reject ⟨63, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked6 : Certificate.checkMask projection candidates clauses 68720001024 604462909807314587353088 cert6 = true := by
  decide +kernel
/-- The coverage subtree at node 8; `checked8` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert8 : Certificate 135 598 891 := (.reject ⟨64, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked8 : Certificate.checkMask projection candidates clauses 604462909807383307354112 309485009821345068724781056 cert8 = true := by
  decide +kernel
/-- The coverage subtree at node 10; `checked10` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert10 : Certificate 135 598 891 := (.reject ⟨65, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked10 : Certificate.checkMask projection candidates clauses 310089472731152452032135168 162259276829213363391578010288128 cert10 = true := by
  decide +kernel
/-- The coverage subtree at node 12; `checked12` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert12 : Certificate 135 598 891 := (.reject ⟨66, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked12 : Certificate.checkMask projection candidates clauses 162259586918686094544030042423296 680564733841876926926749214863536422912 cert12 = true := by
  decide +kernel
/-- The coverage subtree at node 14; `checked14` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert14 : Certificate 135 598 891 := (.reject ⟨176, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked14 : Certificate.checkMask projection candidates clauses 680564896101463845612843758893578846208 274877906944 cert14 = true := by
  decide +kernel
/-- The coverage subtree at node 16; `checked16` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert16 : Certificate 135 598 891 := (.reject ⟨177, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked16 : Certificate.checkMask projection candidates clauses 680564896101463845612843759168456753152 4722366482869645213696 cert16 = true := by
  decide +kernel
/-- The coverage subtree at node 18; `checked18` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert18 : Certificate 135 598 891 := (.reject ⟨178, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked18 : Certificate.checkMask projection candidates clauses 680564896101463850335210242038101966848 2475880078570760549798248448 cert18 = true := by
  decide +kernel
/-- The coverage subtree at node 20; `checked20` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert20 : Certificate 135 598 891 := (.reject ⟨183, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked20 : Certificate.checkMask projection candidates clauses 680564896103939730413781002587900215296 137438953472 cert20 = true := by
  decide +kernel
/-- The coverage subtree at node 22; `checked22` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert22 : Certificate 135 598 891 := (.reject ⟨358, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked22 : Certificate.checkMask projection candidates clauses 680564896103939730413781002725339168768 4294967296 cert22 = true := by
  decide +kernel
/-- The coverage subtree at node 25; `checked25` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert25 : Certificate 135 598 891 := (.reject ⟨462, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked25 : Certificate.checkMask projection candidates clauses 680564896103939730413781002729634136064 1208925819614629174738944 cert25 = true := by
  decide +kernel
/-- The coverage subtree at node 27; `checked27` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert27 : Certificate 135 598 891 := (.reject ⟨551, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked27 : Certificate.checkMask projection candidates clauses 680564896103940939339600617358808842240 9444732965739290460160 cert27 = true := by
  decide +kernel
/-- The coverage subtree at node 29; `checked29` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert29 : Certificate 135 598 891 := (.reject ⟨562, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked29 : Certificate.checkMask projection candidates clauses 680564896103940948784333583098099269632 324518553658426726783156020609024 cert29 = true := by
  decide +kernel
/-- The coverage subtree at node 31; `checked31` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert31 : Certificate 135 598 891 := (.reject ⟨890, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked31 : Certificate.checkMask projection candidates clauses 680565220622494607211060366254119845888 664613997892457936451903530140205056 cert31 = true := by
  decide +kernel
/-- The coverage subtree at node 33; `checked33` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert33 : Certificate 135 598 891 := (.reject ⟨61, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked33 : Certificate.checkMask projection candidates clauses 681229834620387065147512269784260018176 39614081257132168796772007936 cert33 = true := by
  decide +kernel
/-- The coverage subtree at node 35; `checked35` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert35 : Certificate 135 598 891 := (.reject ⟨85, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked35 : Certificate.checkMask projection candidates clauses 681229834660001146404644438581031993344 294912 cert35 = true := by
  decide +kernel
/-- The coverage subtree at node 37; `checked37` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert37 : Certificate 135 598 891 := (.reject ⟨86, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked37 : Certificate.checkMask projection candidates clauses 681229834660001146404644438581032255488 9671406556917033397682176 cert37 = true := by
  decide +kernel
/-- The coverage subtree at node 39; `checked39` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert39 : Certificate 135 598 891 := (.reject ⟨431, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked39 : Certificate.checkMask projection candidates clauses 681229834660010817811201355614429904896 72057594037960704 cert39 = true := by
  decide +kernel
/-- The coverage subtree at node 41; `checked41` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert41 : Certificate 135 598 891 := (.reject ⟨481, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked41 : Certificate.checkMask projection candidates clauses 681229834660010817811273413208467832832 8421376 cert41 = true := by
  decide +kernel
/-- The coverage subtree at node 43; `checked43` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert43 : Certificate 135 598 891 := (.reject ⟨107, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked43 : Certificate.checkMask projection candidates clauses 681229834660010817811273413208476221440 79228162514264337593543983104 cert43 = true := by
  decide +kernel
/-- The coverage subtree at node 45; `checked45` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert45 : Certificate 135 598 891 := (.reject ⟨180, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked45 : Certificate.checkMask projection candidates clauses 681229834739238980325537750802020171776 32896 cert45 = true := by
  decide +kernel
/-- The coverage subtree at node 47; `checked47` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert47 : Certificate 135 598 891 := (.reject ⟨485, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked47 : Certificate.checkMask projection candidates clauses 681229834739238980325537750802020171904 9903520314283042199193026560 cert47 = true := by
  decide +kernel
/-- The coverage subtree at node 49; `checked49` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert49 : Certificate 135 598 891 := (.reject ⟨486, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked49 : Certificate.checkMask projection candidates clauses 681229834749142500639820793001213165696 5070602400912917605986812854272 cert49 = true := by
  decide +kernel
/-- The coverage subtree at node 51; `checked51` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert51 : Certificate 135 598 891 := (.reject ⟨498, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked51 : Certificate.checkMask projection candidates clauses 681229839819744901552738398988025987200 75557863725914323451904 cert51 = true := by
  decide +kernel
/-- The coverage subtree at node 53; `checked53` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert53 : Certificate 135 598 891 := (.reject ⟨380, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked53 : Certificate.checkMask projection candidates clauses 681229839819744977110602124902349406336 134250496 cert53 = true := by
  decide +kernel
/-- The coverage subtree at node 55; `checked55` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert55 : Certificate 135 598 891 := (.reject ⟨623, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked55 : Certificate.checkMask projection candidates clauses 681229839819744977110602124902483624064 2361183241434822639616 cert55 = true := by
  decide +kernel
/-- The coverage subtree at node 57; `checked57` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert57 : Certificate 135 598 891 := (.reject ⟨352, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked57 : Certificate.checkMask projection candidates clauses 681229839819744979471785366337306230912 98304 cert57 = true := by
  decide +kernel
/-- The coverage subtree at node 59; `checked59` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert59 : Certificate 135 598 891 := (.reject ⟨353, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked59 : Certificate.checkMask projection candidates clauses 681229839819744979471785366337306296448 42535295865117307932921825928971059200 cert59 = true := by
  decide +kernel
/-- The coverage subtree at node 61; `checked61` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert61 : Certificate 135 598 891 := (.reject ⟨354, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked61 : Certificate.checkMask projection candidates clauses 723765135684862287404707192266277322880 2722258935367507707706996859454145724416 cert61 = true := by
  decide +kernel
/-- The coverage subtree at node 63; `checked63` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert63 : Certificate 135 598 891 := (.reject ⟨624, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked63 : Certificate.checkMask projection candidates clauses 3446024071052369995111704051720423014528 1298074214633706907132624082337792 cert63 = true := by
  decide +kernel
/-- The coverage subtree at node 65; `checked65` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert65 : Certificate 135 598 891 := (.reject ⟨571, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked65 : Certificate.checkMask projection candidates clauses 3446025369126584628818611184344505319552 166153499473114484112975882535075840 cert65 = true := by
  decide +kernel
/-- The coverage subtree at node 67; `checked67` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert67 : Certificate 135 598 891 := (.reject ⟨108, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked67 : Certificate.checkMask projection candidates clauses 3446191522626057743302724160227040362624 144115188075888640 cert67 = true := by
  decide +kernel
/-- The coverage subtree at node 69; `checked69` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert69 : Certificate 135 598 891 := (.reject ⟨293, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked69 : Certificate.checkMask projection candidates clauses 3446191522626057743302868275415116218496 170141183460469231731687303715884138496 cert69 = true := by
  decide +kernel
/-- The coverage subtree at node 71; `checked71` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert71 : Certificate 135 598 891 := (.reject ⟨478, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked71 : Certificate.checkMask projection candidates clauses 3616332706086526975034555579131000324224 332306998946228968225951765070118912 cert71 = true := by
  decide +kernel
/-- The coverage subtree at node 73; `checked73` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert73 : Certificate 135 598 891 := (.reject ⟨292, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked73 : Certificate.checkMask projection candidates clauses 3616665013085473204002781530896070410368 36028797018996736 cert73 = true := by
  decide +kernel
/-- The coverage subtree at node 75; `checked75` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert75 : Certificate 135 598 891 := (.reject ⟨615, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked75 : Certificate.checkMask projection candidates clauses 3616665013085473204002817559693089374336 549755846656 cert75 = true := by
  decide +kernel
/-- The coverage subtree at node 77; `checked77` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert77 : Certificate 135 598 891 := (.reject ⟨617, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked77 : Certificate.checkMask projection candidates clauses 3616665013085473204002817560242845188224 83076749736557242056487941267554304 cert77 = true := by
  decide +kernel
/-- The coverage subtree at node 91; `checked91` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert91 : Certificate 135 598 891 := (.reject ⟨26, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked91 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184112709760 46731939996385477801597918032986400 cert91 = true := by
  decide +kernel
/-- The coverage subtree at node 95; `checked95` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert95 : Certificate 135 598 891 := (.reject ⟨813, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked95 : Certificate.checkMask projection candidates clauses 3616748091102860361473103449680815915136 10910350120074954612857134381269193359648 cert95 = true := by
  decide +kernel
/-- The coverage subtree at node 97; `checked97` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert97 : Certificate 135 598 891 := (.reject ⟨74, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked97 : Certificate.checkMask projection candidates clauses 14505783832572891192301090887497398681728 21314378604923782029435173828762304800 cert97 = true := by
  decide +kernel
/-- The coverage subtree at node 99; `checked99` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert99 : Certificate 135 598 891 := (.reject ⟨861, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked99 : Certificate.checkMask projection candidates clauses 14505783832572891192301379117873550393472 21799385861544985443685121819085776126240 cert99 = true := by
  decide +kernel
/-- The coverage subtree at node 111; `checked111` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert111 : Certificate 135 598 891 := (.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨21, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨0, of_decide_eq_true rfl⟩)
(.accept ⟨3, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨42, of_decide_eq_true rfl⟩)
(.accept ⟨45, of_decide_eq_true rfl⟩)))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨660, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨108, of_decide_eq_true rfl⟩)
(.accept ⟨111, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨145, of_decide_eq_true rfl⟩)
(.accept ⟨148, of_decide_eq_true rfl⟩)))))
(.reject ⟨253, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨6, of_decide_eq_true rfl⟩)
(.accept ⟨8, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨660, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨114, of_decide_eq_true rfl⟩)
(.accept ⟨116, of_decide_eq_true rfl⟩))))
(.reject ⟨137, of_decide_eq_true rfl⟩))
(.reject ⟨136, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨636, of_decide_eq_true rfl⟩))))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨13, of_decide_eq_true rfl⟩)
(.accept ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨48, of_decide_eq_true rfl⟩)
(.accept ⟨51, of_decide_eq_true rfl⟩)))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨660, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨121, of_decide_eq_true rfl⟩)
(.accept ⟨124, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨151, of_decide_eq_true rfl⟩)
(.accept ⟨154, of_decide_eq_true rfl⟩)))))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.accept ⟨19, of_decide_eq_true rfl⟩)
(.accept ⟨127, of_decide_eq_true rfl⟩))
(.reject ⟨137, of_decide_eq_true rfl⟩))
(.reject ⟨136, of_decide_eq_true rfl⟩)))
(.reject ⟨548, of_decide_eq_true rfl⟩))
(.reject ⟨254, of_decide_eq_true rfl⟩)))
(.reject ⟨479, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨546, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨22, of_decide_eq_true rfl⟩)
(.accept ⟨26, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨30, of_decide_eq_true rfl⟩)
(.accept ⟨34, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨54, of_decide_eq_true rfl⟩)
(.accept ⟨58, of_decide_eq_true rfl⟩))
(.reject ⟨480, of_decide_eq_true rfl⟩)))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨660, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨130, of_decide_eq_true rfl⟩)
(.accept ⟨133, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨136, of_decide_eq_true rfl⟩)
(.accept ⟨139, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨157, of_decide_eq_true rfl⟩)
(.accept ⟨160, of_decide_eq_true rfl⟩))
(.reject ⟨480, of_decide_eq_true rfl⟩)))))
(.reject ⟨548, of_decide_eq_true rfl⟩)))
(.reject ⟨253, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨542, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.accept ⟨62, of_decide_eq_true rfl⟩)
(.reject ⟨627, of_decide_eq_true rfl⟩)))
(.reject ⟨544, of_decide_eq_true rfl⟩))
(.reject ⟨480, of_decide_eq_true rfl⟩)))
(.reject ⟨253, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩)))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))
(.reject ⟨82, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨287, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨479, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨66, of_decide_eq_true rfl⟩)
(.accept ⟨68, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨77, of_decide_eq_true rfl⟩)
(.accept ⟨79, of_decide_eq_true rfl⟩)))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨70, of_decide_eq_true rfl⟩)
(.accept ⟨81, of_decide_eq_true rfl⟩))))
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨310, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨88, of_decide_eq_true rfl⟩)
(.accept ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.accept ⟨92, of_decide_eq_true rfl⟩)))))
(.reject ⟨627, of_decide_eq_true rfl⟩)))
(.reject ⟨544, of_decide_eq_true rfl⟩)))
(.reject ⟨253, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩))))))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨535, of_decide_eq_true rfl⟩))
(.reject ⟨224, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨77, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.accept ⟨98, of_decide_eq_true rfl⟩)
(.reject ⟨227, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.accept ⟨102, of_decide_eq_true rfl⟩)
(.accept ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨548, of_decide_eq_true rfl⟩)))
(.reject ⟨542, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩))
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.reject ⟨136, of_decide_eq_true rfl⟩))
(.reject ⟨92, of_decide_eq_true rfl⟩))
(.reject ⟨80, of_decide_eq_true rfl⟩)))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨660, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨163, of_decide_eq_true rfl⟩)
(.accept ⟨166, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨188, of_decide_eq_true rfl⟩)
(.accept ⟨191, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.accept ⟨169, of_decide_eq_true rfl⟩)
(.reject ⟨137, of_decide_eq_true rfl⟩))
(.reject ⟨136, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨636, of_decide_eq_true rfl⟩))))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨173, of_decide_eq_true rfl⟩)
(.accept ⟨176, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨194, of_decide_eq_true rfl⟩)
(.accept ⟨197, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.accept ⟨179, of_decide_eq_true rfl⟩)
(.reject ⟨137, of_decide_eq_true rfl⟩))
(.reject ⟨136, of_decide_eq_true rfl⟩)))
(.reject ⟨548, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨546, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨182, of_decide_eq_true rfl⟩)
(.accept ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨200, of_decide_eq_true rfl⟩)
(.accept ⟨203, of_decide_eq_true rfl⟩)))
(.reject ⟨548, of_decide_eq_true rfl⟩)))
(.reject ⟨138, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨231, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨206, of_decide_eq_true rfl⟩)
(.accept ⟨209, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨212, of_decide_eq_true rfl⟩)
(.reject ⟨136, of_decide_eq_true rfl⟩)))
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨240, of_decide_eq_true rfl⟩)
(.accept ⟨243, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨246, of_decide_eq_true rfl⟩)
(.accept ⟨249, of_decide_eq_true rfl⟩)))
(.reject ⟨137, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨636, of_decide_eq_true rfl⟩)))
(.reject ⟨546, of_decide_eq_true rfl⟩)))
(.reject ⟨227, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.accept ⟨216, of_decide_eq_true rfl⟩)
(.accept ⟨218, of_decide_eq_true rfl⟩))
(.split ⟨42, of_decide_eq_true rfl⟩
(.accept ⟨231, of_decide_eq_true rfl⟩)
(.accept ⟨233, of_decide_eq_true rfl⟩)))
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.accept ⟨222, of_decide_eq_true rfl⟩)
(.accept ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨221, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.accept ⟨225, of_decide_eq_true rfl⟩)
(.accept ⟨227, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨136, of_decide_eq_true rfl⟩)))
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨252, of_decide_eq_true rfl⟩)
(.accept ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨258, of_decide_eq_true rfl⟩)
(.accept ⟨261, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨264, of_decide_eq_true rfl⟩)
(.accept ⟨267, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨270, of_decide_eq_true rfl⟩)
(.accept ⟨273, of_decide_eq_true rfl⟩))))
(.reject ⟨222, of_decide_eq_true rfl⟩))
(.reject ⟨137, of_decide_eq_true rfl⟩)))
(.reject ⟨548, of_decide_eq_true rfl⟩)))))
(.reject ⟨627, of_decide_eq_true rfl⟩)))
(.reject ⟨232, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨89, of_decide_eq_true rfl⟩))
(.reject ⟨82, of_decide_eq_true rfl⟩))
(.reject ⟨81, of_decide_eq_true rfl⟩)))
(.reject ⟨484, of_decide_eq_true rfl⟩))
(.reject ⟨179, of_decide_eq_true rfl⟩))
(.reject ⟨54, of_decide_eq_true rfl⟩))
(.reject ⟨51, of_decide_eq_true rfl⟩))
(.reject ⟨22, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨76, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨276, of_decide_eq_true rfl⟩)
(.accept ⟨279, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨308, of_decide_eq_true rfl⟩)
(.accept ⟨311, of_decide_eq_true rfl⟩)))
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨394, of_decide_eq_true rfl⟩)
(.accept ⟨397, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨418, of_decide_eq_true rfl⟩)
(.accept ⟨421, of_decide_eq_true rfl⟩))))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨636, of_decide_eq_true rfl⟩))))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨282, of_decide_eq_true rfl⟩)
(.accept ⟨285, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨314, of_decide_eq_true rfl⟩)
(.accept ⟨317, of_decide_eq_true rfl⟩)))
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨400, of_decide_eq_true rfl⟩)
(.accept ⟨403, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨424, of_decide_eq_true rfl⟩)
(.accept ⟨427, of_decide_eq_true rfl⟩))))
(.reject ⟨548, of_decide_eq_true rfl⟩)))
(.reject ⟨479, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨546, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨288, of_decide_eq_true rfl⟩)
(.accept ⟨292, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨296, of_decide_eq_true rfl⟩)
(.accept ⟨300, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨406, of_decide_eq_true rfl⟩)
(.accept ⟨409, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨412, of_decide_eq_true rfl⟩)
(.accept ⟨415, of_decide_eq_true rfl⟩))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨320, of_decide_eq_true rfl⟩)
(.accept ⟨324, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨430, of_decide_eq_true rfl⟩)
(.accept ⟨433, of_decide_eq_true rfl⟩)))
(.reject ⟨480, of_decide_eq_true rfl⟩)))
(.reject ⟨548, of_decide_eq_true rfl⟩))))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨542, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨328, of_decide_eq_true rfl⟩)
(.accept ⟨436, of_decide_eq_true rfl⟩)))
(.reject ⟨544, of_decide_eq_true rfl⟩))
(.reject ⟨480, of_decide_eq_true rfl⟩))))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨472, of_decide_eq_true rfl⟩)
(.accept ⟨475, of_decide_eq_true rfl⟩))
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨506, of_decide_eq_true rfl⟩)
(.accept ⟨509, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨512, of_decide_eq_true rfl⟩)
(.accept ⟨515, of_decide_eq_true rfl⟩))))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨636, of_decide_eq_true rfl⟩))))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨478, of_decide_eq_true rfl⟩)
(.accept ⟨484, of_decide_eq_true rfl⟩))
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨518, of_decide_eq_true rfl⟩)
(.accept ⟨521, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨524, of_decide_eq_true rfl⟩)
(.accept ⟨527, of_decide_eq_true rfl⟩))))
(.reject ⟨548, of_decide_eq_true rfl⟩)))
(.reject ⟨479, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨546, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨487, of_decide_eq_true rfl⟩)
(.accept ⟨494, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨498, of_decide_eq_true rfl⟩)
(.accept ⟨502, of_decide_eq_true rfl⟩)))
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨530, of_decide_eq_true rfl⟩)
(.accept ⟨534, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨538, of_decide_eq_true rfl⟩)
(.accept ⟨542, of_decide_eq_true rfl⟩)))
(.reject ⟨480, of_decide_eq_true rfl⟩)))
(.reject ⟨548, of_decide_eq_true rfl⟩))))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨542, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨546, of_decide_eq_true rfl⟩)
(.accept ⟨550, of_decide_eq_true rfl⟩)))
(.reject ⟨544, of_decide_eq_true rfl⟩))
(.reject ⟨480, of_decide_eq_true rfl⟩))))
(.reject ⟨78, of_decide_eq_true rfl⟩)))))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨227, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨231, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.accept ⟨480, of_decide_eq_true rfl⟩)
(.accept ⟨489, of_decide_eq_true rfl⟩))
(.reject ⟨548, of_decide_eq_true rfl⟩))
(.reject ⟨543, of_decide_eq_true rfl⟩))
(.reject ⟨311, of_decide_eq_true rfl⟩)))
(.reject ⟨229, of_decide_eq_true rfl⟩))))
(.reject ⟨222, of_decide_eq_true rfl⟩))
(.reject ⟨221, of_decide_eq_true rfl⟩)))
(.reject ⟨306, of_decide_eq_true rfl⟩))
(.reject ⟨179, of_decide_eq_true rfl⟩))
(.reject ⟨280, of_decide_eq_true rfl⟩))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))
(.reject ⟨82, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨287, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨479, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨332, of_decide_eq_true rfl⟩)
(.accept ⟨334, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨343, of_decide_eq_true rfl⟩)
(.accept ⟨345, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨364, of_decide_eq_true rfl⟩)
(.accept ⟨366, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨373, of_decide_eq_true rfl⟩)
(.accept ⟨375, of_decide_eq_true rfl⟩))))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨336, of_decide_eq_true rfl⟩)
(.accept ⟨347, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨368, of_decide_eq_true rfl⟩)
(.accept ⟨377, of_decide_eq_true rfl⟩)))))
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨310, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨354, of_decide_eq_true rfl⟩)
(.accept ⟨356, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨382, of_decide_eq_true rfl⟩)
(.accept ⟨384, of_decide_eq_true rfl⟩)))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.accept ⟨358, of_decide_eq_true rfl⟩)
(.accept ⟨386, of_decide_eq_true rfl⟩))))))
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨439, of_decide_eq_true rfl⟩)
(.accept ⟨441, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨445, of_decide_eq_true rfl⟩)
(.accept ⟨447, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨451, of_decide_eq_true rfl⟩)
(.accept ⟨453, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨457, of_decide_eq_true rfl⟩)
(.accept ⟨459, of_decide_eq_true rfl⟩))))
(.reject ⟨308, of_decide_eq_true rfl⟩))
(.reject ⟨232, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨554, of_decide_eq_true rfl⟩)
(.accept ⟨558, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨562, of_decide_eq_true rfl⟩)
(.accept ⟨566, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨570, of_decide_eq_true rfl⟩)
(.accept ⟨573, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨576, of_decide_eq_true rfl⟩)
(.accept ⟨579, of_decide_eq_true rfl⟩))))
(.reject ⟨308, of_decide_eq_true rfl⟩)))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨146, of_decide_eq_true rfl⟩)))
(.reject ⟨484, of_decide_eq_true rfl⟩))
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨304, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨306, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨310, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨463, of_decide_eq_true rfl⟩)
(.accept ⟨465, of_decide_eq_true rfl⟩))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨582, of_decide_eq_true rfl⟩)
(.accept ⟨585, of_decide_eq_true rfl⟩))
(.reject ⟨146, of_decide_eq_true rfl⟩)))))
(.reject ⟨232, of_decide_eq_true rfl⟩)))))))
(.reject ⟨544, of_decide_eq_true rfl⟩)))))
(.reject ⟨229, of_decide_eq_true rfl⟩))))
(.reject ⟨253, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.reject ⟨60, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨69, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨371, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨372, of_decide_eq_true rfl⟩)
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨546, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.accept ⟨36, of_decide_eq_true rfl⟩)
(.accept ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨287, of_decide_eq_true rfl⟩))
(.reject ⟨543, of_decide_eq_true rfl⟩))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.reject ⟨370, of_decide_eq_true rfl⟩))
(.reject ⟨304, of_decide_eq_true rfl⟩))
(.reject ⟨179, of_decide_eq_true rfl⟩))
(.reject ⟨89, of_decide_eq_true rfl⟩))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨54, of_decide_eq_true rfl⟩))
(.reject ⟨51, of_decide_eq_true rfl⟩))
(.reject ⟨22, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨76, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.accept ⟨302, of_decide_eq_true rfl⟩)
(.reject ⟨287, of_decide_eq_true rfl⟩))
(.reject ⟨543, of_decide_eq_true rfl⟩))
(.reject ⟨376, of_decide_eq_true rfl⟩))
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.reject ⟨370, of_decide_eq_true rfl⟩))
(.reject ⟨366, of_decide_eq_true rfl⟩))
(.reject ⟨306, of_decide_eq_true rfl⟩))
(.reject ⟨179, of_decide_eq_true rfl⟩))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨82, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨287, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.accept ⟨388, of_decide_eq_true rfl⟩)
(.reject ⟨364, of_decide_eq_true rfl⟩))
(.reject ⟨304, of_decide_eq_true rfl⟩))
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨308, of_decide_eq_true rfl⟩)
(.accept ⟨467, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨376, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨308, of_decide_eq_true rfl⟩)
(.accept ⟨587, of_decide_eq_true rfl⟩)))))))))))))
(.reject ⟨548, of_decide_eq_true rfl⟩))))
(.reject ⟨221, of_decide_eq_true rfl⟩)))
(.reject ⟨253, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩)))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨144, of_decide_eq_true rfl⟩))))
(.reject ⟨583, of_decide_eq_true rfl⟩))
(.reject ⟨495, of_decide_eq_true rfl⟩))
(.reject ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨101, of_decide_eq_true rfl⟩))
(.split ⟨42, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨227, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨142, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨81, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨76, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨231, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨287, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨398, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨399, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨308, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨310, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨152, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨407, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨479, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨525, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨311, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.accept ⟨590, of_decide_eq_true rfl⟩)
(.accept ⟨592, of_decide_eq_true rfl⟩))
(.reject ⟨544, of_decide_eq_true rfl⟩)))))))))))))))))
(.reject ⟨135, of_decide_eq_true rfl⟩))))))))
(.reject ⟨106, of_decide_eq_true rfl⟩))))))
(.reject ⟨575, of_decide_eq_true rfl⟩))
(.reject ⟨640, of_decide_eq_true rfl⟩))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.reject ⟨12, of_decide_eq_true rfl⟩))
(.reject ⟨466, of_decide_eq_true rfl⟩))
(.reject ⟨88, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨351, of_decide_eq_true rfl⟩))
(.reject ⟨250, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked111 : Certificate.checkMask projection candidates clauses 36283855315512952853957353993506715926656 5465832249973924075765445622293604631924 cert111 = true := by
  decide +kernel
/-- The coverage subtree at node 116; `checked116` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert116 : Certificate 135 598 891 := (.reject ⟨667, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked116 : Certificate.checkMask projection candidates clauses 41728373186247968269371347712415007309952 21314379238909151477566121830562956660 cert116 = true := by
  decide +kernel
/-- The coverage subtree at node 118; `checked118` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert118 : Certificate 135 598 891 := (.reject ⟨668, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked118 : Certificate.checkMask projection candidates clauses 41728373186247968269371347712417154793600 21314379238909151477566122927927100788 cert118 = true := by
  decide +kernel
/-- The coverage subtree at node 120; `checked120` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert120 : Certificate 135 598 891 := (.reject ⟨185, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked120 : Certificate.checkMask projection candidates clauses 41728373186247968269371347713516666421376 21314379238909151477566403303392183668 cert120 = true := by
  decide +kernel
/-- The coverage subtree at node 122; `checked122` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert122 : Certificate 135 598 891 := (.reject ⟨669, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked122 : Certificate.checkMask projection candidates clauses 41728373186247968269371347994991643132032 21314379238909151477566121828415604084 cert122 = true := by
  decide +kernel
/-- The coverage subtree at node 124; `checked124` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert124 : Certificate 135 598 891 := (.reject ⟨672, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked124 : Certificate.checkMask projection candidates clauses 41728373186247968269371347994991643263104 31948203205188478460796578310658229620 cert124 = true := by
  decide +kernel
/-- The coverage subtree at node 126; `checked126` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert126 : Certificate 135 598 891 := (.reject ⟨640, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked126 : Certificate.checkMask projection candidates clauses 41739007010214247596354578451473886019712 23972835230478983223373735948976162164 cert126 = true := by
  decide +kernel
/-- The coverage subtree at node 128; `checked128` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert128 : Certificate 135 598 891 := (.reject ⟨630, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked128 : Certificate.checkMask projection candidates clauses 41741665466205817428100386065594446708864 21314379238909151478142582580718896500 cert128 = true := by
  decide +kernel
/-- The coverage subtree at node 130; `checked130` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert130 : Certificate 135 598 891 := (.reject ⟨632, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked130 : Certificate.checkMask projection candidates clauses 41741665466205817428100962526346750132352 21314379243860911634707642928011969908 cert130 = true := by
  decide +kernel
/-- The coverage subtree at node 132; `checked132` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert132 : Certificate 135 598 891 := (.reject ⟨477, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked132 : Certificate.checkMask projection candidates clauses 41741665466210769188258104047446346629248 26631291222048814969181350069536851316 cert132 = true := by
  decide +kernel
/-- The coverage subtree at node 139; `checked139` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert139 : Certificate 135 598 891 := (.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨2, of_decide_eq_true rfl⟩)
(.accept ⟨5, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨44, of_decide_eq_true rfl⟩)
(.accept ⟨47, of_decide_eq_true rfl⟩)))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨660, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨110, of_decide_eq_true rfl⟩)
(.accept ⟨113, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨147, of_decide_eq_true rfl⟩)
(.accept ⟨150, of_decide_eq_true rfl⟩)))))
(.reject ⟨249, of_decide_eq_true rfl⟩))
(.reject ⟨253, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨10, of_decide_eq_true rfl⟩)
(.accept ⟨11, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨249, of_decide_eq_true rfl⟩)
(.accept ⟨12, of_decide_eq_true rfl⟩)))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨660, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨118, of_decide_eq_true rfl⟩)
(.accept ⟨119, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨249, of_decide_eq_true rfl⟩)
(.accept ⟨120, of_decide_eq_true rfl⟩)))))
(.reject ⟨137, of_decide_eq_true rfl⟩))
(.reject ⟨136, of_decide_eq_true rfl⟩))))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨15, of_decide_eq_true rfl⟩)
(.accept ⟨18, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨50, of_decide_eq_true rfl⟩)
(.accept ⟨53, of_decide_eq_true rfl⟩)))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨660, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨123, of_decide_eq_true rfl⟩)
(.accept ⟨126, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨153, of_decide_eq_true rfl⟩)
(.accept ⟨156, of_decide_eq_true rfl⟩)))))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.accept ⟨21, of_decide_eq_true rfl⟩)
(.accept ⟨129, of_decide_eq_true rfl⟩))
(.reject ⟨137, of_decide_eq_true rfl⟩))
(.reject ⟨136, of_decide_eq_true rfl⟩)))
(.reject ⟨548, of_decide_eq_true rfl⟩))
(.reject ⟨249, of_decide_eq_true rfl⟩))
(.reject ⟨254, of_decide_eq_true rfl⟩)))
(.reject ⟨479, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨546, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨24, of_decide_eq_true rfl⟩)
(.accept ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨32, of_decide_eq_true rfl⟩)
(.accept ⟨38, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨56, of_decide_eq_true rfl⟩)
(.accept ⟨60, of_decide_eq_true rfl⟩))
(.reject ⟨480, of_decide_eq_true rfl⟩)))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨660, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨132, of_decide_eq_true rfl⟩)
(.accept ⟨135, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨138, of_decide_eq_true rfl⟩)
(.accept ⟨143, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨159, of_decide_eq_true rfl⟩)
(.accept ⟨162, of_decide_eq_true rfl⟩))
(.reject ⟨480, of_decide_eq_true rfl⟩)))))
(.reject ⟨548, of_decide_eq_true rfl⟩)))
(.reject ⟨249, of_decide_eq_true rfl⟩))
(.reject ⟨253, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨542, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.accept ⟨64, of_decide_eq_true rfl⟩)
(.reject ⟨627, of_decide_eq_true rfl⟩)))
(.reject ⟨544, of_decide_eq_true rfl⟩))
(.reject ⟨480, of_decide_eq_true rfl⟩)))
(.reject ⟨249, of_decide_eq_true rfl⟩))
(.reject ⟨253, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩)))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))
(.reject ⟨82, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨287, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨479, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨72, of_decide_eq_true rfl⟩)
(.accept ⟨73, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨83, of_decide_eq_true rfl⟩)
(.accept ⟨84, of_decide_eq_true rfl⟩)))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨74, of_decide_eq_true rfl⟩)
(.accept ⟨85, of_decide_eq_true rfl⟩))))
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨310, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨94, of_decide_eq_true rfl⟩)
(.accept ⟨95, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.accept ⟨96, of_decide_eq_true rfl⟩)))))
(.reject ⟨627, of_decide_eq_true rfl⟩)))
(.reject ⟨544, of_decide_eq_true rfl⟩)))
(.reject ⟨249, of_decide_eq_true rfl⟩))
(.reject ⟨253, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩))))))
(.reject ⟨54, of_decide_eq_true rfl⟩))
(.reject ⟨51, of_decide_eq_true rfl⟩))
(.reject ⟨22, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨76, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨278, of_decide_eq_true rfl⟩)
(.accept ⟨281, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨310, of_decide_eq_true rfl⟩)
(.accept ⟨313, of_decide_eq_true rfl⟩))))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨284, of_decide_eq_true rfl⟩)
(.accept ⟨287, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨316, of_decide_eq_true rfl⟩)
(.accept ⟨319, of_decide_eq_true rfl⟩)))
(.reject ⟨548, of_decide_eq_true rfl⟩)))
(.reject ⟨479, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨546, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨290, of_decide_eq_true rfl⟩)
(.accept ⟨294, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨298, of_decide_eq_true rfl⟩)
(.accept ⟨304, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨322, of_decide_eq_true rfl⟩)
(.accept ⟨326, of_decide_eq_true rfl⟩))
(.reject ⟨480, of_decide_eq_true rfl⟩)))
(.reject ⟨548, of_decide_eq_true rfl⟩))))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨542, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.accept ⟨330, of_decide_eq_true rfl⟩))
(.reject ⟨544, of_decide_eq_true rfl⟩))
(.reject ⟨480, of_decide_eq_true rfl⟩))))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.reject ⟨280, of_decide_eq_true rfl⟩))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))
(.reject ⟨82, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨287, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨479, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨338, of_decide_eq_true rfl⟩)
(.accept ⟨339, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨349, of_decide_eq_true rfl⟩)
(.accept ⟨350, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨370, of_decide_eq_true rfl⟩)
(.accept ⟨371, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨379, of_decide_eq_true rfl⟩)
(.accept ⟨380, of_decide_eq_true rfl⟩))))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨340, of_decide_eq_true rfl⟩)
(.accept ⟨351, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨372, of_decide_eq_true rfl⟩)
(.accept ⟨381, of_decide_eq_true rfl⟩)))))
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨310, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨360, of_decide_eq_true rfl⟩)
(.accept ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨390, of_decide_eq_true rfl⟩)
(.accept ⟨391, of_decide_eq_true rfl⟩)))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.accept ⟨362, of_decide_eq_true rfl⟩)
(.accept ⟨392, of_decide_eq_true rfl⟩)))))))
(.reject ⟨544, of_decide_eq_true rfl⟩)))))))
(.reject ⟨249, of_decide_eq_true rfl⟩))
(.reject ⟨253, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.reject ⟨60, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨69, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨371, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨372, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨546, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.accept ⟨39, of_decide_eq_true rfl⟩)
(.accept ⟨144, of_decide_eq_true rfl⟩))
(.reject ⟨287, of_decide_eq_true rfl⟩))
(.reject ⟨543, of_decide_eq_true rfl⟩))
(.reject ⟨370, of_decide_eq_true rfl⟩))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨54, of_decide_eq_true rfl⟩))
(.reject ⟨51, of_decide_eq_true rfl⟩))
(.reject ⟨22, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨76, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.accept ⟨305, of_decide_eq_true rfl⟩)
(.reject ⟨370, of_decide_eq_true rfl⟩))
(.reject ⟨67, of_decide_eq_true rfl⟩))
(.reject ⟨82, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨287, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨370, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.accept ⟨393, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨548, of_decide_eq_true rfl⟩)))))
(.reject ⟨249, of_decide_eq_true rfl⟩))
(.reject ⟨253, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩)))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨144, of_decide_eq_true rfl⟩))))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨535, of_decide_eq_true rfl⟩))
(.reject ⟨364, of_decide_eq_true rfl⟩))
(.reject ⟨304, of_decide_eq_true rfl⟩))
(.reject ⟨224, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨77, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨100, of_decide_eq_true rfl⟩)
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨249, of_decide_eq_true rfl⟩)
(.accept ⟨101, of_decide_eq_true rfl⟩))))
(.reject ⟨227, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.accept ⟨106, of_decide_eq_true rfl⟩)
(.accept ⟨107, of_decide_eq_true rfl⟩))
(.reject ⟨548, of_decide_eq_true rfl⟩))
(.reject ⟨249, of_decide_eq_true rfl⟩))
(.reject ⟨254, of_decide_eq_true rfl⟩)))
(.reject ⟨542, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩))
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.reject ⟨136, of_decide_eq_true rfl⟩))
(.reject ⟨92, of_decide_eq_true rfl⟩))
(.reject ⟨80, of_decide_eq_true rfl⟩)))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨660, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨165, of_decide_eq_true rfl⟩)
(.accept ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨190, of_decide_eq_true rfl⟩)
(.accept ⟨193, of_decide_eq_true rfl⟩)))
(.reject ⟨249, of_decide_eq_true rfl⟩))
(.reject ⟨253, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨171, of_decide_eq_true rfl⟩)
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨249, of_decide_eq_true rfl⟩)
(.accept ⟨172, of_decide_eq_true rfl⟩)))
(.reject ⟨137, of_decide_eq_true rfl⟩))
(.reject ⟨136, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨208, of_decide_eq_true rfl⟩)
(.accept ⟨211, of_decide_eq_true rfl⟩))
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨242, of_decide_eq_true rfl⟩)
(.accept ⟨245, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨248, of_decide_eq_true rfl⟩)
(.accept ⟨251, of_decide_eq_true rfl⟩))))
(.reject ⟨249, of_decide_eq_true rfl⟩))
(.reject ⟨253, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨214, of_decide_eq_true rfl⟩)
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨249, of_decide_eq_true rfl⟩)
(.accept ⟨215, of_decide_eq_true rfl⟩)))
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.reject ⟨137, of_decide_eq_true rfl⟩))
(.reject ⟨136, of_decide_eq_true rfl⟩))))
(.reject ⟨546, of_decide_eq_true rfl⟩)))
(.reject ⟨227, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨175, of_decide_eq_true rfl⟩)
(.accept ⟨178, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨184, of_decide_eq_true rfl⟩)
(.accept ⟨187, of_decide_eq_true rfl⟩)))
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨196, of_decide_eq_true rfl⟩)
(.accept ⟨199, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨202, of_decide_eq_true rfl⟩)
(.accept ⟨205, of_decide_eq_true rfl⟩))))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.accept ⟨181, of_decide_eq_true rfl⟩)
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨137, of_decide_eq_true rfl⟩))
(.reject ⟨136, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨231, of_decide_eq_true rfl⟩))
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.accept ⟨220, of_decide_eq_true rfl⟩)
(.accept ⟨221, of_decide_eq_true rfl⟩))
(.split ⟨42, of_decide_eq_true rfl⟩
(.accept ⟨235, of_decide_eq_true rfl⟩)
(.accept ⟨236, of_decide_eq_true rfl⟩)))
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.accept ⟨224, of_decide_eq_true rfl⟩)
(.accept ⟨239, of_decide_eq_true rfl⟩))
(.reject ⟨221, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.accept ⟨229, of_decide_eq_true rfl⟩)
(.accept ⟨230, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨136, of_decide_eq_true rfl⟩)))
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨254, of_decide_eq_true rfl⟩)
(.accept ⟨257, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨260, of_decide_eq_true rfl⟩)
(.accept ⟨263, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨266, of_decide_eq_true rfl⟩)
(.accept ⟨269, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨272, of_decide_eq_true rfl⟩)
(.accept ⟨275, of_decide_eq_true rfl⟩))))
(.reject ⟨222, of_decide_eq_true rfl⟩))
(.reject ⟨137, of_decide_eq_true rfl⟩))))
(.reject ⟨548, of_decide_eq_true rfl⟩))
(.reject ⟨249, of_decide_eq_true rfl⟩))
(.reject ⟨254, of_decide_eq_true rfl⟩))))
(.reject ⟨627, of_decide_eq_true rfl⟩)))
(.reject ⟨306, of_decide_eq_true rfl⟩))
(.reject ⟨179, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))
(.reject ⟨89, of_decide_eq_true rfl⟩))
(.reject ⟨82, of_decide_eq_true rfl⟩))
(.reject ⟨81, of_decide_eq_true rfl⟩))
(.reject ⟨54, of_decide_eq_true rfl⟩))
(.reject ⟨51, of_decide_eq_true rfl⟩))
(.reject ⟨22, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨76, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨396, of_decide_eq_true rfl⟩)
(.accept ⟨399, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨420, of_decide_eq_true rfl⟩)
(.accept ⟨423, of_decide_eq_true rfl⟩))))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨402, of_decide_eq_true rfl⟩)
(.accept ⟨405, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨426, of_decide_eq_true rfl⟩)
(.accept ⟨429, of_decide_eq_true rfl⟩)))
(.reject ⟨548, of_decide_eq_true rfl⟩)))
(.reject ⟨479, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨546, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨408, of_decide_eq_true rfl⟩)
(.accept ⟨411, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨414, of_decide_eq_true rfl⟩)
(.accept ⟨417, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨432, of_decide_eq_true rfl⟩)
(.accept ⟨435, of_decide_eq_true rfl⟩))
(.reject ⟨480, of_decide_eq_true rfl⟩)))
(.reject ⟨548, of_decide_eq_true rfl⟩))))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨474, of_decide_eq_true rfl⟩)
(.accept ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨508, of_decide_eq_true rfl⟩)
(.accept ⟨511, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨514, of_decide_eq_true rfl⟩)
(.accept ⟨517, of_decide_eq_true rfl⟩)))))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨482, of_decide_eq_true rfl⟩)
(.accept ⟨486, of_decide_eq_true rfl⟩))
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨520, of_decide_eq_true rfl⟩)
(.accept ⟨523, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨526, of_decide_eq_true rfl⟩)
(.accept ⟨529, of_decide_eq_true rfl⟩))))
(.reject ⟨548, of_decide_eq_true rfl⟩)))
(.reject ⟨479, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨546, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨491, of_decide_eq_true rfl⟩)
(.accept ⟨496, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨500, of_decide_eq_true rfl⟩)
(.accept ⟨504, of_decide_eq_true rfl⟩)))
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨532, of_decide_eq_true rfl⟩)
(.accept ⟨536, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨540, of_decide_eq_true rfl⟩)
(.accept ⟨544, of_decide_eq_true rfl⟩)))
(.reject ⟨480, of_decide_eq_true rfl⟩)))
(.reject ⟨548, of_decide_eq_true rfl⟩)))))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨542, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨438, of_decide_eq_true rfl⟩)
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨548, of_decide_eq_true rfl⟩)
(.accept ⟨552, of_decide_eq_true rfl⟩))))
(.reject ⟨544, of_decide_eq_true rfl⟩))
(.reject ⟨480, of_decide_eq_true rfl⟩))))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨227, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨231, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.accept ⟨483, of_decide_eq_true rfl⟩)
(.accept ⟨492, of_decide_eq_true rfl⟩))
(.reject ⟨548, of_decide_eq_true rfl⟩))
(.reject ⟨543, of_decide_eq_true rfl⟩))
(.reject ⟨311, of_decide_eq_true rfl⟩)))
(.reject ⟨229, of_decide_eq_true rfl⟩)))
(.reject ⟨222, of_decide_eq_true rfl⟩))
(.reject ⟨221, of_decide_eq_true rfl⟩)))
(.reject ⟨306, of_decide_eq_true rfl⟩))
(.reject ⟨179, of_decide_eq_true rfl⟩))
(.reject ⟨280, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))
(.reject ⟨82, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨287, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨479, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨443, of_decide_eq_true rfl⟩)
(.accept ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨449, of_decide_eq_true rfl⟩)
(.accept ⟨450, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨455, of_decide_eq_true rfl⟩)
(.accept ⟨456, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨461, of_decide_eq_true rfl⟩)
(.accept ⟨462, of_decide_eq_true rfl⟩))))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨556, of_decide_eq_true rfl⟩)
(.accept ⟨560, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨564, of_decide_eq_true rfl⟩)
(.accept ⟨568, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨572, of_decide_eq_true rfl⟩)
(.accept ⟨575, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨578, of_decide_eq_true rfl⟩)
(.accept ⟨581, of_decide_eq_true rfl⟩))))
(.reject ⟨146, of_decide_eq_true rfl⟩)))
(.reject ⟨306, of_decide_eq_true rfl⟩))
(.reject ⟨308, of_decide_eq_true rfl⟩))
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨306, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨310, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨469, of_decide_eq_true rfl⟩)
(.accept ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨584, of_decide_eq_true rfl⟩)
(.accept ⟨588, of_decide_eq_true rfl⟩))
(.reject ⟨146, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨544, of_decide_eq_true rfl⟩)))))
(.reject ⟨229, of_decide_eq_true rfl⟩))))
(.reject ⟨249, of_decide_eq_true rfl⟩))
(.reject ⟨253, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.reject ⟨60, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨69, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨366, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨22, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨76, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨82, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨287, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨308, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨310, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨371, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨471, of_decide_eq_true rfl⟩)
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨376, of_decide_eq_true rfl⟩)
(.accept ⟨589, of_decide_eq_true rfl⟩))))
(.reject ⟨544, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨249, of_decide_eq_true rfl⟩))
(.reject ⟨253, of_decide_eq_true rfl⟩))
(.reject ⟨223, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩))))))))
(.reject ⟨144, of_decide_eq_true rfl⟩))))
(.reject ⟨232, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.reject ⟨12, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked139 : Certificate.checkMask projection candidates clauses 41746982378193908851749719275687468007552 21335800315666876006689192751707227508 cert139 = true := by
  decide +kernel
/-- The coverage subtree at node 140; `checked140` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert140 : Certificate 135 598 891 := (.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨91, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨514, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨546, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨25, of_decide_eq_true rfl⟩)
(.accept ⟨33, of_decide_eq_true rfl⟩))
(.reject ⟨10, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨29, of_decide_eq_true rfl⟩)
(.accept ⟨40, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨57, of_decide_eq_true rfl⟩)
(.accept ⟨61, of_decide_eq_true rfl⟩))
(.reject ⟨480, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨65, of_decide_eq_true rfl⟩)
(.reject ⟨480, of_decide_eq_true rfl⟩)))
(.reject ⟨10, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))
(.reject ⟨82, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨287, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨75, of_decide_eq_true rfl⟩)
(.accept ⟨86, of_decide_eq_true rfl⟩))
(.reject ⟨145, of_decide_eq_true rfl⟩))
(.reject ⟨83, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨76, of_decide_eq_true rfl⟩)
(.reject ⟨310, of_decide_eq_true rfl⟩))
(.reject ⟨10, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨87, of_decide_eq_true rfl⟩)
(.accept ⟨97, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.reject ⟨60, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨69, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨372, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.accept ⟨41, of_decide_eq_true rfl⟩)
(.reject ⟨287, of_decide_eq_true rfl⟩))
(.reject ⟨543, of_decide_eq_true rfl⟩))))
(.reject ⟨370, of_decide_eq_true rfl⟩))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨144, of_decide_eq_true rfl⟩)))
(.reject ⟨68, of_decide_eq_true rfl⟩)))
(.reject ⟨522, of_decide_eq_true rfl⟩))
(.reject ⟨54, of_decide_eq_true rfl⟩))
(.reject ⟨51, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨76, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨291, of_decide_eq_true rfl⟩)
(.accept ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨10, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨295, of_decide_eq_true rfl⟩)
(.accept ⟨306, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨323, of_decide_eq_true rfl⟩)
(.accept ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨480, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨331, of_decide_eq_true rfl⟩)
(.reject ⟨480, of_decide_eq_true rfl⟩)))
(.reject ⟨10, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))
(.reject ⟨82, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨287, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨341, of_decide_eq_true rfl⟩)
(.accept ⟨352, of_decide_eq_true rfl⟩))
(.reject ⟨145, of_decide_eq_true rfl⟩))
(.reject ⟨83, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨342, of_decide_eq_true rfl⟩)
(.reject ⟨310, of_decide_eq_true rfl⟩))
(.reject ⟨10, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨353, of_decide_eq_true rfl⟩)
(.accept ⟨363, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.reject ⟨60, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨69, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨372, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.accept ⟨307, of_decide_eq_true rfl⟩)
(.reject ⟨287, of_decide_eq_true rfl⟩))
(.reject ⟨543, of_decide_eq_true rfl⟩))))
(.reject ⟨370, of_decide_eq_true rfl⟩))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨144, of_decide_eq_true rfl⟩)))
(.reject ⟨68, of_decide_eq_true rfl⟩))))))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨535, of_decide_eq_true rfl⟩))
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨77, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨505, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨522, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨493, of_decide_eq_true rfl⟩)
(.accept ⟨497, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨501, of_decide_eq_true rfl⟩)
(.accept ⟨505, of_decide_eq_true rfl⟩)))
(.reject ⟨543, of_decide_eq_true rfl⟩))
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨533, of_decide_eq_true rfl⟩)
(.accept ⟨537, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨541, of_decide_eq_true rfl⟩)
(.accept ⟨545, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨549, of_decide_eq_true rfl⟩)
(.accept ⟨553, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.reject ⟨480, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨287, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨557, of_decide_eq_true rfl⟩)
(.accept ⟨561, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨565, of_decide_eq_true rfl⟩)
(.accept ⟨569, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.reject ⟨60, of_decide_eq_true rfl⟩))
(.reject ⟨366, of_decide_eq_true rfl⟩))
(.reject ⟨145, of_decide_eq_true rfl⟩))
(.reject ⟨83, of_decide_eq_true rfl⟩))
(.reject ⟨232, of_decide_eq_true rfl⟩)))
(.reject ⟨9, of_decide_eq_true rfl⟩)))
(.reject ⟨656, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨548, of_decide_eq_true rfl⟩)))
(.reject ⟨520, of_decide_eq_true rfl⟩)))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.reject ⟨42, of_decide_eq_true rfl⟩))
(.reject ⟨321, of_decide_eq_true rfl⟩))
(.reject ⟨307, of_decide_eq_true rfl⟩))
(.reject ⟨249, of_decide_eq_true rfl⟩))
(.reject ⟨253, of_decide_eq_true rfl⟩))
(.reject ⟨230, of_decide_eq_true rfl⟩))
(.reject ⟨179, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩)))
(.reject ⟨90, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked140 : Certificate.checkMask projection candidates clauses 41746982378510821501806776626061643808896 21335799998754225949631842377531426164 cert140 = true := by
  decide +kernel
/-- The coverage subtree at node 138; `checked138` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert138 : Certificate 135 598 891 := .split ⟨98, of_decide_eq_true rfl⟩ cert139 cert140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked138 : Certificate.checkMask projection candidates clauses 41746982378193908851749719275687468007552 21335799998754225949631842377531426164 cert138 = true := by
  exact Certificate.checkMask_split projection candidates clauses 41746982378193908851749719275687468007552 21335799998754225949631842377531426164 41746982378510821501806776626061643808896 21335800315666876006689192751707227508 ⟨98, of_decide_eq_true rfl⟩ cert139 cert140 (by decide +kernel) checked139 checked140
/-- The coverage subtree at node 141; `checked141` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert141 : Certificate 135 598 891 := (.reject ⟨583, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked141 : Certificate.checkMask projection candidates clauses 41747003147381342991060233397672784887936 21315030811320086639117720392214545780 cert141 = true := by
  decide +kernel
/-- The coverage subtree at node 137; `checked137` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert137 : Certificate 135 598 891 := .split ⟨114, of_decide_eq_true rfl⟩ cert138 cert141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked137 : Certificate.checkMask projection candidates clauses 41746982378193908851749719275687468007552 21315030811320086639117720392214545780 cert137 = true := by
  exact Certificate.checkMask_split projection candidates clauses 41746982378193908851749719275687468007552 21315030811320086639117720392214545780 41747003147381342991060233397672784887936 21335799998754225949631842377531426164 ⟨114, of_decide_eq_true rfl⟩ cert138 cert141 (by decide +kernel) checked138 checked141
/-- The coverage subtree at node 142; `checked142` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert142 : Certificate 135 598 891 := (.reject ⟨495, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked142 : Certificate.checkMask projection candidates clauses 41746982380729210052206178078680874418304 21315028276018886182658917398808135028 cert142 = true := by
  decide +kernel
/-- The coverage subtree at node 136; `checked136` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert136 : Certificate 135 598 891 := .split ⟨101, of_decide_eq_true rfl⟩ cert137 cert142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked136 : Certificate.checkMask projection candidates clauses 41746982378193908851749719275687468007552 21315028276018886182658917398808135028 cert136 = true := by
  exact Certificate.checkMask_split projection candidates clauses 41746982378193908851749719275687468007552 21315028276018886182658917398808135028 41746982380729210052206178078680874418304 21315030811320086639117720392214545780 ⟨101, of_decide_eq_true rfl⟩ cert137 cert142 (by decide +kernel) checked137 checked142
/-- The coverage subtree at node 143; `checked143` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert143 : Certificate 135 598 891 := (.reject ⟨494, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked143 : Certificate.checkMask projection candidates clauses 41746983027231016168603172841999509160064 21314379238911569329205351086766982516 cert143 = true := by
  decide +kernel
/-- The coverage subtree at node 135; `checked135` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert135 : Certificate 135 598 891 := .split ⟨109, of_decide_eq_true rfl⟩ cert136 cert143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked135 : Certificate.checkMask projection candidates clauses 41746982378193908851749719275687468007552 21314379238911569329205351086766982516 cert135 = true := by
  exact Certificate.checkMask_split projection candidates clauses 41746982378193908851749719275687468007552 21314379238911569329205351086766982516 41746983027231016168603172841999509160064 21315028276018886182658917398808135028 ⟨109, of_decide_eq_true rfl⟩ cert136 cert143 (by decide +kernel) checked136 checked143
/-- The coverage subtree at node 144; `checked144` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert144 : Certificate 135 598 891 := (.reject ⟨101, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked144 : Certificate.checkMask projection candidates clauses 41746982378193908851749719275687470104704 21314379238911569329205351086764885364 cert144 = true := by
  decide +kernel
/-- The coverage subtree at node 134; `checked134` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert134 : Certificate 135 598 891 := .split ⟨21, of_decide_eq_true rfl⟩ cert135 cert144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked134 : Certificate.checkMask projection candidates clauses 41746982378193908851749719275687468007552 21314379238911569329205351086764885364 cert134 = true := by
  exact Certificate.checkMask_split projection candidates clauses 41746982378193908851749719275687468007552 21314379238911569329205351086764885364 41746982378193908851749719275687470104704 21314379238911569329205351086766982516 ⟨21, of_decide_eq_true rfl⟩ cert135 cert144 (by decide +kernel) checked135 checked144
/-- The coverage subtree at node 145; `checked145` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert145 : Certificate 135 598 891 := (.split ⟨42, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨87, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨69, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨227, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨142, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨81, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨76, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨231, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨287, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨366, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨308, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨310, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨371, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨376, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨311, of_decide_eq_true rfl⟩)
(.accept ⟨594, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.reject ⟨249, of_decide_eq_true rfl⟩))
(.reject ⟨253, of_decide_eq_true rfl⟩)))
(.reject ⟨135, of_decide_eq_true rfl⟩)))))))
(.reject ⟨230, of_decide_eq_true rfl⟩)))
(.reject ⟨9, of_decide_eq_true rfl⟩)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked145 : Certificate.checkMask projection candidates clauses 41746982378193911269601358504945817419904 21314379238909151477566121828415473012 cert145 = true := by
  decide +kernel
/-- The coverage subtree at node 133; `checked133` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert133 : Certificate 135 598 891 := .split ⟨81, of_decide_eq_true rfl⟩ cert134 cert145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked133 : Certificate.checkMask projection candidates clauses 41746982378193908851749719275687468007552 21314379238909151477566121828415473012 cert133 = true := by
  exact Certificate.checkMask_split projection candidates clauses 41746982378193908851749719275687468007552 21314379238909151477566121828415473012 41746982378193911269601358504945817419904 21314379238911569329205351086764885364 ⟨81, of_decide_eq_true rfl⟩ cert134 cert145 (by decide +kernel) checked134 checked145
/-- The coverage subtree at node 131; `checked131` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert131 : Certificate 135 598 891 := .split ⟨122, of_decide_eq_true rfl⟩ cert132 cert133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked131 : Certificate.checkMask projection candidates clauses 41741665466210769188258104047446346629248 21314379238909151477566121828415473012 cert131 = true := by
  exact Certificate.checkMask_split projection candidates clauses 41741665466210769188258104047446346629248 21314379238909151477566121828415473012 41746982378193908851749719275687468007552 26631291222048814969181350069536851316 ⟨122, of_decide_eq_true rfl⟩ cert132 cert133 (by decide +kernel) checked132 checked133
/-- The coverage subtree at node 129; `checked129` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert129 : Certificate 135 598 891 := .split ⟨92, of_decide_eq_true rfl⟩ cert130 cert131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked129 : Certificate.checkMask projection candidates clauses 41741665466205817428100962526346750132352 21314379238909151477566121828415473012 cert129 = true := by
  exact Certificate.checkMask_split projection candidates clauses 41741665466205817428100962526346750132352 21314379238909151477566121828415473012 41741665466210769188258104047446346629248 21314379243860911634707642928011969908 ⟨92, of_decide_eq_true rfl⟩ cert130 cert131 (by decide +kernel) checked130 checked131
/-- The coverage subtree at node 127; `checked127` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert127 : Certificate 135 598 891 := .split ⟨59, of_decide_eq_true rfl⟩ cert128 cert129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked127 : Certificate.checkMask projection candidates clauses 41741665466205817428100386065594446708864 21314379238909151477566121828415473012 cert127 = true := by
  exact Certificate.checkMask_split projection candidates clauses 41741665466205817428100386065594446708864 21314379238909151477566121828415473012 41741665466205817428100962526346750132352 21314379238909151478142582580718896500 ⟨59, of_decide_eq_true rfl⟩ cert128 cert129 (by decide +kernel) checked128 checked129
/-- The coverage subtree at node 125; `checked125` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert125 : Certificate 135 598 891 := .split ⟨121, of_decide_eq_true rfl⟩ cert126 cert127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked125 : Certificate.checkMask projection candidates clauses 41739007010214247596354578451473886019712 21314379238909151477566121828415473012 cert125 = true := by
  exact Certificate.checkMask_split projection candidates clauses 41739007010214247596354578451473886019712 21314379238909151477566121828415473012 41741665466205817428100386065594446708864 23972835230478983223373735948976162164 ⟨121, of_decide_eq_true rfl⟩ cert126 cert127 (by decide +kernel) checked126 checked127
/-- The coverage subtree at node 123; `checked123` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert123 : Certificate 135 598 891 := .split ⟨123, of_decide_eq_true rfl⟩ cert124 cert125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked123 : Certificate.checkMask projection candidates clauses 41728373186247968269371347994991643263104 21314379238909151477566121828415473012 cert123 = true := by
  exact Certificate.checkMask_split projection candidates clauses 41728373186247968269371347994991643263104 21314379238909151477566121828415473012 41739007010214247596354578451473886019712 31948203205188478460796578310658229620 ⟨123, of_decide_eq_true rfl⟩ cert124 cert125 (by decide +kernel) checked124 checked125
/-- The coverage subtree at node 121; `checked121` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert121 : Certificate 135 598 891 := .split ⟨17, of_decide_eq_true rfl⟩ cert122 cert123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked121 : Certificate.checkMask projection candidates clauses 41728373186247968269371347994991643132032 21314379238909151477566121828415473012 cert121 = true := by
  exact Certificate.checkMask_split projection candidates clauses 41728373186247968269371347994991643132032 21314379238909151477566121828415473012 41728373186247968269371347994991643263104 21314379238909151477566121828415604084 ⟨17, of_decide_eq_true rfl⟩ cert122 cert123 (by decide +kernel) checked122 checked123
/-- The coverage subtree at node 119; `checked119` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert119 : Certificate 135 598 891 := .split ⟨48, of_decide_eq_true rfl⟩ cert120 cert121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked119 : Certificate.checkMask projection candidates clauses 41728373186247968269371347713516666421376 21314379238909151477566121828415473012 cert119 = true := by
  exact Certificate.checkMask_split projection candidates clauses 41728373186247968269371347713516666421376 21314379238909151477566121828415473012 41728373186247968269371347994991643132032 21314379238909151477566403303392183668 ⟨48, of_decide_eq_true rfl⟩ cert120 cert121 (by decide +kernel) checked120 checked121
/-- The coverage subtree at node 117; `checked117` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert117 : Certificate 135 598 891 := .split ⟨40, of_decide_eq_true rfl⟩ cert118 cert119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked117 : Certificate.checkMask projection candidates clauses 41728373186247968269371347712417154793600 21314379238909151477566121828415473012 cert117 = true := by
  exact Certificate.checkMask_split projection candidates clauses 41728373186247968269371347712417154793600 21314379238909151477566121828415473012 41728373186247968269371347713516666421376 21314379238909151477566122927927100788 ⟨40, of_decide_eq_true rfl⟩ cert118 cert119 (by decide +kernel) checked118 checked119
/-- The coverage subtree at node 115; `checked115` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert115 : Certificate 135 598 891 := .split ⟨31, of_decide_eq_true rfl⟩ cert116 cert117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked115 : Certificate.checkMask projection candidates clauses 41728373186247968269371347712415007309952 21314379238909151477566121828415473012 cert115 = true := by
  exact Certificate.checkMask_split projection candidates clauses 41728373186247968269371347712415007309952 21314379238909151477566121828415473012 41728373186247968269371347712417154793600 21314379238909151477566121830562956660 ⟨31, of_decide_eq_true rfl⟩ cert116 cert117 (by decide +kernel) checked116 checked117
/-- The coverage subtree at node 146; `checked146` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert146 : Certificate 135 598 891 := (.reject ⟨377, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked146 : Certificate.checkMask projection candidates clauses 41728373186247968307150279575372169019520 21314379238909113698634258871253763444 cert146 = true := by
  decide +kernel
/-- The coverage subtree at node 114; `checked114` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert114 : Certificate 135 598 891 := .split ⟨75, of_decide_eq_true rfl⟩ cert115 cert146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked114 : Certificate.checkMask projection candidates clauses 41728373186247968269371347712415007309952 21314379238909113698634258871253763444 cert114 = true := by
  exact Certificate.checkMask_split projection candidates clauses 41728373186247968269371347712415007309952 21314379238909113698634258871253763444 41728373186247968307150279575372169019520 21314379238909151477566121828415473012 ⟨75, of_decide_eq_true rfl⟩ cert115 cert146 (by decide +kernel) checked115 checked146
/-- The coverage subtree at node 147; `checked147` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert147 : Certificate 135 598 891 := (.reject ⟨393, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked147 : Certificate.checkMask projection candidates clauses 41728373186247968571602802616072300986496 21314379238908811467179355213960086900 cert147 = true := by
  decide +kernel
/-- The coverage subtree at node 113; `checked113` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert113 : Certificate 135 598 891 := .split ⟨78, of_decide_eq_true rfl⟩ cert114 cert147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked113 : Certificate.checkMask projection candidates clauses 41728373186247968269371347712415007309952 21314379238908811467179355213960086900 cert113 = true := by
  exact Certificate.checkMask_split projection candidates clauses 41728373186247968269371347712415007309952 21314379238908811467179355213960086900 41728373186247968571602802616072300986496 21314379238909113698634258871253763444 ⟨78, of_decide_eq_true rfl⟩ cert114 cert147 (by decide +kernel) checked114 checked147
/-- The coverage subtree at node 148; `checked148` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert148 : Certificate 135 598 891 := (.reject ⟨389, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked148 : Certificate.checkMask projection candidates clauses 41728373186247968420487075164243654148224 21314379238908660351451903385313248628 cert148 = true := by
  decide +kernel
/-- The coverage subtree at node 112; `checked112` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert112 : Certificate 135 598 891 := .split ⟨77, of_decide_eq_true rfl⟩ cert113 cert148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked112 : Certificate.checkMask projection candidates clauses 41728373186247968269371347712415007309952 21314379238908660351451903385313248628 cert112 = true := by
  exact Certificate.checkMask_split projection candidates clauses 41728373186247968269371347712415007309952 21314379238908660351451903385313248628 41728373186247968420487075164243654148224 21314379238908811467179355213960086900 ⟨77, of_decide_eq_true rfl⟩ cert113 cert148 (by decide +kernel) checked113 checked148
/-- The coverage subtree at node 110; `checked110` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert110 : Certificate 135 598 891 := .split ⟨132, of_decide_eq_true rfl⟩ cert111 cert112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked110 : Certificate.checkMask projection candidates clauses 36283855315512952853957353993506715926656 21314379238908660351451903385313248628 cert110 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36283855315512952853957353993506715926656 21314379238908660351451903385313248628 41728373186247968269371347712415007309952 5465832249973924075765445622293604631924 ⟨132, of_decide_eq_true rfl⟩ cert111 cert112 (by decide +kernel) checked111 checked112
/-- The coverage subtree at node 149; `checked149` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert149 : Certificate 135 598 891 := (.reject ⟨604, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked149 : Certificate.checkMask projection candidates clauses 36283855316146778154071468694255067529344 21314378605083360237337202636961645940 cert149 = true := by
  decide +kernel
/-- The coverage subtree at node 109; `checked109` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert109 : Certificate 135 598 891 := .split ⟨99, of_decide_eq_true rfl⟩ cert110 cert149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked109 : Certificate.checkMask projection candidates clauses 36283855315512952853957353993506715926656 21314378605083360237337202636961645940 cert109 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36283855315512952853957353993506715926656 21314378605083360237337202636961645940 36283855316146778154071468694255067529344 21314379238908660351451903385313248628 ⟨99, of_decide_eq_true rfl⟩ cert110 cert149 (by decide +kernel) checked110 checked149
/-- The coverage subtree at node 150; `checked150` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert150 : Certificate 135 598 891 := (.reject ⟨23, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked150 : Certificate.checkMask projection candidates clauses 36283855315512952853957353993506715926720 21314378605083360237337202636961645876 cert150 = true := by
  decide +kernel
/-- The coverage subtree at node 108; `checked108` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert108 : Certificate 135 598 891 := .split ⟨6, of_decide_eq_true rfl⟩ cert109 cert150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked108 : Certificate.checkMask projection candidates clauses 36283855315512952853957353993506715926656 21314378605083360237337202636961645876 cert108 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36283855315512952853957353993506715926656 21314378605083360237337202636961645876 36283855315512952853957353993506715926720 21314378605083360237337202636961645940 ⟨6, of_decide_eq_true rfl⟩ cert109 cert150 (by decide +kernel) checked109 checked150
/-- The coverage subtree at node 151; `checked151` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert151 : Certificate 135 598 891 := (.reject ⟨602, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked151 : Certificate.checkMask projection candidates clauses 36283855315512952853957353993506715927680 21314378605083360237337202636961644852 cert151 = true := by
  decide +kernel
/-- The coverage subtree at node 107; `checked107` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert107 : Certificate 135 598 891 := .split ⟨10, of_decide_eq_true rfl⟩ cert108 cert151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked107 : Certificate.checkMask projection candidates clauses 36283855315512952853957353993506715926656 21314378605083360237337202636961644852 cert107 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36283855315512952853957353993506715926656 21314378605083360237337202636961644852 36283855315512952853957353993506715927680 21314378605083360237337202636961645876 ⟨10, of_decide_eq_true rfl⟩ cert108 cert151 (by decide +kernel) checked108 checked151
/-- The coverage subtree at node 152; `checked152` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert152 : Certificate 135 598 891 := (.reject ⟨450, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked152 : Certificate.checkMask projection candidates clauses 36283855315513107596462264666041078317184 21314378604928617732426530102599254324 cert152 = true := by
  decide +kernel
/-- The coverage subtree at node 106; `checked106` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert106 : Certificate 135 598 891 := .split ⟨87, of_decide_eq_true rfl⟩ cert107 cert152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked106 : Certificate.checkMask projection candidates clauses 36283855315512952853957353993506715926656 21314378604928617732426530102599254324 cert106 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36283855315512952853957353993506715926656 21314378604928617732426530102599254324 36283855315513107596462264666041078317184 21314378605083360237337202636961644852 ⟨87, of_decide_eq_true rfl⟩ cert107 cert152 (by decide +kernel) checked107 checked152
/-- The coverage subtree at node 153; `checked153` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert153 : Certificate 135 598 891 := (.reject ⟨416, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked153 : Certificate.checkMask projection candidates clauses 36283855315512957689660632452023414751360 21314378604923782029148071585900429620 cert153 = true := by
  decide +kernel
/-- The coverage subtree at node 105; `checked105` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert105 : Certificate 135 598 891 := .split ⟨82, of_decide_eq_true rfl⟩ cert106 cert153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked105 : Certificate.checkMask projection candidates clauses 36283855315512952853957353993506715926656 21314378604923782029148071585900429620 cert105 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36283855315512952853957353993506715926656 21314378604923782029148071585900429620 36283855315512957689660632452023414751360 21314378604928617732426530102599254324 ⟨82, of_decide_eq_true rfl⟩ cert106 cert153 (by decide +kernel) checked106 checked153
/-- The coverage subtree at node 154; `checked154` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert154 : Certificate 135 598 891 := (.reject ⟨261, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked154 : Certificate.checkMask projection candidates clauses 36283855315512952853957355119406622769280 21314378604923782029146945685993586996 cert154 = true := by
  decide +kernel
/-- The coverage subtree at node 104; `checked104` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert104 : Certificate 135 598 891 := .split ⟨50, of_decide_eq_true rfl⟩ cert105 cert154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked104 : Certificate.checkMask projection candidates clauses 36283855315512952853957353993506715926656 21314378604923782029146945685993586996 cert104 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36283855315512952853957353993506715926656 21314378604923782029146945685993586996 36283855315512952853957355119406622769280 21314378604923782029148071585900429620 ⟨50, of_decide_eq_true rfl⟩ cert105 cert154 (by decide +kernel) checked105 checked154
/-- The coverage subtree at node 155; `checked155` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert155 : Certificate 135 598 891 := (.reject ⟨8, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked155 : Certificate.checkMask projection candidates clauses 36283855315512952853957353993506715926660 21314378604923782029146945685993586992 cert155 = true := by
  decide +kernel
/-- The coverage subtree at node 103; `checked103` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert103 : Certificate 135 598 891 := .split ⟨2, of_decide_eq_true rfl⟩ cert104 cert155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked103 : Certificate.checkMask projection candidates clauses 36283855315512952853957353993506715926656 21314378604923782029146945685993586992 cert103 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36283855315512952853957353993506715926656 21314378604923782029146945685993586992 36283855315512952853957353993506715926660 21314378604923782029146945685993586996 ⟨2, of_decide_eq_true rfl⟩ cert104 cert155 (by decide +kernel) checked104 checked155
/-- The coverage subtree at node 156; `checked156` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert156 : Certificate 135 598 891 := (.reject ⟨190, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked156 : Certificate.checkMask projection candidates clauses 36283855315512952853957353995705739182208 21314378604923782029146943486970331440 cert156 = true := by
  decide +kernel
/-- The coverage subtree at node 102; `checked102` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert102 : Certificate 135 598 891 := .split ⟨41, of_decide_eq_true rfl⟩ cert103 cert156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked102 : Certificate.checkMask projection candidates clauses 36283855315512952853957353993506715926656 21314378604923782029146943486970331440 cert102 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36283855315512952853957353993506715926656 21314378604923782029146943486970331440 36283855315512952853957353995705739182208 21314378604923782029146945685993586992 ⟨41, of_decide_eq_true rfl⟩ cert103 cert156 (by decide +kernel) checked103 checked156
/-- The coverage subtree at node 157; `checked157` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert157 : Certificate 135 598 891 := (.reject ⟨15, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked157 : Certificate.checkMask projection candidates clauses 36283855315512952853957353993506715926672 21314378604923782029146943486970331424 cert157 = true := by
  decide +kernel
/-- The coverage subtree at node 101; `checked101` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert101 : Certificate 135 598 891 := .split ⟨4, of_decide_eq_true rfl⟩ cert102 cert157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked101 : Certificate.checkMask projection candidates clauses 36283855315512952853957353993506715926656 21314378604923782029146943486970331424 cert101 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36283855315512952853957353993506715926656 21314378604923782029146943486970331424 36283855315512952853957353993506715926672 21314378604923782029146943486970331440 ⟨4, of_decide_eq_true rfl⟩ cert102 cert157 (by decide +kernel) checked102 checked157
/-- The coverage subtree at node 158; `checked158` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert158 : Certificate 135 598 891 := (.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨57, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨79, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨153, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨157, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨158, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨54, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨76, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨159, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨160, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨163, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨165, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨168, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨171, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨173, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨174, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨280, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨287, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨304, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨306, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨83, of_decide_eq_true rfl⟩)
(.split ⟨81, of_decide_eq_true rfl⟩
(.reject ⟨232, of_decide_eq_true rfl⟩)
(.split ⟨42, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨87, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨69, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨310, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨311, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨407, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨519, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨530, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨240, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨155, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨185, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨632, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.reject ⟨672, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨227, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.accept ⟨595, of_decide_eq_true rfl⟩)
(.reject ⟨249, of_decide_eq_true rfl⟩))
(.reject ⟨253, of_decide_eq_true rfl⟩)))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.reject ⟨8, of_decide_eq_true rfl⟩))
(.reject ⟨188, of_decide_eq_true rfl⟩))
(.reject ⟨172, of_decide_eq_true rfl⟩))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.split ⟨2, of_decide_eq_true rfl⟩
(.reject ⟨261, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨6, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨8, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨23, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨193, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨197, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨198, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨199, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨201, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨202, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨204, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨207, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨208, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨249, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.accept ⟨596, of_decide_eq_true rfl⟩)
(.reject ⟨254, of_decide_eq_true rfl⟩))))))))))))))
(.reject ⟨0, of_decide_eq_true rfl⟩)))))
(.reject ⟨11, of_decide_eq_true rfl⟩))))))))))))))
(.reject ⟨521, of_decide_eq_true rfl⟩)))))))))))))))))))))))))))))))
(.reject ⟨52, of_decide_eq_true rfl⟩)))))
(.reject ⟨138, of_decide_eq_true rfl⟩))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked158 : Certificate.checkMask projection candidates clauses 36283855315512952853957353993541075665024 21314378604923782029146943452610593056 cert158 = true := by
  decide +kernel
/-- The coverage subtree at node 100; `checked100` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert100 : Certificate 135 598 891 := .split ⟨35, of_decide_eq_true rfl⟩ cert101 cert158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked100 : Certificate.checkMask projection candidates clauses 36283855315512952853957353993506715926656 21314378604923782029146943452610593056 cert100 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36283855315512952853957353993506715926656 21314378604923782029146943452610593056 36283855315512952853957353993541075665024 21314378604923782029146943486970331424 ⟨35, of_decide_eq_true rfl⟩ cert101 cert158 (by decide +kernel) checked101 checked158
/-- The coverage subtree at node 98; `checked98` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert98 : Certificate 135 598 891 := .split ⟨134, of_decide_eq_true rfl⟩ cert99 cert100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked98 : Certificate.checkMask projection candidates clauses 14505783832572891192301379117873550393472 21314378604923782029146943452610593056 cert98 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14505783832572891192301379117873550393472 21314378604923782029146943452610593056 36283855315512952853957353993506715926656 21799385861544985443685121819085776126240 ⟨134, of_decide_eq_true rfl⟩ cert99 cert100 (by decide +kernel) checked99 checked100
/-- The coverage subtree at node 96; `checked96` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert96 : Certificate 135 598 891 := .split ⟨58, of_decide_eq_true rfl⟩ cert97 cert98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked96 : Certificate.checkMask projection candidates clauses 14505783832572891192301090887497398681728 21314378604923782029146943452610593056 cert96 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14505783832572891192301090887497398681728 21314378604923782029146943452610593056 14505783832572891192301379117873550393472 21314378604923782029435173828762304800 ⟨58, of_decide_eq_true rfl⟩ cert97 cert98 (by decide +kernel) checked97 checked98
/-- The coverage subtree at node 94; `checked94` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert94 : Certificate 135 598 891 := .split ⟨133, of_decide_eq_true rfl⟩ cert95 cert96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked94 : Certificate.checkMask projection candidates clauses 3616748091102860361473103449680815915136 21314378604923782029146943452610593056 cert94 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748091102860361473103449680815915136 21314378604923782029146943452610593056 14505783832572891192301090887497398681728 10910350120074954612857134381269193359648 ⟨133, of_decide_eq_true rfl⟩ cert95 cert96 (by decide +kernel) checked95 checked96
/-- The coverage subtree at node 159; `checked159` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert159 : Certificate 135 598 891 := (.reject ⟨649, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked159 : Certificate.checkMask projection candidates clauses 3638015739035419015439564362645301428352 46730672365128062686030488125079840 cert159 = true := by
  decide +kernel
/-- The coverage subtree at node 93; `checked93` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert93 : Certificate 135 598 891 := .split ⟨124, of_decide_eq_true rfl⟩ cert94 cert159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked93 : Certificate.checkMask projection candidates clauses 3616748091102860361473103449680815915136 46730672365128062686030488125079840 cert93 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748091102860361473103449680815915136 46730672365128062686030488125079840 3638015739035419015439564362645301428352 21314378604923782029146943452610593056 ⟨124, of_decide_eq_true rfl⟩ cert94 cert159 (by decide +kernel) checked94 checked159
/-- The coverage subtree at node 160; `checked160` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert160 : Certificate 135 598 891 := (.reject ⟨559, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked160 : Certificate.checkMask projection candidates clauses 3616748091102879704286217283747611213952 46730672345785249572196421329781024 cert160 = true := by
  decide +kernel
/-- The coverage subtree at node 92; `checked92` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert92 : Certificate 135 598 891 := .split ⟨84, of_decide_eq_true rfl⟩ cert93 cert160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked92 : Certificate.checkMask projection candidates clauses 3616748091102860361473103449680815915136 46730672345785249572196421329781024 cert92 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748091102860361473103449680815915136 46730672345785249572196421329781024 3616748091102879704286217283747611213952 46730672365128062686030488125079840 ⟨84, of_decide_eq_true rfl⟩ cert93 cert160 (by decide +kernel) checked93 checked160
/-- The coverage subtree at node 90; `checked90` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert90 : Certificate 135 598 891 := .split ⟨100, of_decide_eq_true rfl⟩ cert91 cert92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked90 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184112709760 46730672345785249572196421329781024 cert90 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184112709760 46730672345785249572196421329781024 3616748091102860361473103449680815915136 46731939996385477801597918032986400 ⟨100, of_decide_eq_true rfl⟩ cert91 cert92 (by decide +kernel) checked91 checked92
/-- The coverage subtree at node 161; `checked161` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert161 : Certificate 135 598 891 := (.reject ⟨588, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked161 : Certificate.checkMask projection candidates clauses 3616789628210078039865902292154746470528 5192297477506628543952450696020256 cert161 = true := by
  decide +kernel
/-- The coverage subtree at node 89; `checked89` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert89 : Certificate 135 598 891 := .split ⟨115, of_decide_eq_true rfl⟩ cert90 cert161
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked89 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184112709760 5192297477506628543952450696020256 cert89 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184112709760 5192297477506628543952450696020256 3616789628210078039865902292154746470528 46730672345785249572196421329781024 ⟨115, of_decide_eq_true rfl⟩ cert90 cert161 (by decide +kernel) checked90 checked161
/-- The coverage subtree at node 162; `checked162` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert162 : Certificate 135 598 891 := (.reject ⟨578, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked162 : Certificate.checkMask projection candidates clauses 3616753282132068296072502578680441929856 618971800915421954366800160 cert162 = true := by
  decide +kernel
/-- The coverage subtree at node 88; `checked88` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert88 : Certificate 135 598 891 := .split ⟨112, of_decide_eq_true rfl⟩ cert89 cert162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked88 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184112709760 618971800915421954366800160 cert88 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184112709760 618971800915421954366800160 3616753282132068296072502578680441929856 5192297477506628543952450696020256 ⟨112, of_decide_eq_true rfl⟩ cert89 cert162 (by decide +kernel) checked89 checked162
/-- The coverage subtree at node 163; `checked163` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert163 : Certificate 135 598 891 := (.reject ⟨139, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked163 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184179818624 618971800915421954299691296 cert163 = true := by
  decide +kernel
/-- The coverage subtree at node 87; `checked87` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert87 : Certificate 135 598 891 := .split ⟨26, of_decide_eq_true rfl⟩ cert88 cert163
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked87 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184112709760 618971800915421954299691296 cert87 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184112709760 618971800915421954299691296 3616748089835209761244874048184179818624 618971800915421954366800160 ⟨26, of_decide_eq_true rfl⟩ cert88 cert163 (by decide +kernel) checked88 checked163
/-- The coverage subtree at node 164; `checked164` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert164 : Certificate 135 598 891 := (.reject ⟨19, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked164 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184112709792 618971800915421954299691264 cert164 = true := by
  decide +kernel
/-- The coverage subtree at node 86; `checked86` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert86 : Certificate 135 598 891 := .split ⟨5, of_decide_eq_true rfl⟩ cert87 cert164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked86 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184112709760 618971800915421954299691264 cert86 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184112709760 618971800915421954299691264 3616748089835209761244874048184112709792 618971800915421954299691296 ⟨5, of_decide_eq_true rfl⟩ cert87 cert164 (by decide +kernel) checked87 checked164
/-- The coverage subtree at node 165; `checked165` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert165 : Certificate 135 598 891 := (.reject ⟨467, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked165 : Certificate.checkMask projection candidates clauses 3616748089835828731264516738321562271872 1781272731816850129152 cert165 = true := by
  decide +kernel
/-- The coverage subtree at node 85; `checked85` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert85 : Certificate 135 598 891 := .split ⟨89, of_decide_eq_true rfl⟩ cert86 cert165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked85 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184112709760 1781272731816850129152 cert85 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184112709760 1781272731816850129152 3616748089835828731264516738321562271872 618971800915421954299691264 ⟨89, of_decide_eq_true rfl⟩ cert86 cert165 (by decide +kernel) checked86 checked165
/-- The coverage subtree at node 166; `checked166` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert166 : Certificate 135 598 891 := (.reject ⟨301, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked166 : Certificate.checkMask projection candidates clauses 3616748089835209761254097420220967485568 1772049359779995353344 cert166 = true := by
  decide +kernel
/-- The coverage subtree at node 84; `checked84` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert84 : Certificate 135 598 891 := .split ⟨63, of_decide_eq_true rfl⟩ cert85 cert166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked84 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184112709760 1772049359779995353344 cert84 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184112709760 1772049359779995353344 3616748089835209761254097420220967485568 1781272731816850129152 ⟨63, of_decide_eq_true rfl⟩ cert85 cert166 (by decide +kernel) checked85 checked166
/-- The coverage subtree at node 167; `checked167` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert167 : Certificate 135 598 891 := (.reject ⟨332, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked167 : Certificate.checkMask projection candidates clauses 3616748089835209761835169858542818361472 1181753549421289701632 cert167 = true := by
  decide +kernel
/-- The coverage subtree at node 83; `checked83` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert83 : Certificate 135 598 891 := .split ⟨69, of_decide_eq_true rfl⟩ cert84 cert167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked83 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184112709760 1181753549421289701632 cert83 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184112709760 1181753549421289701632 3616748089835209761835169858542818361472 1772049359779995353344 ⟨69, of_decide_eq_true rfl⟩ cert84 cert167 (by decide +kernel) checked84 checked167
/-- The coverage subtree at node 168; `checked168` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert168 : Certificate 135 598 891 := (.reject ⟨336, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked168 : Certificate.checkMask projection candidates clauses 3616748089835209762425465668901524013184 1161928703878398208 cert168 = true := by
  decide +kernel
/-- The coverage subtree at node 82; `checked82` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert82 : Certificate 135 598 891 := .split ⟨70, of_decide_eq_true rfl⟩ cert83 cert168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked82 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184112709760 1161928703878398208 cert82 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184112709760 1161928703878398208 3616748089835209762425465668901524013184 1181753549421289701632 ⟨70, of_decide_eq_true rfl⟩ cert83 cert168 (by decide +kernel) checked83 checked168
/-- The coverage subtree at node 169; `checked169` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert169 : Certificate 135 598 891 := (.reject ⟨284, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked169 : Certificate.checkMask projection candidates clauses 3616748089835209761244883055383367450752 1152921504623657216 cert169 = true := by
  decide +kernel
/-- The coverage subtree at node 81; `checked81` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert81 : Certificate 135 598 891 := .split ⟨53, of_decide_eq_true rfl⟩ cert82 cert169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked81 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184112709760 1152921504623657216 cert81 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184112709760 1152921504623657216 3616748089835209761244883055383367450752 1161928703878398208 ⟨53, of_decide_eq_true rfl⟩ cert82 cert169 (by decide +kernel) checked82 checked169
/-- The coverage subtree at node 170; `checked170` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert170 : Certificate 135 598 891 := (.reject ⟨215, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked170 : Certificate.checkMask projection candidates clauses 3616748089835209761246026969688719556736 16810240 cert170 = true := by
  decide +kernel
/-- The coverage subtree at node 80; `checked80` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert80 : Certificate 135 598 891 := .split ⟨60, of_decide_eq_true rfl⟩ cert81 cert170
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked80 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184112709760 16810240 cert80 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184112709760 16810240 3616748089835209761246026969688719556736 1152921504623657216 ⟨60, of_decide_eq_true rfl⟩ cert81 cert170 (by decide +kernel) checked81 checked170
/-- The coverage subtree at node 171; `checked171` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert171 : Certificate 135 598 891 := (.reject ⟨28, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked171 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184112710016 16809984 cert171 = true := by
  decide +kernel
/-- The coverage subtree at node 79; `checked79` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert79 : Certificate 135 598 891 := .split ⟨8, of_decide_eq_true rfl⟩ cert80 cert171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked79 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184112709760 16809984 cert79 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184112709760 16809984 3616748089835209761244874048184112710016 16810240 ⟨8, of_decide_eq_true rfl⟩ cert80 cert171 (by decide +kernel) checked80 checked171
/-- The coverage subtree at node 188; `checked188` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert188 : Certificate 135 598 891 := (.reject ⟨26, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked188 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184129486976 2699995956112699018607452488116240668 cert188 = true := by
  decide +kernel
/-- The coverage subtree at node 192; `checked192` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert192 : Certificate 135 598 891 := (.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨817, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨74, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨865, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨21, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨1, of_decide_eq_true rfl⟩)
(.accept ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨43, of_decide_eq_true rfl⟩)
(.accept ⟨46, of_decide_eq_true rfl⟩)))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨660, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨109, of_decide_eq_true rfl⟩)
(.accept ⟨112, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨146, of_decide_eq_true rfl⟩)
(.accept ⟨149, of_decide_eq_true rfl⟩)))))
(.reject ⟨253, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨7, of_decide_eq_true rfl⟩)
(.accept ⟨9, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨660, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨115, of_decide_eq_true rfl⟩)
(.accept ⟨117, of_decide_eq_true rfl⟩))))
(.reject ⟨137, of_decide_eq_true rfl⟩))
(.reject ⟨136, of_decide_eq_true rfl⟩)))
(.reject ⟨139, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨636, of_decide_eq_true rfl⟩))))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨14, of_decide_eq_true rfl⟩)
(.accept ⟨17, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨49, of_decide_eq_true rfl⟩)
(.accept ⟨52, of_decide_eq_true rfl⟩)))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨660, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨122, of_decide_eq_true rfl⟩)
(.accept ⟨125, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨152, of_decide_eq_true rfl⟩)
(.accept ⟨155, of_decide_eq_true rfl⟩)))))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.accept ⟨20, of_decide_eq_true rfl⟩)
(.accept ⟨128, of_decide_eq_true rfl⟩))
(.reject ⟨137, of_decide_eq_true rfl⟩))
(.reject ⟨136, of_decide_eq_true rfl⟩)))
(.reject ⟨548, of_decide_eq_true rfl⟩))
(.reject ⟨254, of_decide_eq_true rfl⟩)))
(.reject ⟨479, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨546, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨23, of_decide_eq_true rfl⟩)
(.accept ⟨27, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨31, of_decide_eq_true rfl⟩)
(.accept ⟨35, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨55, of_decide_eq_true rfl⟩)
(.accept ⟨59, of_decide_eq_true rfl⟩))
(.reject ⟨480, of_decide_eq_true rfl⟩)))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨660, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨131, of_decide_eq_true rfl⟩)
(.accept ⟨134, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨137, of_decide_eq_true rfl⟩)
(.accept ⟨140, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨158, of_decide_eq_true rfl⟩)
(.accept ⟨161, of_decide_eq_true rfl⟩))
(.reject ⟨480, of_decide_eq_true rfl⟩)))))
(.reject ⟨548, of_decide_eq_true rfl⟩)))
(.reject ⟨253, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨542, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.accept ⟨63, of_decide_eq_true rfl⟩)
(.reject ⟨627, of_decide_eq_true rfl⟩)))
(.reject ⟨544, of_decide_eq_true rfl⟩))
(.reject ⟨480, of_decide_eq_true rfl⟩)))
(.reject ⟨253, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩)))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))
(.reject ⟨82, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨287, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨479, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨67, of_decide_eq_true rfl⟩)
(.accept ⟨69, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨78, of_decide_eq_true rfl⟩)
(.accept ⟨80, of_decide_eq_true rfl⟩)))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨71, of_decide_eq_true rfl⟩)
(.accept ⟨82, of_decide_eq_true rfl⟩))))
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨310, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨89, of_decide_eq_true rfl⟩)
(.accept ⟨91, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.accept ⟨93, of_decide_eq_true rfl⟩)))))
(.reject ⟨627, of_decide_eq_true rfl⟩)))
(.reject ⟨544, of_decide_eq_true rfl⟩)))
(.reject ⟨253, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩))))))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨535, of_decide_eq_true rfl⟩))
(.reject ⟨224, of_decide_eq_true rfl⟩))
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨77, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.accept ⟨99, of_decide_eq_true rfl⟩)
(.reject ⟨227, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.accept ⟨103, of_decide_eq_true rfl⟩)
(.accept ⟨105, of_decide_eq_true rfl⟩))
(.reject ⟨548, of_decide_eq_true rfl⟩)))
(.reject ⟨542, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩))
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.reject ⟨136, of_decide_eq_true rfl⟩))
(.reject ⟨92, of_decide_eq_true rfl⟩))
(.reject ⟨80, of_decide_eq_true rfl⟩)))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨660, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨164, of_decide_eq_true rfl⟩)
(.accept ⟨167, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨189, of_decide_eq_true rfl⟩)
(.accept ⟨192, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.accept ⟨170, of_decide_eq_true rfl⟩)
(.reject ⟨137, of_decide_eq_true rfl⟩))
(.reject ⟨136, of_decide_eq_true rfl⟩)))
(.reject ⟨139, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨636, of_decide_eq_true rfl⟩))))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨174, of_decide_eq_true rfl⟩)
(.accept ⟨177, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨195, of_decide_eq_true rfl⟩)
(.accept ⟨198, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.accept ⟨180, of_decide_eq_true rfl⟩)
(.reject ⟨137, of_decide_eq_true rfl⟩))
(.reject ⟨136, of_decide_eq_true rfl⟩)))
(.reject ⟨548, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨546, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨183, of_decide_eq_true rfl⟩)
(.accept ⟨186, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨201, of_decide_eq_true rfl⟩)
(.accept ⟨204, of_decide_eq_true rfl⟩)))
(.reject ⟨548, of_decide_eq_true rfl⟩)))
(.reject ⟨138, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨231, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨207, of_decide_eq_true rfl⟩)
(.accept ⟨210, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨213, of_decide_eq_true rfl⟩)
(.reject ⟨136, of_decide_eq_true rfl⟩)))
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨241, of_decide_eq_true rfl⟩)
(.accept ⟨244, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨247, of_decide_eq_true rfl⟩)
(.accept ⟨250, of_decide_eq_true rfl⟩)))
(.reject ⟨137, of_decide_eq_true rfl⟩)))
(.reject ⟨139, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨636, of_decide_eq_true rfl⟩)))
(.reject ⟨546, of_decide_eq_true rfl⟩)))
(.reject ⟨227, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.accept ⟨217, of_decide_eq_true rfl⟩)
(.accept ⟨219, of_decide_eq_true rfl⟩))
(.split ⟨42, of_decide_eq_true rfl⟩
(.accept ⟨232, of_decide_eq_true rfl⟩)
(.accept ⟨234, of_decide_eq_true rfl⟩)))
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.accept ⟨223, of_decide_eq_true rfl⟩)
(.accept ⟨238, of_decide_eq_true rfl⟩))
(.reject ⟨221, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.accept ⟨226, of_decide_eq_true rfl⟩)
(.accept ⟨228, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨136, of_decide_eq_true rfl⟩)))
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨253, of_decide_eq_true rfl⟩)
(.accept ⟨256, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨259, of_decide_eq_true rfl⟩)
(.accept ⟨262, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨265, of_decide_eq_true rfl⟩)
(.accept ⟨268, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨271, of_decide_eq_true rfl⟩)
(.accept ⟨274, of_decide_eq_true rfl⟩))))
(.reject ⟨222, of_decide_eq_true rfl⟩))
(.reject ⟨137, of_decide_eq_true rfl⟩)))
(.reject ⟨548, of_decide_eq_true rfl⟩)))))
(.reject ⟨627, of_decide_eq_true rfl⟩)))
(.reject ⟨232, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨89, of_decide_eq_true rfl⟩))
(.reject ⟨82, of_decide_eq_true rfl⟩))
(.reject ⟨81, of_decide_eq_true rfl⟩)))
(.reject ⟨484, of_decide_eq_true rfl⟩))
(.reject ⟨179, of_decide_eq_true rfl⟩))
(.reject ⟨51, of_decide_eq_true rfl⟩))
(.reject ⟨22, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨49, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨76, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨277, of_decide_eq_true rfl⟩)
(.accept ⟨280, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨309, of_decide_eq_true rfl⟩)
(.accept ⟨312, of_decide_eq_true rfl⟩)))
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨395, of_decide_eq_true rfl⟩)
(.accept ⟨398, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨419, of_decide_eq_true rfl⟩)
(.accept ⟨422, of_decide_eq_true rfl⟩))))
(.reject ⟨139, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨636, of_decide_eq_true rfl⟩))))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨283, of_decide_eq_true rfl⟩)
(.accept ⟨286, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨315, of_decide_eq_true rfl⟩)
(.accept ⟨318, of_decide_eq_true rfl⟩)))
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨401, of_decide_eq_true rfl⟩)
(.accept ⟨404, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨425, of_decide_eq_true rfl⟩)
(.accept ⟨428, of_decide_eq_true rfl⟩))))
(.reject ⟨548, of_decide_eq_true rfl⟩)))
(.reject ⟨479, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨546, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨289, of_decide_eq_true rfl⟩)
(.accept ⟨293, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨297, of_decide_eq_true rfl⟩)
(.accept ⟨301, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨407, of_decide_eq_true rfl⟩)
(.accept ⟨410, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨413, of_decide_eq_true rfl⟩)
(.accept ⟨416, of_decide_eq_true rfl⟩))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨321, of_decide_eq_true rfl⟩)
(.accept ⟨325, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨431, of_decide_eq_true rfl⟩)
(.accept ⟨434, of_decide_eq_true rfl⟩)))
(.reject ⟨480, of_decide_eq_true rfl⟩)))
(.reject ⟨548, of_decide_eq_true rfl⟩))))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨542, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨329, of_decide_eq_true rfl⟩)
(.accept ⟨437, of_decide_eq_true rfl⟩)))
(.reject ⟨544, of_decide_eq_true rfl⟩))
(.reject ⟨480, of_decide_eq_true rfl⟩))))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨473, of_decide_eq_true rfl⟩)
(.accept ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨507, of_decide_eq_true rfl⟩)
(.accept ⟨510, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨513, of_decide_eq_true rfl⟩)
(.accept ⟨516, of_decide_eq_true rfl⟩))))
(.reject ⟨139, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨636, of_decide_eq_true rfl⟩))))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨479, of_decide_eq_true rfl⟩)
(.accept ⟨485, of_decide_eq_true rfl⟩))
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨519, of_decide_eq_true rfl⟩)
(.accept ⟨522, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨525, of_decide_eq_true rfl⟩)
(.accept ⟨528, of_decide_eq_true rfl⟩))))
(.reject ⟨548, of_decide_eq_true rfl⟩)))
(.reject ⟨479, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨546, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨488, of_decide_eq_true rfl⟩)
(.accept ⟨495, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨499, of_decide_eq_true rfl⟩)
(.accept ⟨503, of_decide_eq_true rfl⟩)))
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨531, of_decide_eq_true rfl⟩)
(.accept ⟨535, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨539, of_decide_eq_true rfl⟩)
(.accept ⟨543, of_decide_eq_true rfl⟩)))
(.reject ⟨480, of_decide_eq_true rfl⟩)))
(.reject ⟨548, of_decide_eq_true rfl⟩))))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨542, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨547, of_decide_eq_true rfl⟩)
(.accept ⟨551, of_decide_eq_true rfl⟩)))
(.reject ⟨544, of_decide_eq_true rfl⟩))
(.reject ⟨480, of_decide_eq_true rfl⟩))))
(.reject ⟨78, of_decide_eq_true rfl⟩)))))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨227, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨231, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.accept ⟨481, of_decide_eq_true rfl⟩)
(.accept ⟨490, of_decide_eq_true rfl⟩))
(.reject ⟨548, of_decide_eq_true rfl⟩))
(.reject ⟨543, of_decide_eq_true rfl⟩))
(.reject ⟨311, of_decide_eq_true rfl⟩)))
(.reject ⟨229, of_decide_eq_true rfl⟩))))
(.reject ⟨222, of_decide_eq_true rfl⟩))
(.reject ⟨221, of_decide_eq_true rfl⟩)))
(.reject ⟨306, of_decide_eq_true rfl⟩))
(.reject ⟨179, of_decide_eq_true rfl⟩))
(.reject ⟨280, of_decide_eq_true rfl⟩))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))
(.reject ⟨82, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨287, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨479, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨333, of_decide_eq_true rfl⟩)
(.accept ⟨335, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨344, of_decide_eq_true rfl⟩)
(.accept ⟨346, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨365, of_decide_eq_true rfl⟩)
(.accept ⟨367, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨374, of_decide_eq_true rfl⟩)
(.accept ⟨376, of_decide_eq_true rfl⟩))))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨337, of_decide_eq_true rfl⟩)
(.accept ⟨348, of_decide_eq_true rfl⟩))
(.split ⟨22, of_decide_eq_true rfl⟩
(.accept ⟨369, of_decide_eq_true rfl⟩)
(.accept ⟨378, of_decide_eq_true rfl⟩)))))
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨310, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨355, of_decide_eq_true rfl⟩)
(.accept ⟨357, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨383, of_decide_eq_true rfl⟩)
(.accept ⟨385, of_decide_eq_true rfl⟩)))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.accept ⟨359, of_decide_eq_true rfl⟩)
(.accept ⟨387, of_decide_eq_true rfl⟩))))))
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨440, of_decide_eq_true rfl⟩)
(.accept ⟨442, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨446, of_decide_eq_true rfl⟩)
(.accept ⟨448, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨452, of_decide_eq_true rfl⟩)
(.accept ⟨454, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨458, of_decide_eq_true rfl⟩)
(.accept ⟨460, of_decide_eq_true rfl⟩))))
(.reject ⟨308, of_decide_eq_true rfl⟩))
(.reject ⟨232, of_decide_eq_true rfl⟩)))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨555, of_decide_eq_true rfl⟩)
(.accept ⟨559, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨563, of_decide_eq_true rfl⟩)
(.accept ⟨567, of_decide_eq_true rfl⟩)))
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨571, of_decide_eq_true rfl⟩)
(.accept ⟨574, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨577, of_decide_eq_true rfl⟩)
(.accept ⟨580, of_decide_eq_true rfl⟩))))
(.reject ⟨308, of_decide_eq_true rfl⟩)))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨146, of_decide_eq_true rfl⟩)))
(.reject ⟨484, of_decide_eq_true rfl⟩))
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨304, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨306, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨310, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.accept ⟨464, of_decide_eq_true rfl⟩)
(.accept ⟨466, of_decide_eq_true rfl⟩))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨583, of_decide_eq_true rfl⟩)
(.accept ⟨586, of_decide_eq_true rfl⟩))
(.reject ⟨146, of_decide_eq_true rfl⟩)))))
(.reject ⟨232, of_decide_eq_true rfl⟩)))))))
(.reject ⟨544, of_decide_eq_true rfl⟩)))))
(.reject ⟨229, of_decide_eq_true rfl⟩))))
(.reject ⟨253, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩))))))
(.reject ⟨583, of_decide_eq_true rfl⟩))
(.reject ⟨495, of_decide_eq_true rfl⟩))
(.reject ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨101, of_decide_eq_true rfl⟩))
(.split ⟨42, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨227, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨142, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨81, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨49, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨76, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨231, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨287, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨398, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨399, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨308, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨310, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨152, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨407, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨479, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨525, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨311, of_decide_eq_true rfl⟩)
(.accept ⟨591, of_decide_eq_true rfl⟩))))))))))))))))
(.reject ⟨135, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨106, of_decide_eq_true rfl⟩))))))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.reject ⟨60, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨69, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨371, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨372, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨546, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨21, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.accept ⟨37, of_decide_eq_true rfl⟩)
(.accept ⟨142, of_decide_eq_true rfl⟩))
(.reject ⟨287, of_decide_eq_true rfl⟩))
(.reject ⟨543, of_decide_eq_true rfl⟩))
(.reject ⟨370, of_decide_eq_true rfl⟩))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨51, of_decide_eq_true rfl⟩))
(.reject ⟨22, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨49, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨76, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.accept ⟨303, of_decide_eq_true rfl⟩)
(.reject ⟨370, of_decide_eq_true rfl⟩))
(.reject ⟨67, of_decide_eq_true rfl⟩))
(.reject ⟨82, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨287, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨370, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.accept ⟨389, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨364, of_decide_eq_true rfl⟩))
(.reject ⟨304, of_decide_eq_true rfl⟩))
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨77, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨89, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨49, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨366, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨82, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨287, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨308, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.accept ⟨468, of_decide_eq_true rfl⟩)))))))))))))
(.reject ⟨583, of_decide_eq_true rfl⟩))
(.reject ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨369, of_decide_eq_true rfl⟩))
(.reject ⟨495, of_decide_eq_true rfl⟩))
(.reject ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨221, of_decide_eq_true rfl⟩))
(.reject ⟨144, of_decide_eq_true rfl⟩))
(.reject ⟨101, of_decide_eq_true rfl⟩))
(.split ⟨42, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨77, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨89, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨49, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨231, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨121, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨111, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨127, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨139, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨142, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨240, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨185, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨285, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨287, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨297, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨366, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨308, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨155, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨296, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨376, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨311, of_decide_eq_true rfl⟩)
(.accept ⟨593, of_decide_eq_true rfl⟩))))))))))))))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.reject ⟨42, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))
(.reject ⟨58, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨548, of_decide_eq_true rfl⟩)))))
(.reject ⟨253, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨650, of_decide_eq_true rfl⟩))
(.reject ⟨640, of_decide_eq_true rfl⟩))
(.reject ⟨604, of_decide_eq_true rfl⟩))
(.reject ⟨602, of_decide_eq_true rfl⟩))
(.reject ⟨120, of_decide_eq_true rfl⟩))
(.reject ⟨578, of_decide_eq_true rfl⟩))
(.reject ⟨559, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨351, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨301, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked192 : Certificate.checkMask projection candidates clauses 3616748091102860361473103449680832692352 2699994688462099382979739543704469788 cert192 = true := by
  decide +kernel
/-- The coverage subtree at node 193; `checked193` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert193 : Certificate 135 598 891 := (.reject ⟨248, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked193 : Certificate.checkMask projection candidates clauses 3616748091102860361473103484865204781184 2699994688462099382979704359332380956 cert193 = true := by
  decide +kernel
/-- The coverage subtree at node 191; `checked191` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert191 : Certificate 135 598 891 := .split ⟨45, of_decide_eq_true rfl⟩ cert192 cert193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked191 : Certificate.checkMask projection candidates clauses 3616748091102860361473103449680832692352 2699994688462099382979704359332380956 cert191 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748091102860361473103449680832692352 2699994688462099382979704359332380956 3616748091102860361473103484865204781184 2699994688462099382979739543704469788 ⟨45, of_decide_eq_true rfl⟩ cert192 cert193 (by decide +kernel) checked192 checked193
/-- The coverage subtree at node 194; `checked194` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert194 : Certificate 135 598 891 := (.reject ⟨334, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked194 : Certificate.checkMask projection candidates clauses 3616748091102860362063399260039538344064 2699994688462098792683894000626729244 cert194 = true := by
  decide +kernel
/-- The coverage subtree at node 190; `checked190` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert190 : Certificate 135 598 891 := .split ⟨69, of_decide_eq_true rfl⟩ cert191 cert194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked190 : Certificate.checkMask projection candidates clauses 3616748091102860361473103449680832692352 2699994688462098792683894000626729244 cert190 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748091102860361473103449680832692352 2699994688462098792683894000626729244 3616748091102860362063399260039538344064 2699994688462099382979704359332380956 ⟨69, of_decide_eq_true rfl⟩ cert191 cert194 (by decide +kernel) checked191 checked194
/-- The coverage subtree at node 195; `checked195` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert195 : Certificate 135 598 891 := (.reject ⟨130, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked195 : Certificate.checkMask projection candidates clauses 3616748091102860361475409292690046386304 2699994688462098790378050991413035292 cert195 = true := by
  decide +kernel
/-- The coverage subtree at node 189; `checked189` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert189 : Certificate 135 598 891 := .split ⟨61, of_decide_eq_true rfl⟩ cert190 cert195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked189 : Certificate.checkMask projection candidates clauses 3616748091102860361473103449680832692352 2699994688462098790378050991413035292 cert189 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748091102860361473103449680832692352 2699994688462098790378050991413035292 3616748091102860361475409292690046386304 2699994688462098792683894000626729244 ⟨61, of_decide_eq_true rfl⟩ cert190 cert195 (by decide +kernel) checked190 checked195
/-- The coverage subtree at node 187; `checked187` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert187 : Certificate 135 598 891 := .split ⟨100, of_decide_eq_true rfl⟩ cert188 cert189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked187 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184129486976 2699994688462098790378050991413035292 cert187 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184129486976 2699994688462098790378050991413035292 3616748091102860361473103449680832692352 2699995956112699018607452488116240668 ⟨100, of_decide_eq_true rfl⟩ cert188 cert189 (by decide +kernel) checked188 checked189
/-- The coverage subtree at node 196; `checked196` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert196 : Certificate 135 598 891 := (.reject ⟨589, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked196 : Certificate.checkMask projection candidates clauses 3616789628210078039865902292154763247744 2658456313593820169349807020779274524 cert196 = true := by
  decide +kernel
/-- The coverage subtree at node 186; `checked186` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert186 : Certificate 135 598 891 := .split ⟨115, of_decide_eq_true rfl⟩ cert187 cert196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked186 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184129486976 2658456313593820169349807020779274524 cert186 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184129486976 2658456313593820169349807020779274524 3616789628210078039865902292154763247744 2699994688462098790378050991413035292 ⟨115, of_decide_eq_true rfl⟩ cert187 cert196 (by decide +kernel) checked187 checked196
/-- The coverage subtree at node 197; `checked197` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert197 : Certificate 135 598 891 := (.reject ⟨450, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked197 : Certificate.checkMask projection candidates clauses 3616748089835364503749784720718491877504 2658456313439077664439134486416883996 cert197 = true := by
  decide +kernel
/-- The coverage subtree at node 185; `checked185` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert185 : Certificate 135 598 891 := .split ⟨87, of_decide_eq_true rfl⟩ cert186 cert197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked185 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184129486976 2658456313439077664439134486416883996 cert185 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184129486976 2658456313439077664439134486416883996 3616748089835364503749784720718491877504 2658456313593820169349807020779274524 ⟨87, of_decide_eq_true rfl⟩ cert186 cert197 (by decide +kernel) checked186 checked197
/-- The coverage subtree at node 198; `checked198` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert198 : Certificate 135 598 891 := (.reject ⟨416, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked198 : Certificate.checkMask projection candidates clauses 3616748089835214596948152506700828311680 2658456313434241961160675969718059292 cert198 = true := by
  decide +kernel
/-- The coverage subtree at node 184; `checked184` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert184 : Certificate 135 598 891 := .split ⟨82, of_decide_eq_true rfl⟩ cert185 cert198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked184 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184129486976 2658456313434241961160675969718059292 cert184 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184129486976 2658456313434241961160675969718059292 3616748089835214596948152506700828311680 2658456313439077664439134486416883996 ⟨82, of_decide_eq_true rfl⟩ cert185 cert198 (by decide +kernel) checked185 checked198
/-- The coverage subtree at node 199; `checked199` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert199 : Certificate 135 598 891 := (.reject ⟨261, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked199 : Certificate.checkMask projection candidates clauses 3616748089835209761244875174084036329600 2658456313434241961159550069811216668 cert199 = true := by
  decide +kernel
/-- The coverage subtree at node 183; `checked183` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert183 : Certificate 135 598 891 := .split ⟨50, of_decide_eq_true rfl⟩ cert184 cert199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked183 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184129486976 2658456313434241961159550069811216668 cert183 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184129486976 2658456313434241961159550069811216668 3616748089835209761244875174084036329600 2658456313434241961160675969718059292 ⟨50, of_decide_eq_true rfl⟩ cert184 cert199 (by decide +kernel) checked184 checked199
/-- The coverage subtree at node 200; `checked200` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert200 : Certificate 135 598 891 := (.reject ⟨255, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked200 : Certificate.checkMask projection candidates clauses 3616748089835209761244874188921617842304 2658456313434241961159409332322861340 cert200 = true := by
  decide +kernel
/-- The coverage subtree at node 182; `checked182` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert182 : Certificate 135 598 891 := .split ⟨47, of_decide_eq_true rfl⟩ cert183 cert200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked182 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184129486976 2658456313434241961159409332322861340 cert182 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184129486976 2658456313434241961159409332322861340 3616748089835209761244874188921617842304 2658456313434241961159550069811216668 ⟨47, of_decide_eq_true rfl⟩ cert183 cert200 (by decide +kernel) checked183 checked200
/-- The coverage subtree at node 201; `checked201` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert201 : Certificate 135 598 891 := (.reject ⟨215, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked201 : Certificate.checkMask projection candidates clauses 3616748089835209761246026969688736333952 2658456313434241960006487827716014364 cert201 = true := by
  decide +kernel
/-- The coverage subtree at node 181; `checked181` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert181 : Certificate 135 598 891 := .split ⟨60, of_decide_eq_true rfl⟩ cert182 cert201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked181 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184129486976 2658456313434241960006487827716014364 cert181 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184129486976 2658456313434241960006487827716014364 3616748089835209761246026969688736333952 2658456313434241961159409332322861340 ⟨60, of_decide_eq_true rfl⟩ cert182 cert201 (by decide +kernel) checked182 checked201
/-- The coverage subtree at node 202; `checked202` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert202 : Certificate 135 598 891 := (.reject ⟨37, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked202 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184129487232 2658456313434241960006487827716014108 cert202 = true := by
  decide +kernel
/-- The coverage subtree at node 180; `checked180` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert180 : Certificate 135 598 891 := .split ⟨8, of_decide_eq_true rfl⟩ cert181 cert202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked180 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184129486976 2658456313434241960006487827716014108 cert180 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184129486976 2658456313434241960006487827716014108 3616748089835209761244874048184129487232 2658456313434241960006487827716014364 ⟨8, of_decide_eq_true rfl⟩ cert181 cert202 (by decide +kernel) checked181 checked202
/-- The coverage subtree at node 203; `checked203` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert203 : Certificate 135 598 891 := (.reject ⟨88, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked203 : Certificate.checkMask projection candidates clauses 3616748089840161521402015569283725983872 2658456308482481802864966728119517212 cert203 = true := by
  decide +kernel
/-- The coverage subtree at node 179; `checked179` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert179 : Certificate 135 598 891 := .split ⟨92, of_decide_eq_true rfl⟩ cert180 cert203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked179 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184129486976 2658456308482481802864966728119517212 cert179 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184129486976 2658456308482481802864966728119517212 3616748089840161521402015569283725983872 2658456313434241960006487827716014108 ⟨92, of_decide_eq_true rfl⟩ cert180 cert203 (by decide +kernel) checked180 checked203
/-- The coverage subtree at node 204; `checked204` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert204 : Certificate 135 598 891 := (.reject ⟨132, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked204 : Certificate.checkMask projection candidates clauses 3619406545826779592990681662304690176128 316912650057057352607558828060 cert204 = true := by
  decide +kernel
/-- The coverage subtree at node 178; `checked178` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert178 : Certificate 135 598 891 := .split ⟨121, of_decide_eq_true rfl⟩ cert179 cert204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked178 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184129486976 316912650057057352607558828060 cert178 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184129486976 316912650057057352607558828060 3619406545826779592990681662304690176128 2658456308482481802864966728119517212 ⟨121, of_decide_eq_true rfl⟩ cert179 cert204 (by decide +kernel) checked179 checked204
/-- The coverage subtree at node 205; `checked205` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert205 : Certificate 135 598 891 := (.reject ⟨8, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked205 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184129486980 316912650057057352607558828056 cert205 = true := by
  decide +kernel
/-- The coverage subtree at node 177; `checked177` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert177 : Certificate 135 598 891 := .split ⟨2, of_decide_eq_true rfl⟩ cert178 cert205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked177 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184129486976 316912650057057352607558828056 cert177 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184129486976 316912650057057352607558828056 3616748089835209761244874048184129486980 316912650057057352607558828060 ⟨2, of_decide_eq_true rfl⟩ cert178 cert205 (by decide +kernel) checked178 checked205
/-- The coverage subtree at node 206; `checked206` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert206 : Certificate 135 598 891 := (.reject ⟨190, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked206 : Certificate.checkMask projection candidates clauses 3616748089835209761244874050383152742528 316912650057057350408535572504 cert206 = true := by
  decide +kernel
/-- The coverage subtree at node 176; `checked176` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert176 : Certificate 135 598 891 := .split ⟨41, of_decide_eq_true rfl⟩ cert177 cert206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked176 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184129486976 316912650057057350408535572504 cert176 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184129486976 316912650057057350408535572504 3616748089835209761244874050383152742528 316912650057057352607558828056 ⟨41, of_decide_eq_true rfl⟩ cert177 cert206 (by decide +kernel) checked177 checked206
/-- The coverage subtree at node 207; `checked207` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert207 : Certificate 135 598 891 := (.reject ⟨15, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked207 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184129486992 316912650057057350408535572488 cert207 = true := by
  decide +kernel
/-- The coverage subtree at node 175; `checked175` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert175 : Certificate 135 598 891 := .split ⟨4, of_decide_eq_true rfl⟩ cert176 cert207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked175 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184129486976 316912650057057350408535572488 cert175 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184129486976 316912650057057350408535572488 3616748089835209761244874048184129486992 316912650057057350408535572504 ⟨4, of_decide_eq_true rfl⟩ cert176 cert207 (by decide +kernel) checked176 checked207
/-- The coverage subtree at node 208; `checked208` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert208 : Certificate 135 598 891 := (.reject ⟨79, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked208 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048218489225344 316912650057057350374175834120 cert208 = true := by
  decide +kernel
/-- The coverage subtree at node 174; `checked174` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert174 : Certificate 135 598 891 := .split ⟨35, of_decide_eq_true rfl⟩ cert175 cert208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked174 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184129486976 316912650057057350374175834120 cert174 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184129486976 316912650057057350374175834120 3616748089835209761244874048218489225344 316912650057057350408535572488 ⟨35, of_decide_eq_true rfl⟩ cert175 cert208 (by decide +kernel) checked175 checked208
/-- The coverage subtree at node 209; `checked209` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert209 : Certificate 135 598 891 := (.reject ⟨12, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked209 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184129486984 316912650057057350374175834112 cert209 = true := by
  decide +kernel
/-- The coverage subtree at node 173; `checked173` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert173 : Certificate 135 598 891 := .split ⟨3, of_decide_eq_true rfl⟩ cert174 cert209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked173 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184129486976 316912650057057350374175834112 cert173 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184129486976 316912650057057350374175834112 3616748089835209761244874048184129486984 316912650057057350374175834120 ⟨3, of_decide_eq_true rfl⟩ cert174 cert209 (by decide +kernel) checked174 checked209
/-- The coverage subtree at node 210; `checked210` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert210 : Certificate 135 598 891 := (.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨56, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨91, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨466, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨134, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨338, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨77, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨326, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨249, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.reject ⟨252, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.reject ⟨261, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨6, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨8, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨22, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨23, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨24, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨90, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨126, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨150, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨157, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨158, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨159, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨160, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨163, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨171, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨173, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨192, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨82, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨83, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨121, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨119, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨81, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨42, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨197, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨58, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨123, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨199, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨201, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨122, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨204, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨206, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨207, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨208, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨240, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨185, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨264, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨258, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨259, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨265, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.reject ⟨266, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨287, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨310, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨155, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨311, of_decide_eq_true rfl⟩)
(.accept ⟨597, of_decide_eq_true rfl⟩))))))))))))))))))))))))))))))))))))))))))
(.reject ⟨52, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨11, of_decide_eq_true rfl⟩)))))))
(.reject ⟨254, of_decide_eq_true rfl⟩)))))))))))))
(.reject ⟨138, of_decide_eq_true rfl⟩))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked210 : Certificate.checkMask projection candidates clauses 3616748090152122411301931398558305288320 32768 cert210 = true := by
  decide +kernel
/-- The coverage subtree at node 172; `checked172` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert172 : Certificate 135 598 891 := .split ⟨98, of_decide_eq_true rfl⟩ cert173 cert210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked172 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184129486976 32768 cert172 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184129486976 32768 3616748090152122411301931398558305288320 316912650057057350374175834112 ⟨98, of_decide_eq_true rfl⟩ cert173 cert210 (by decide +kernel) checked173 checked210
/-- The coverage subtree at node 78; `checked78` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert78 : Certificate 135 598 891 := .split ⟨24, of_decide_eq_true rfl⟩ cert79 cert172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked78 : Certificate.checkMask projection candidates clauses 3616748089835209761244874048184112709760 32768 cert78 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616748089835209761244874048184112709760 32768 3616748089835209761244874048184129486976 16809984 ⟨24, of_decide_eq_true rfl⟩ cert79 cert172 (by decide +kernel) checked79 checked172
/-- The coverage subtree at node 76; `checked76` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert76 : Certificate 135 598 891 := .split ⟨116, of_decide_eq_true rfl⟩ cert77 cert78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked76 : Certificate.checkMask projection candidates clauses 3616665013085473204002817560242845188224 32768 cert76 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616665013085473204002817560242845188224 32768 3616748089835209761244874048184112709760 83076749736557242056487941267554304 ⟨116, of_decide_eq_true rfl⟩ cert77 cert78 (by decide +kernel) checked77 checked78
/-- The coverage subtree at node 74; `checked74` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert74 : Certificate 135 598 891 := .split ⟨39, of_decide_eq_true rfl⟩ cert75 cert76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked74 : Certificate.checkMask projection candidates clauses 3616665013085473204002817559693089374336 32768 cert74 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616665013085473204002817559693089374336 32768 3616665013085473204002817560242845188224 549755846656 ⟨39, of_decide_eq_true rfl⟩ cert75 cert76 (by decide +kernel) checked75 checked76
/-- The coverage subtree at node 72; `checked72` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert72 : Certificate 135 598 891 := .split ⟨55, of_decide_eq_true rfl⟩ cert73 cert74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked72 : Certificate.checkMask projection candidates clauses 3616665013085473204002781530896070410368 32768 cert72 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616665013085473204002781530896070410368 32768 3616665013085473204002817559693089374336 36028797018996736 ⟨55, of_decide_eq_true rfl⟩ cert73 cert74 (by decide +kernel) checked73 checked74
/-- The coverage subtree at node 70; `checked70` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert70 : Certificate 135 598 891 := .split ⟨118, of_decide_eq_true rfl⟩ cert71 cert72
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked70 : Certificate.checkMask projection candidates clauses 3616332706086526975034555579131000324224 32768 cert70 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3616332706086526975034555579131000324224 32768 3616665013085473204002781530896070410368 332306998946228968225951765070118912 ⟨118, of_decide_eq_true rfl⟩ cert71 cert72 (by decide +kernel) checked71 checked72
/-- The coverage subtree at node 68; `checked68` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert68 : Certificate 135 598 891 := .split ⟨127, of_decide_eq_true rfl⟩ cert69 cert70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked68 : Certificate.checkMask projection candidates clauses 3446191522626057743302868275415116218496 32768 cert68 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3446191522626057743302868275415116218496 32768 3616332706086526975034555579131000324224 170141183460469231731687303715884138496 ⟨127, of_decide_eq_true rfl⟩ cert69 cert70 (by decide +kernel) checked69 checked70
/-- The coverage subtree at node 66; `checked66` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert66 : Certificate 135 598 891 := .split ⟨57, of_decide_eq_true rfl⟩ cert67 cert68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked66 : Certificate.checkMask projection candidates clauses 3446191522626057743302724160227040362624 32768 cert66 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3446191522626057743302724160227040362624 32768 3446191522626057743302868275415116218496 144115188075888640 ⟨57, of_decide_eq_true rfl⟩ cert67 cert68 (by decide +kernel) checked67 checked68
/-- The coverage subtree at node 64; `checked64` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert64 : Certificate 135 598 891 := .split ⟨117, of_decide_eq_true rfl⟩ cert65 cert66
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked64 : Certificate.checkMask projection candidates clauses 3446025369126584628818611184344505319552 32768 cert64 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3446025369126584628818611184344505319552 32768 3446191522626057743302724160227040362624 166153499473114484112975882535075840 ⟨117, of_decide_eq_true rfl⟩ cert65 cert66 (by decide +kernel) checked65 checked66
/-- The coverage subtree at node 62; `checked62` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert62 : Certificate 135 598 891 := .split ⟨110, of_decide_eq_true rfl⟩ cert63 cert64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked62 : Certificate.checkMask projection candidates clauses 3446024071052369995111704051720423014528 32768 cert62 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3446024071052369995111704051720423014528 32768 3446025369126584628818611184344505319552 1298074214633706907132624082337792 ⟨110, of_decide_eq_true rfl⟩ cert63 cert64 (by decide +kernel) checked63 checked64
/-- The coverage subtree at node 60; `checked60` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert60 : Certificate 135 598 891 := .split ⟨131, of_decide_eq_true rfl⟩ cert61 cert62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked60 : Certificate.checkMask projection candidates clauses 723765135684862287404707192266277322880 32768 cert60 = true := by
  exact Certificate.checkMask_split projection candidates clauses 723765135684862287404707192266277322880 32768 3446024071052369995111704051720423014528 2722258935367507707706996859454145724416 ⟨131, of_decide_eq_true rfl⟩ cert61 cert62 (by decide +kernel) checked61 checked62
/-- The coverage subtree at node 58; `checked58` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert58 : Certificate 135 598 891 := .split ⟨125, of_decide_eq_true rfl⟩ cert59 cert60
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked58 : Certificate.checkMask projection candidates clauses 681229839819744979471785366337306296448 32768 cert58 = true := by
  exact Certificate.checkMask_split projection candidates clauses 681229839819744979471785366337306296448 32768 723765135684862287404707192266277322880 42535295865117307932921825928971059200 ⟨125, of_decide_eq_true rfl⟩ cert59 cert60 (by decide +kernel) checked59 checked60
/-- The coverage subtree at node 56; `checked56` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert56 : Certificate 135 598 891 := .split ⟨16, of_decide_eq_true rfl⟩ cert57 cert58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked56 : Certificate.checkMask projection candidates clauses 681229839819744979471785366337306230912 32768 cert56 = true := by
  exact Certificate.checkMask_split projection candidates clauses 681229839819744979471785366337306230912 32768 681229839819744979471785366337306296448 98304 ⟨16, of_decide_eq_true rfl⟩ cert57 cert58 (by decide +kernel) checked57 checked58
/-- The coverage subtree at node 54; `checked54` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert54 : Certificate 135 598 891 := .split ⟨71, of_decide_eq_true rfl⟩ cert55 cert56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked54 : Certificate.checkMask projection candidates clauses 681229839819744977110602124902483624064 32768 cert54 = true := by
  exact Certificate.checkMask_split projection candidates clauses 681229839819744977110602124902483624064 32768 681229839819744979471785366337306230912 2361183241434822639616 ⟨71, of_decide_eq_true rfl⟩ cert55 cert56 (by decide +kernel) checked55 checked56
/-- The coverage subtree at node 52; `checked52` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert52 : Certificate 135 598 891 := .split ⟨27, of_decide_eq_true rfl⟩ cert53 cert54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked52 : Certificate.checkMask projection candidates clauses 681229839819744977110602124902349406336 32768 cert52 = true := by
  exact Certificate.checkMask_split projection candidates clauses 681229839819744977110602124902349406336 32768 681229839819744977110602124902483624064 134250496 ⟨27, of_decide_eq_true rfl⟩ cert53 cert54 (by decide +kernel) checked53 checked54
/-- The coverage subtree at node 50; `checked50` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert50 : Certificate 135 598 891 := .split ⟨76, of_decide_eq_true rfl⟩ cert51 cert52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked50 : Certificate.checkMask projection candidates clauses 681229839819744901552738398988025987200 32768 cert50 = true := by
  exact Certificate.checkMask_split projection candidates clauses 681229839819744901552738398988025987200 32768 681229839819744977110602124902349406336 75557863725914323451904 ⟨76, of_decide_eq_true rfl⟩ cert51 cert52 (by decide +kernel) checked51 checked52
/-- The coverage subtree at node 48; `checked48` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert48 : Certificate 135 598 891 := .split ⟨102, of_decide_eq_true rfl⟩ cert49 cert50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked48 : Certificate.checkMask projection candidates clauses 681229834749142500639820793001213165696 32768 cert48 = true := by
  exact Certificate.checkMask_split projection candidates clauses 681229834749142500639820793001213165696 32768 681229839819744901552738398988025987200 5070602400912917605986812854272 ⟨102, of_decide_eq_true rfl⟩ cert49 cert50 (by decide +kernel) checked49 checked50
/-- The coverage subtree at node 46; `checked46` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert46 : Certificate 135 598 891 := .split ⟨93, of_decide_eq_true rfl⟩ cert47 cert48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked46 : Certificate.checkMask projection candidates clauses 681229834739238980325537750802020171904 32768 cert46 = true := by
  exact Certificate.checkMask_split projection candidates clauses 681229834739238980325537750802020171904 32768 681229834749142500639820793001213165696 9903520314283042199193026560 ⟨93, of_decide_eq_true rfl⟩ cert47 cert48 (by decide +kernel) checked47 checked48
/-- The coverage subtree at node 44; `checked44` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert44 : Certificate 135 598 891 := .split ⟨7, of_decide_eq_true rfl⟩ cert45 cert46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked44 : Certificate.checkMask projection candidates clauses 681229834739238980325537750802020171776 32768 cert44 = true := by
  exact Certificate.checkMask_split projection candidates clauses 681229834739238980325537750802020171776 32768 681229834739238980325537750802020171904 32896 ⟨7, of_decide_eq_true rfl⟩ cert45 cert46 (by decide +kernel) checked45 checked46
/-- The coverage subtree at node 42; `checked42` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert42 : Certificate 135 598 891 := .split ⟨96, of_decide_eq_true rfl⟩ cert43 cert44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked42 : Certificate.checkMask projection candidates clauses 681229834660010817811273413208476221440 32768 cert42 = true := by
  exact Certificate.checkMask_split projection candidates clauses 681229834660010817811273413208476221440 32768 681229834739238980325537750802020171776 79228162514264337593543983104 ⟨96, of_decide_eq_true rfl⟩ cert43 cert44 (by decide +kernel) checked43 checked44
/-- The coverage subtree at node 40; `checked40` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert40 : Certificate 135 598 891 := .split ⟨23, of_decide_eq_true rfl⟩ cert41 cert42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked40 : Certificate.checkMask projection candidates clauses 681229834660010817811273413208467832832 32768 cert40 = true := by
  exact Certificate.checkMask_split projection candidates clauses 681229834660010817811273413208467832832 32768 681229834660010817811273413208476221440 8421376 ⟨23, of_decide_eq_true rfl⟩ cert41 cert42 (by decide +kernel) checked41 checked42
/-- The coverage subtree at node 38; `checked38` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert38 : Certificate 135 598 891 := .split ⟨56, of_decide_eq_true rfl⟩ cert39 cert40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked38 : Certificate.checkMask projection candidates clauses 681229834660010817811201355614429904896 32768 cert38 = true := by
  exact Certificate.checkMask_split projection candidates clauses 681229834660010817811201355614429904896 32768 681229834660010817811273413208467832832 72057594037960704 ⟨56, of_decide_eq_true rfl⟩ cert39 cert40 (by decide +kernel) checked39 checked40
/-- The coverage subtree at node 36; `checked36` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert36 : Certificate 135 598 891 := .split ⟨83, of_decide_eq_true rfl⟩ cert37 cert38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked36 : Certificate.checkMask projection candidates clauses 681229834660001146404644438581032255488 32768 cert36 = true := by
  exact Certificate.checkMask_split projection candidates clauses 681229834660001146404644438581032255488 32768 681229834660010817811201355614429904896 9671406556917033397682176 ⟨83, of_decide_eq_true rfl⟩ cert37 cert38 (by decide +kernel) checked37 checked38
/-- The coverage subtree at node 34; `checked34` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert34 : Certificate 135 598 891 := .split ⟨18, of_decide_eq_true rfl⟩ cert35 cert36
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked34 : Certificate.checkMask projection candidates clauses 681229834660001146404644438581031993344 32768 cert34 = true := by
  exact Certificate.checkMask_split projection candidates clauses 681229834660001146404644438581031993344 32768 681229834660001146404644438581032255488 294912 ⟨18, of_decide_eq_true rfl⟩ cert35 cert36 (by decide +kernel) checked35 checked36
/-- The coverage subtree at node 32; `checked32` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert32 : Certificate 135 598 891 := .split ⟨95, of_decide_eq_true rfl⟩ cert33 cert34
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked32 : Certificate.checkMask projection candidates clauses 681229834620387065147512269784260018176 32768 cert32 = true := by
  exact Certificate.checkMask_split projection candidates clauses 681229834620387065147512269784260018176 32768 681229834660001146404644438581031993344 39614081257132168796772007936 ⟨95, of_decide_eq_true rfl⟩ cert33 cert34 (by decide +kernel) checked33 checked34
/-- The coverage subtree at node 30; `checked30` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert30 : Certificate 135 598 891 := .split ⟨119, of_decide_eq_true rfl⟩ cert31 cert32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked30 : Certificate.checkMask projection candidates clauses 680565220622494607211060366254119845888 32768 cert30 = true := by
  exact Certificate.checkMask_split projection candidates clauses 680565220622494607211060366254119845888 32768 681229834620387065147512269784260018176 664613997892457936451903530140205056 ⟨119, of_decide_eq_true rfl⟩ cert31 cert32 (by decide +kernel) checked31 checked32
/-- The coverage subtree at node 28; `checked28` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert28 : Certificate 135 598 891 := .split ⟨108, of_decide_eq_true rfl⟩ cert29 cert30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked28 : Certificate.checkMask projection candidates clauses 680564896103940948784333583098099269632 32768 cert28 = true := by
  exact Certificate.checkMask_split projection candidates clauses 680564896103940948784333583098099269632 32768 680565220622494607211060366254119845888 324518553658426726783156020609024 ⟨108, of_decide_eq_true rfl⟩ cert29 cert30 (by decide +kernel) checked29 checked30
/-- The coverage subtree at node 26; `checked26` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert26 : Certificate 135 598 891 := .split ⟨73, of_decide_eq_true rfl⟩ cert27 cert28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked26 : Certificate.checkMask projection candidates clauses 680564896103940939339600617358808842240 32768 cert26 = true := by
  exact Certificate.checkMask_split projection candidates clauses 680564896103940939339600617358808842240 32768 680564896103940948784333583098099269632 9444732965739290460160 ⟨73, of_decide_eq_true rfl⟩ cert27 cert28 (by decide +kernel) checked27 checked28
/-- The coverage subtree at node 24; `checked24` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert24 : Certificate 135 598 891 := .split ⟨80, of_decide_eq_true rfl⟩ cert25 cert26
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked24 : Certificate.checkMask projection candidates clauses 680564896103939730413781002729634136064 32768 cert24 = true := by
  exact Certificate.checkMask_split projection candidates clauses 680564896103939730413781002729634136064 32768 680564896103940939339600617358808842240 1208925819614629174738944 ⟨80, of_decide_eq_true rfl⟩ cert25 cert26 (by decide +kernel) checked25 checked26
/-- The coverage subtree at node 211; `checked211` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert211 : Certificate 135 598 891 := (.reject ⟨55, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked211 : Certificate.checkMask projection candidates clauses 680564896103939730413781002729634168832 0 cert211 = true := by
  decide +kernel
/-- The coverage subtree at node 23; `checked23` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert23 : Certificate 135 598 891 := .split ⟨15, of_decide_eq_true rfl⟩ cert24 cert211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked23 : Certificate.checkMask projection candidates clauses 680564896103939730413781002729634136064 0 cert23 = true := by
  exact Certificate.checkMask_split projection candidates clauses 680564896103939730413781002729634136064 0 680564896103939730413781002729634168832 32768 ⟨15, of_decide_eq_true rfl⟩ cert24 cert211 (by decide +kernel) checked24 checked211
/-- The coverage subtree at node 21; `checked21` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert21 : Certificate 135 598 891 := .split ⟨32, of_decide_eq_true rfl⟩ cert22 cert23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked21 : Certificate.checkMask projection candidates clauses 680564896103939730413781002725339168768 0 cert21 = true := by
  exact Certificate.checkMask_split projection candidates clauses 680564896103939730413781002725339168768 0 680564896103939730413781002729634136064 4294967296 ⟨32, of_decide_eq_true rfl⟩ cert22 cert23 (by decide +kernel) checked22 checked23
/-- The coverage subtree at node 19; `checked19` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert19 : Certificate 135 598 891 := .split ⟨37, of_decide_eq_true rfl⟩ cert20 cert21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked19 : Certificate.checkMask projection candidates clauses 680564896103939730413781002587900215296 0 cert19 = true := by
  exact Certificate.checkMask_split projection candidates clauses 680564896103939730413781002587900215296 0 680564896103939730413781002725339168768 137438953472 ⟨37, of_decide_eq_true rfl⟩ cert20 cert21 (by decide +kernel) checked20 checked21
/-- The coverage subtree at node 17; `checked17` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert17 : Certificate 135 598 891 := .split ⟨91, of_decide_eq_true rfl⟩ cert18 cert19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked17 : Certificate.checkMask projection candidates clauses 680564896101463850335210242038101966848 0 cert17 = true := by
  exact Certificate.checkMask_split projection candidates clauses 680564896101463850335210242038101966848 0 680564896103939730413781002587900215296 2475880078570760549798248448 ⟨91, of_decide_eq_true rfl⟩ cert18 cert19 (by decide +kernel) checked18 checked19
/-- The coverage subtree at node 15; `checked15` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert15 : Certificate 135 598 891 := .split ⟨72, of_decide_eq_true rfl⟩ cert16 cert17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked15 : Certificate.checkMask projection candidates clauses 680564896101463845612843759168456753152 0 cert15 = true := by
  exact Certificate.checkMask_split projection candidates clauses 680564896101463845612843759168456753152 0 680564896101463850335210242038101966848 4722366482869645213696 ⟨72, of_decide_eq_true rfl⟩ cert16 cert17 (by decide +kernel) checked16 checked17
/-- The coverage subtree at node 13; `checked13` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert13 : Certificate 135 598 891 := .split ⟨38, of_decide_eq_true rfl⟩ cert14 cert15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked13 : Certificate.checkMask projection candidates clauses 680564896101463845612843758893578846208 0 cert13 = true := by
  exact Certificate.checkMask_split projection candidates clauses 680564896101463845612843758893578846208 0 680564896101463845612843759168456753152 274877906944 ⟨38, of_decide_eq_true rfl⟩ cert14 cert15 (by decide +kernel) checked14 checked15
/-- The coverage subtree at node 11; `checked11` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert11 : Certificate 135 598 891 := .split ⟨129, of_decide_eq_true rfl⟩ cert12 cert13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked11 : Certificate.checkMask projection candidates clauses 162259586918686094544030042423296 0 cert11 = true := by
  exact Certificate.checkMask_split projection candidates clauses 162259586918686094544030042423296 0 680564896101463845612843758893578846208 680564733841876926926749214863536422912 ⟨129, of_decide_eq_true rfl⟩ cert12 cert13 (by decide +kernel) checked12 checked13
/-- The coverage subtree at node 9; `checked9` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert9 : Certificate 135 598 891 := .split ⟨107, of_decide_eq_true rfl⟩ cert10 cert11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked9 : Certificate.checkMask projection candidates clauses 310089472731152452032135168 0 cert9 = true := by
  exact Certificate.checkMask_split projection candidates clauses 310089472731152452032135168 0 162259586918686094544030042423296 162259276829213363391578010288128 ⟨107, of_decide_eq_true rfl⟩ cert10 cert11 (by decide +kernel) checked10 checked11
/-- The coverage subtree at node 7; `checked7` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert7 : Certificate 135 598 891 := .split ⟨88, of_decide_eq_true rfl⟩ cert8 cert9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked7 : Certificate.checkMask projection candidates clauses 604462909807383307354112 0 cert7 = true := by
  exact Certificate.checkMask_split projection candidates clauses 604462909807383307354112 0 310089472731152452032135168 309485009821345068724781056 ⟨88, of_decide_eq_true rfl⟩ cert8 cert9 (by decide +kernel) checked8 checked9
/-- The coverage subtree at node 5; `checked5` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert5 : Certificate 135 598 891 := .split ⟨79, of_decide_eq_true rfl⟩ cert6 cert7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked5 : Certificate.checkMask projection candidates clauses 68720001024 0 cert5 = true := by
  exact Certificate.checkMask_split projection candidates clauses 68720001024 0 604462909807383307354112 604462909807314587353088 ⟨79, of_decide_eq_true rfl⟩ cert6 cert7 (by decide +kernel) checked6 checked7
/-- The coverage subtree at node 3; `checked3` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert3 : Certificate 135 598 891 := .split ⟨36, of_decide_eq_true rfl⟩ cert4 cert5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked3 : Certificate.checkMask projection candidates clauses 524288 0 cert3 = true := by
  exact Certificate.checkMask_split projection candidates clauses 524288 0 68720001024 68719476736 ⟨36, of_decide_eq_true rfl⟩ cert4 cert5 (by decide +kernel) checked4 checked5
/-- The coverage subtree at node 1; `checked1` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert1 : Certificate 135 598 891 := .split ⟨19, of_decide_eq_true rfl⟩ cert2 cert3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked1 : Certificate.checkMask projection candidates clauses 0 0 cert1 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 0 524288 524288 ⟨19, of_decide_eq_true rfl⟩ cert2 cert3 (by decide +kernel) checked2 checked3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem coverage (r : Row 135) (h : ∀ i, Satisfies (clauses i) r) :
    ∃ j, (fun i ↦ r (projection i)) = candidates j :=
  Certificate.coversMask projection candidates clauses cert1 checked1 r h
universe u
open Set Filter Topology Cardinal
-- Coordinate 0: abelian-homeomorphism-group
-- Coordinate 1: admits-topological-group-structure
-- Coordinate 2: alexandrov
-- Coordinate 3: almost-discrete
-- Coordinate 4: anticompact
-- Coordinate 5: arc-connected
-- Coordinate 6: b-space
-- Coordinate 7: baire
-- Coordinate 8: biconnected
-- Coordinate 9: bihomogeneous
-- Coordinate 10: c-space
-- Coordinate 11: cardinality-at-most-2-to-c
-- Coordinate 12: cardinality-at-most-c
-- Coordinate 13: cardinality-c
-- Coordinate 14: cardinality-less-than-c
-- Coordinate 15: closed-discrete-continuum
-- Coordinate 16: coherent
-- Coordinate 17: compact-open-basis
-- Coordinate 18: compact-open-homeo-group
-- Coordinate 19: compact
-- Coordinate 20: complete-linearly-orderable
-- Coordinate 21: completely-metrizable
-- Coordinate 22: completely-normal
-- Coordinate 23: completely-regular
-- Coordinate 24: connected
-- Coordinate 25: contains-beta-nat
-- Coordinate 26: contractible
-- Coordinate 27: core-compact
-- Coordinate 28: corson-compact
-- Coordinate 29: countable-chain-condition
-- Coordinate 30: countable-dense-homogeneous
-- Coordinate 31: countable-dimensional
-- Coordinate 32: countable-extent
-- Coordinate 33: countable-homeomorphism-group
-- Coordinate 34: countable-tightness
-- Coordinate 35: countable
-- Coordinate 36: countably-compact
-- Coordinate 37: countably-metacompact
-- Coordinate 38: countably-paracompact
-- Coordinate 39: d-space
-- Coordinate 40: dim-at-most-one
-- Coordinate 41: discrete
-- Coordinate 42: dyadic
-- Coordinate 43: eberlein-compact
-- Coordinate 44: embeddable-in-real-line
-- Coordinate 45: extremally-disconnected
-- Coordinate 46: f-space
-- Coordinate 47: finite-cantor-bendixson-rank
-- Coordinate 48: finite-dimensional
-- Coordinate 49: finite-homeomorphism-group
-- Coordinate 50: finite
-- Coordinate 51: finitely-many-orbits
-- Coordinate 52: first-countable
-- Coordinate 53: fixed-point-property
-- Coordinate 54: frechet-urysohn
-- Coordinate 55: fully-normal
-- Coordinate 56: fully-t4
-- Coordinate 57: functionally-hausdorff
-- Coordinate 58: has-closed-point
-- Coordinate 59: has-countable-dispersion-set
-- Coordinate 60: has-dispersion-point
-- Coordinate 61: has-isolated-point
-- Coordinate 62: has-nontrivial-convergent-sequence
-- Coordinate 63: hereditarily-connected
-- Coordinate 64: hereditarily-lindelof
-- Coordinate 65: hereditarily-paracompact
-- Coordinate 66: hereditarily-separable
-- Coordinate 67: homeomorphism-fixed-point-property
-- Coordinate 68: homogeneous
-- Coordinate 69: hyperconnected
-- Coordinate 70: indiscrete
-- Coordinate 71: kc-space
-- Coordinate 72: limit-point-compact
-- Coordinate 73: lindelof
-- Coordinate 74: linearly-orderable
-- Coordinate 75: locally-arc-connected
-- Coordinate 76: locally-compact
-- Coordinate 77: locally-connected
-- Coordinate 78: locally-path-connected
-- Coordinate 79: locally-relatively-compact
-- Coordinate 80: metacompact
-- Coordinate 81: metrizable
-- Coordinate 82: noetherian
-- Coordinate 83: normal
-- Coordinate 84: nowhere-locally-compact
-- Coordinate 85: omega-bounded
-- Coordinate 86: open-orbits
-- Coordinate 87: p-space
-- Coordinate 88: paracompact
-- Coordinate 89: path-connected
-- Coordinate 90: perfectly-normal
-- Coordinate 91: pseudocompact
-- Coordinate 92: punctiform
-- Coordinate 93: r0
-- Coordinate 94: radial
-- Coordinate 95: realcompact
-- Coordinate 96: regular
-- Coordinate 97: rigid
-- Coordinate 98: scattered
-- Coordinate 99: scott
-- Coordinate 100: second-category
-- Coordinate 101: second-countable
-- Coordinate 102: semiregular
-- Coordinate 103: separable
-- Coordinate 104: sequential
-- Coordinate 105: sequentially-compact
-- Coordinate 106: sequentially-discrete
-- Coordinate 107: sigma-compact
-- Coordinate 108: sigma-locally-compact
-- Coordinate 109: sigma-locally-finite-base
-- Coordinate 110: sober
-- Coordinate 111: strongly-2-homogeneous
-- Coordinate 112: strongly-connected
-- Coordinate 113: strongly-locally-homogeneous
-- Coordinate 114: submetrizable
-- Coordinate 115: subsingleton
-- Coordinate 116: t-d
-- Coordinate 117: t0
-- Coordinate 118: t1
-- Coordinate 119: t2
-- Coordinate 120: torsion-homeomorphism-group
-- Coordinate 121: totally-disconnected
-- Coordinate 122: totally-path-disconnected
-- Coordinate 123: totally-separated
-- Coordinate 124: ultraconnected
-- Coordinate 125: unique-sequential-limits
-- Coordinate 126: uniquely-homogeneous
-- Coordinate 127: urysohn
-- Coordinate 128: weakly-infinite-dimensional
-- Coordinate 129: weakly-locally-compact
-- Coordinate 130: weight-at-most-c
-- Coordinate 131: well-filtered
-- Coordinate 132: zero-dimensional
-- Coordinate 133: ?nonempty
-- Coordinate 134: ?nontrivial
@[expose] section
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The topological proposition represented by each coordinate of the full Boolean theory. -/
def proposition (X : Type u) [TopologicalSpace X] (i : Fin 135) : Prop := TopologyByExample.Generated.StudyTheory.proposition X i
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The truth values of the full Boolean theory on a topological space. -/
noncomputable def topologyRow (X : Type u) [TopologicalSpace X] : Row 135 := TopologyByExample.Generated.StudyTheory.topologyRow X
end
private theorem satisfies889 (X : Type u) [TopologicalSpace X] (h_amb : CompactSpace X) : Satisfies [(⟨19, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.singleton_true (P := proposition X) (h_amb)
private theorem satisfies890 (X : Type u) [TopologicalSpace X] (h_amb : T2Space X) : Satisfies [(⟨119, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.singleton_true (P := proposition X) (h_amb)
private theorem topology_satisfies_chunk0 (X : Type u) [TopologicalSpace X] (i : Fin 891) (hlo : 0 ≤ i.val) (hhi : i.val < 128) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 64 then if h1 : i.val < 32 then if h2 : i.val < 16 then if h3 : i.val < 8 then if h4 : i.val < 4 then if h5 : i.val < 2 then if h6 : i.val < 1 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨0, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies0 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies1 X) else if h6 : i.val < 3 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies2 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨3, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies3 X) else if h5 : i.val < 6 then if h6 : i.val < 5 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨4, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies4 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨5, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies5 X) else if h6 : i.val < 7 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨6, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies6 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨7, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies7 X) else if h4 : i.val < 12 then if h5 : i.val < 10 then if h6 : i.val < 9 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨8, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies8 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨9, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies9 X) else if h6 : i.val < 11 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨10, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies10 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨11, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies11 X) else if h5 : i.val < 14 then if h6 : i.val < 13 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨12, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies12 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨13, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies13 X) else if h6 : i.val < 15 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨14, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies14 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨15, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies15 X) else if h3 : i.val < 24 then if h4 : i.val < 20 then if h5 : i.val < 18 then if h6 : i.val < 17 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨16, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies16 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨17, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies17 X) else if h6 : i.val < 19 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨18, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies18 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨19, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies19 X) else if h5 : i.val < 22 then if h6 : i.val < 21 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨20, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies20 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨21, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies21 X) else if h6 : i.val < 23 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨22, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies22 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨23, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies23 X) else if h4 : i.val < 28 then if h5 : i.val < 26 then if h6 : i.val < 25 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨24, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies24 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨25, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies25 X) else if h6 : i.val < 27 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨26, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies26 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨27, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies27 X) else if h5 : i.val < 30 then if h6 : i.val < 29 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨28, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies28 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨29, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies29 X) else if h6 : i.val < 31 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨30, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies30 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨31, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies31 X) else if h2 : i.val < 48 then if h3 : i.val < 40 then if h4 : i.val < 36 then if h5 : i.val < 34 then if h6 : i.val < 33 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨32, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies32 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨33, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies33 X) else if h6 : i.val < 35 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨34, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies34 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨35, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies35 X) else if h5 : i.val < 38 then if h6 : i.val < 37 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨36, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies36 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨37, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies37 X) else if h6 : i.val < 39 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨38, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies38 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨39, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies39 X) else if h4 : i.val < 44 then if h5 : i.val < 42 then if h6 : i.val < 41 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨40, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies40 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨41, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies41 X) else if h6 : i.val < 43 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨42, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies42 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨43, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies43 X) else if h5 : i.val < 46 then if h6 : i.val < 45 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨44, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies44 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨45, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies45 X) else if h6 : i.val < 47 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨46, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies46 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨47, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies47 X) else if h3 : i.val < 56 then if h4 : i.val < 52 then if h5 : i.val < 50 then if h6 : i.val < 49 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨48, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies48 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨49, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies49 X) else if h6 : i.val < 51 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨50, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies50 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨51, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies51 X) else if h5 : i.val < 54 then if h6 : i.val < 53 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨52, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies52 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨53, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies53 X) else if h6 : i.val < 55 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨54, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies54 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨55, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies55 X) else if h4 : i.val < 60 then if h5 : i.val < 58 then if h6 : i.val < 57 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨56, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies56 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨57, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies57 X) else if h6 : i.val < 59 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨58, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies58 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨59, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies59 X) else if h5 : i.val < 62 then if h6 : i.val < 61 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨60, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies60 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨61, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies61 X) else if h6 : i.val < 63 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨62, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies62 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨63, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies63 X) else if h1 : i.val < 96 then if h2 : i.val < 80 then if h3 : i.val < 72 then if h4 : i.val < 68 then if h5 : i.val < 66 then if h6 : i.val < 65 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨64, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies64 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨65, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies65 X) else if h6 : i.val < 67 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨66, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies66 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨67, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies67 X) else if h5 : i.val < 70 then if h6 : i.val < 69 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨68, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies68 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨69, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies69 X) else if h6 : i.val < 71 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨70, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies70 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨71, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies71 X) else if h4 : i.val < 76 then if h5 : i.val < 74 then if h6 : i.val < 73 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨72, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies72 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨73, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies73 X) else if h6 : i.val < 75 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨74, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies74 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨75, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies75 X) else if h5 : i.val < 78 then if h6 : i.val < 77 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨76, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies76 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨77, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies77 X) else if h6 : i.val < 79 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨78, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies78 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨79, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies79 X) else if h3 : i.val < 88 then if h4 : i.val < 84 then if h5 : i.val < 82 then if h6 : i.val < 81 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨80, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies80 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨81, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies81 X) else if h6 : i.val < 83 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨82, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies82 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨83, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies83 X) else if h5 : i.val < 86 then if h6 : i.val < 85 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨84, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies84 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨85, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies85 X) else if h6 : i.val < 87 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨86, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies86 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨87, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies87 X) else if h4 : i.val < 92 then if h5 : i.val < 90 then if h6 : i.val < 89 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨88, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies88 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨89, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies89 X) else if h6 : i.val < 91 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨90, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies90 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨91, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies91 X) else if h5 : i.val < 94 then if h6 : i.val < 93 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨92, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies92 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨93, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies93 X) else if h6 : i.val < 95 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨94, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies94 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨95, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies95 X) else if h2 : i.val < 112 then if h3 : i.val < 104 then if h4 : i.val < 100 then if h5 : i.val < 98 then if h6 : i.val < 97 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨96, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies96 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨97, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies97 X) else if h6 : i.val < 99 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨98, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies98 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨99, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies99 X) else if h5 : i.val < 102 then if h6 : i.val < 101 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨100, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies100 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨101, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies101 X) else if h6 : i.val < 103 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨102, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies102 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨103, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies103 X) else if h4 : i.val < 108 then if h5 : i.val < 106 then if h6 : i.val < 105 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨104, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies104 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨105, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies105 X) else if h6 : i.val < 107 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨106, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies106 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨107, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies107 X) else if h5 : i.val < 110 then if h6 : i.val < 109 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨108, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies108 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨109, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies109 X) else if h6 : i.val < 111 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨110, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies110 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨111, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies111 X) else if h3 : i.val < 120 then if h4 : i.val < 116 then if h5 : i.val < 114 then if h6 : i.val < 113 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨112, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies112 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨113, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies113 X) else if h6 : i.val < 115 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨114, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies114 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨115, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies115 X) else if h5 : i.val < 118 then if h6 : i.val < 117 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨116, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies116 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨117, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies117 X) else if h6 : i.val < 119 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨118, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies118 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨119, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies119 X) else if h4 : i.val < 124 then if h5 : i.val < 122 then if h6 : i.val < 121 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨120, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies120 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨121, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies121 X) else if h6 : i.val < 123 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨122, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies122 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨123, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies123 X) else if h5 : i.val < 126 then if h6 : i.val < 125 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨124, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies124 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨125, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies125 X) else if h6 : i.val < 127 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨126, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies126 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨127, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies127 X)
private theorem topology_satisfies_chunk1 (X : Type u) [TopologicalSpace X] (i : Fin 891) (hlo : 128 ≤ i.val) (hhi : i.val < 256) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 192 then if h1 : i.val < 160 then if h2 : i.val < 144 then if h3 : i.val < 136 then if h4 : i.val < 132 then if h5 : i.val < 130 then if h6 : i.val < 129 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨128, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies128 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨129, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies129 X) else if h6 : i.val < 131 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨130, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies130 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨131, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies131 X) else if h5 : i.val < 134 then if h6 : i.val < 133 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨132, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies132 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨133, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies133 X) else if h6 : i.val < 135 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨134, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies134 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨135, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies135 X) else if h4 : i.val < 140 then if h5 : i.val < 138 then if h6 : i.val < 137 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨136, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies136 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨137, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies137 X) else if h6 : i.val < 139 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨138, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies138 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨139, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies139 X) else if h5 : i.val < 142 then if h6 : i.val < 141 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨140, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies140 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨141, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies141 X) else if h6 : i.val < 143 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨142, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies142 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨143, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies143 X) else if h3 : i.val < 152 then if h4 : i.val < 148 then if h5 : i.val < 146 then if h6 : i.val < 145 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨144, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies144 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨145, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies145 X) else if h6 : i.val < 147 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨146, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies146 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨147, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies147 X) else if h5 : i.val < 150 then if h6 : i.val < 149 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨148, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies148 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨149, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies149 X) else if h6 : i.val < 151 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨150, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies150 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨151, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies151 X) else if h4 : i.val < 156 then if h5 : i.val < 154 then if h6 : i.val < 153 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨152, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies152 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨153, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies153 X) else if h6 : i.val < 155 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨154, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies154 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨155, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies155 X) else if h5 : i.val < 158 then if h6 : i.val < 157 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨156, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies156 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨157, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies157 X) else if h6 : i.val < 159 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨158, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies158 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨159, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies159 X) else if h2 : i.val < 176 then if h3 : i.val < 168 then if h4 : i.val < 164 then if h5 : i.val < 162 then if h6 : i.val < 161 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨160, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies160 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨161, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies161 X) else if h6 : i.val < 163 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨162, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies162 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨163, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies163 X) else if h5 : i.val < 166 then if h6 : i.val < 165 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨164, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies164 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨165, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies165 X) else if h6 : i.val < 167 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨166, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies166 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨167, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies167 X) else if h4 : i.val < 172 then if h5 : i.val < 170 then if h6 : i.val < 169 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨168, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies168 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨169, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies169 X) else if h6 : i.val < 171 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨170, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies170 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨171, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies171 X) else if h5 : i.val < 174 then if h6 : i.val < 173 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨172, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies172 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨173, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies173 X) else if h6 : i.val < 175 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨174, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies174 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨175, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies175 X) else if h3 : i.val < 184 then if h4 : i.val < 180 then if h5 : i.val < 178 then if h6 : i.val < 177 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨176, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies176 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨177, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies177 X) else if h6 : i.val < 179 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨178, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies178 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨179, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies179 X) else if h5 : i.val < 182 then if h6 : i.val < 181 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨180, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies180 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨181, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies181 X) else if h6 : i.val < 183 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨182, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies182 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨183, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies183 X) else if h4 : i.val < 188 then if h5 : i.val < 186 then if h6 : i.val < 185 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨184, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies184 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨185, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies185 X) else if h6 : i.val < 187 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨186, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies186 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨187, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies187 X) else if h5 : i.val < 190 then if h6 : i.val < 189 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨188, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies188 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨189, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies189 X) else if h6 : i.val < 191 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨190, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies190 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨191, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies191 X) else if h1 : i.val < 224 then if h2 : i.val < 208 then if h3 : i.val < 200 then if h4 : i.val < 196 then if h5 : i.val < 194 then if h6 : i.val < 193 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨192, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies192 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨193, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies193 X) else if h6 : i.val < 195 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨194, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies194 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨195, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies195 X) else if h5 : i.val < 198 then if h6 : i.val < 197 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨196, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies196 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨197, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies197 X) else if h6 : i.val < 199 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨198, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies198 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨199, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies199 X) else if h4 : i.val < 204 then if h5 : i.val < 202 then if h6 : i.val < 201 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨200, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies200 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨201, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies201 X) else if h6 : i.val < 203 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨202, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies202 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨203, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies203 X) else if h5 : i.val < 206 then if h6 : i.val < 205 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨204, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies204 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨205, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies205 X) else if h6 : i.val < 207 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨206, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies206 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨207, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies207 X) else if h3 : i.val < 216 then if h4 : i.val < 212 then if h5 : i.val < 210 then if h6 : i.val < 209 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨208, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies208 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨209, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies209 X) else if h6 : i.val < 211 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨210, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies210 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨211, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies211 X) else if h5 : i.val < 214 then if h6 : i.val < 213 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨212, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies212 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨213, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies213 X) else if h6 : i.val < 215 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨214, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies214 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨215, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies215 X) else if h4 : i.val < 220 then if h5 : i.val < 218 then if h6 : i.val < 217 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨216, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies216 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨217, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies217 X) else if h6 : i.val < 219 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨218, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies218 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨219, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies219 X) else if h5 : i.val < 222 then if h6 : i.val < 221 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨220, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies220 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨221, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies221 X) else if h6 : i.val < 223 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨222, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies222 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨223, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies223 X) else if h2 : i.val < 240 then if h3 : i.val < 232 then if h4 : i.val < 228 then if h5 : i.val < 226 then if h6 : i.val < 225 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨224, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies224 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨225, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies225 X) else if h6 : i.val < 227 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨226, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies226 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨227, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies227 X) else if h5 : i.val < 230 then if h6 : i.val < 229 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨228, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies228 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨229, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies229 X) else if h6 : i.val < 231 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨230, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies230 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨231, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies231 X) else if h4 : i.val < 236 then if h5 : i.val < 234 then if h6 : i.val < 233 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨232, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies232 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨233, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies233 X) else if h6 : i.val < 235 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨234, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies234 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨235, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies235 X) else if h5 : i.val < 238 then if h6 : i.val < 237 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨236, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies236 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨237, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies237 X) else if h6 : i.val < 239 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨238, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies238 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨239, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies239 X) else if h3 : i.val < 248 then if h4 : i.val < 244 then if h5 : i.val < 242 then if h6 : i.val < 241 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨240, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies240 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨241, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies241 X) else if h6 : i.val < 243 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨242, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies242 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨243, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies243 X) else if h5 : i.val < 246 then if h6 : i.val < 245 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨244, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies244 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨245, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies245 X) else if h6 : i.val < 247 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨246, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies246 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨247, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies247 X) else if h4 : i.val < 252 then if h5 : i.val < 250 then if h6 : i.val < 249 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨248, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies248 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨249, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies249 X) else if h6 : i.val < 251 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨250, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies250 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨251, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies251 X) else if h5 : i.val < 254 then if h6 : i.val < 253 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨252, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies252 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨253, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies253 X) else if h6 : i.val < 255 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨254, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies254 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨255, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies255 X)
private theorem topology_satisfies_chunk2 (X : Type u) [TopologicalSpace X] (i : Fin 891) (hlo : 256 ≤ i.val) (hhi : i.val < 384) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 320 then if h1 : i.val < 288 then if h2 : i.val < 272 then if h3 : i.val < 264 then if h4 : i.val < 260 then if h5 : i.val < 258 then if h6 : i.val < 257 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨256, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies256 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨257, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies257 X) else if h6 : i.val < 259 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨258, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies258 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨259, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies259 X) else if h5 : i.val < 262 then if h6 : i.val < 261 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨260, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies260 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨261, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies261 X) else if h6 : i.val < 263 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨262, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies262 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨263, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies263 X) else if h4 : i.val < 268 then if h5 : i.val < 266 then if h6 : i.val < 265 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨264, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies264 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨265, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies265 X) else if h6 : i.val < 267 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨266, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies266 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨267, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies267 X) else if h5 : i.val < 270 then if h6 : i.val < 269 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨268, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies268 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨269, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies269 X) else if h6 : i.val < 271 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨270, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies270 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨271, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies271 X) else if h3 : i.val < 280 then if h4 : i.val < 276 then if h5 : i.val < 274 then if h6 : i.val < 273 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨272, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies272 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨273, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies273 X) else if h6 : i.val < 275 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨274, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies274 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨275, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies275 X) else if h5 : i.val < 278 then if h6 : i.val < 277 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨276, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies276 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨277, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies277 X) else if h6 : i.val < 279 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨278, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies278 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨279, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies279 X) else if h4 : i.val < 284 then if h5 : i.val < 282 then if h6 : i.val < 281 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨280, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies280 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨281, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies281 X) else if h6 : i.val < 283 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨282, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies282 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨283, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies283 X) else if h5 : i.val < 286 then if h6 : i.val < 285 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨284, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies284 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨285, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies285 X) else if h6 : i.val < 287 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨286, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies286 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨287, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies287 X) else if h2 : i.val < 304 then if h3 : i.val < 296 then if h4 : i.val < 292 then if h5 : i.val < 290 then if h6 : i.val < 289 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨288, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies288 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨289, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies289 X) else if h6 : i.val < 291 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨290, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies290 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨291, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies291 X) else if h5 : i.val < 294 then if h6 : i.val < 293 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨292, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies292 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨293, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies293 X) else if h6 : i.val < 295 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨294, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies294 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨295, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies295 X) else if h4 : i.val < 300 then if h5 : i.val < 298 then if h6 : i.val < 297 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨296, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies296 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨297, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies297 X) else if h6 : i.val < 299 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨298, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies298 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨299, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies299 X) else if h5 : i.val < 302 then if h6 : i.val < 301 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨300, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies300 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨301, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies301 X) else if h6 : i.val < 303 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨302, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies302 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨303, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies303 X) else if h3 : i.val < 312 then if h4 : i.val < 308 then if h5 : i.val < 306 then if h6 : i.val < 305 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨304, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies304 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨305, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies305 X) else if h6 : i.val < 307 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨306, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies306 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨307, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies307 X) else if h5 : i.val < 310 then if h6 : i.val < 309 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨308, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies308 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨309, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies309 X) else if h6 : i.val < 311 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨310, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies310 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨311, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies311 X) else if h4 : i.val < 316 then if h5 : i.val < 314 then if h6 : i.val < 313 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨312, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies312 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨313, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies313 X) else if h6 : i.val < 315 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨314, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies314 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨315, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies315 X) else if h5 : i.val < 318 then if h6 : i.val < 317 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨316, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies316 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨317, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies317 X) else if h6 : i.val < 319 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨318, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies318 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨319, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies319 X) else if h1 : i.val < 352 then if h2 : i.val < 336 then if h3 : i.val < 328 then if h4 : i.val < 324 then if h5 : i.val < 322 then if h6 : i.val < 321 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨320, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies320 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨321, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies321 X) else if h6 : i.val < 323 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨322, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies322 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨323, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies323 X) else if h5 : i.val < 326 then if h6 : i.val < 325 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨324, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies324 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨325, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies325 X) else if h6 : i.val < 327 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨326, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies326 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨327, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies327 X) else if h4 : i.val < 332 then if h5 : i.val < 330 then if h6 : i.val < 329 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨328, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies328 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨329, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies329 X) else if h6 : i.val < 331 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨330, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies330 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨331, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies331 X) else if h5 : i.val < 334 then if h6 : i.val < 333 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨332, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies332 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨333, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies333 X) else if h6 : i.val < 335 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨334, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies334 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨335, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies335 X) else if h3 : i.val < 344 then if h4 : i.val < 340 then if h5 : i.val < 338 then if h6 : i.val < 337 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨336, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies336 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨337, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies337 X) else if h6 : i.val < 339 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨338, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies338 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨339, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies339 X) else if h5 : i.val < 342 then if h6 : i.val < 341 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨340, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies340 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨341, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies341 X) else if h6 : i.val < 343 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨342, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies342 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨343, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies343 X) else if h4 : i.val < 348 then if h5 : i.val < 346 then if h6 : i.val < 345 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨344, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies344 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨345, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies345 X) else if h6 : i.val < 347 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨346, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies346 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨347, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies347 X) else if h5 : i.val < 350 then if h6 : i.val < 349 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨348, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies348 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨349, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies349 X) else if h6 : i.val < 351 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨350, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies350 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨351, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies351 X) else if h2 : i.val < 368 then if h3 : i.val < 360 then if h4 : i.val < 356 then if h5 : i.val < 354 then if h6 : i.val < 353 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨352, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies352 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨353, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies353 X) else if h6 : i.val < 355 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨354, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies354 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨355, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies355 X) else if h5 : i.val < 358 then if h6 : i.val < 357 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨356, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies356 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨357, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies357 X) else if h6 : i.val < 359 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨358, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies358 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨359, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies359 X) else if h4 : i.val < 364 then if h5 : i.val < 362 then if h6 : i.val < 361 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨360, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies360 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨361, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies361 X) else if h6 : i.val < 363 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨362, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies362 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨363, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies363 X) else if h5 : i.val < 366 then if h6 : i.val < 365 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨364, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies364 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨365, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies365 X) else if h6 : i.val < 367 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨366, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies366 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨367, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies367 X) else if h3 : i.val < 376 then if h4 : i.val < 372 then if h5 : i.val < 370 then if h6 : i.val < 369 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨368, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies368 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨369, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies369 X) else if h6 : i.val < 371 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨370, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies370 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨371, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies371 X) else if h5 : i.val < 374 then if h6 : i.val < 373 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨372, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies372 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨373, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies373 X) else if h6 : i.val < 375 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨374, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies374 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨375, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies375 X) else if h4 : i.val < 380 then if h5 : i.val < 378 then if h6 : i.val < 377 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨376, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies376 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨377, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies377 X) else if h6 : i.val < 379 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨378, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies378 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨379, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies379 X) else if h5 : i.val < 382 then if h6 : i.val < 381 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨380, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies380 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨381, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies381 X) else if h6 : i.val < 383 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨382, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies382 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨383, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies383 X)
private theorem topology_satisfies_chunk3 (X : Type u) [TopologicalSpace X] (i : Fin 891) (hlo : 384 ≤ i.val) (hhi : i.val < 512) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 448 then if h1 : i.val < 416 then if h2 : i.val < 400 then if h3 : i.val < 392 then if h4 : i.val < 388 then if h5 : i.val < 386 then if h6 : i.val < 385 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨384, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies384 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨385, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies385 X) else if h6 : i.val < 387 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨386, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies386 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨387, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies387 X) else if h5 : i.val < 390 then if h6 : i.val < 389 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨388, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies388 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨389, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies389 X) else if h6 : i.val < 391 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨390, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies390 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨391, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies391 X) else if h4 : i.val < 396 then if h5 : i.val < 394 then if h6 : i.val < 393 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨392, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies392 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨393, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies393 X) else if h6 : i.val < 395 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨394, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies394 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨395, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies395 X) else if h5 : i.val < 398 then if h6 : i.val < 397 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨396, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies396 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨397, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies397 X) else if h6 : i.val < 399 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨398, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies398 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨399, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies399 X) else if h3 : i.val < 408 then if h4 : i.val < 404 then if h5 : i.val < 402 then if h6 : i.val < 401 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨400, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies400 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨401, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies401 X) else if h6 : i.val < 403 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨402, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies402 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨403, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies403 X) else if h5 : i.val < 406 then if h6 : i.val < 405 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨404, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies404 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨405, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies405 X) else if h6 : i.val < 407 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨406, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies406 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨407, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies407 X) else if h4 : i.val < 412 then if h5 : i.val < 410 then if h6 : i.val < 409 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨408, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies408 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨409, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies409 X) else if h6 : i.val < 411 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨410, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies410 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨411, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies411 X) else if h5 : i.val < 414 then if h6 : i.val < 413 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨412, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies412 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨413, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies413 X) else if h6 : i.val < 415 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨414, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies414 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨415, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies415 X) else if h2 : i.val < 432 then if h3 : i.val < 424 then if h4 : i.val < 420 then if h5 : i.val < 418 then if h6 : i.val < 417 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨416, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies416 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨417, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies417 X) else if h6 : i.val < 419 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨418, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies418 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨419, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies419 X) else if h5 : i.val < 422 then if h6 : i.val < 421 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨420, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies420 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨421, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies421 X) else if h6 : i.val < 423 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨422, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies422 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨423, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies423 X) else if h4 : i.val < 428 then if h5 : i.val < 426 then if h6 : i.val < 425 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨424, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies424 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨425, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies425 X) else if h6 : i.val < 427 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨426, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies426 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨427, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies427 X) else if h5 : i.val < 430 then if h6 : i.val < 429 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨428, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies428 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨429, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies429 X) else if h6 : i.val < 431 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨430, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies430 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨431, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies431 X) else if h3 : i.val < 440 then if h4 : i.val < 436 then if h5 : i.val < 434 then if h6 : i.val < 433 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨432, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies432 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨433, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies433 X) else if h6 : i.val < 435 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨434, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies434 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨435, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies435 X) else if h5 : i.val < 438 then if h6 : i.val < 437 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨436, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies436 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨437, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies437 X) else if h6 : i.val < 439 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨438, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies438 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨439, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies439 X) else if h4 : i.val < 444 then if h5 : i.val < 442 then if h6 : i.val < 441 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨440, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies440 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨441, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies441 X) else if h6 : i.val < 443 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨442, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies442 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨443, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies443 X) else if h5 : i.val < 446 then if h6 : i.val < 445 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨444, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies444 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨445, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies445 X) else if h6 : i.val < 447 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨446, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies446 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨447, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies447 X) else if h1 : i.val < 480 then if h2 : i.val < 464 then if h3 : i.val < 456 then if h4 : i.val < 452 then if h5 : i.val < 450 then if h6 : i.val < 449 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨448, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies448 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨449, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies449 X) else if h6 : i.val < 451 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨450, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies450 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨451, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies451 X) else if h5 : i.val < 454 then if h6 : i.val < 453 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨452, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies452 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨453, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies453 X) else if h6 : i.val < 455 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨454, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies454 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨455, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies455 X) else if h4 : i.val < 460 then if h5 : i.val < 458 then if h6 : i.val < 457 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨456, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies456 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨457, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies457 X) else if h6 : i.val < 459 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨458, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies458 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨459, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies459 X) else if h5 : i.val < 462 then if h6 : i.val < 461 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨460, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies460 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨461, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies461 X) else if h6 : i.val < 463 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨462, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies462 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨463, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies463 X) else if h3 : i.val < 472 then if h4 : i.val < 468 then if h5 : i.val < 466 then if h6 : i.val < 465 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨464, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies464 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨465, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies465 X) else if h6 : i.val < 467 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨466, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies466 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨467, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies467 X) else if h5 : i.val < 470 then if h6 : i.val < 469 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨468, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies468 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨469, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies469 X) else if h6 : i.val < 471 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨470, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies470 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨471, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies471 X) else if h4 : i.val < 476 then if h5 : i.val < 474 then if h6 : i.val < 473 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨472, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies472 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨473, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies473 X) else if h6 : i.val < 475 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨474, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies474 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨475, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies475 X) else if h5 : i.val < 478 then if h6 : i.val < 477 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨476, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies476 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨477, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies477 X) else if h6 : i.val < 479 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨478, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies478 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨479, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies479 X) else if h2 : i.val < 496 then if h3 : i.val < 488 then if h4 : i.val < 484 then if h5 : i.val < 482 then if h6 : i.val < 481 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨480, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies480 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨481, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies481 X) else if h6 : i.val < 483 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨482, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies482 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨483, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies483 X) else if h5 : i.val < 486 then if h6 : i.val < 485 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨484, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies484 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨485, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies485 X) else if h6 : i.val < 487 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨486, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies486 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨487, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies487 X) else if h4 : i.val < 492 then if h5 : i.val < 490 then if h6 : i.val < 489 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨488, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies488 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨489, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies489 X) else if h6 : i.val < 491 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨490, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies490 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨491, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies491 X) else if h5 : i.val < 494 then if h6 : i.val < 493 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨492, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies492 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨493, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies493 X) else if h6 : i.val < 495 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨494, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies494 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨495, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies495 X) else if h3 : i.val < 504 then if h4 : i.val < 500 then if h5 : i.val < 498 then if h6 : i.val < 497 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨496, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies496 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨497, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies497 X) else if h6 : i.val < 499 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨498, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies498 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨499, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies499 X) else if h5 : i.val < 502 then if h6 : i.val < 501 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨500, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies500 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨501, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies501 X) else if h6 : i.val < 503 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨502, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies502 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨503, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies503 X) else if h4 : i.val < 508 then if h5 : i.val < 506 then if h6 : i.val < 505 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨504, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies504 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨505, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies505 X) else if h6 : i.val < 507 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨506, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies506 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨507, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies507 X) else if h5 : i.val < 510 then if h6 : i.val < 509 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨508, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies508 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨509, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies509 X) else if h6 : i.val < 511 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨510, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies510 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨511, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies511 X)
private theorem topology_satisfies_chunk4 (X : Type u) [TopologicalSpace X] (i : Fin 891) (hlo : 512 ≤ i.val) (hhi : i.val < 640) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 576 then if h1 : i.val < 544 then if h2 : i.val < 528 then if h3 : i.val < 520 then if h4 : i.val < 516 then if h5 : i.val < 514 then if h6 : i.val < 513 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨512, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies512 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨513, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies513 X) else if h6 : i.val < 515 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨514, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies514 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨515, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies515 X) else if h5 : i.val < 518 then if h6 : i.val < 517 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨516, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies516 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨517, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies517 X) else if h6 : i.val < 519 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨518, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies518 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨519, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies519 X) else if h4 : i.val < 524 then if h5 : i.val < 522 then if h6 : i.val < 521 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨520, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies520 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨521, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies521 X) else if h6 : i.val < 523 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨522, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies522 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨523, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies523 X) else if h5 : i.val < 526 then if h6 : i.val < 525 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨524, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies524 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨525, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies525 X) else if h6 : i.val < 527 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨526, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies526 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨527, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies527 X) else if h3 : i.val < 536 then if h4 : i.val < 532 then if h5 : i.val < 530 then if h6 : i.val < 529 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨528, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies528 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨529, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies529 X) else if h6 : i.val < 531 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨530, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies530 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨531, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies531 X) else if h5 : i.val < 534 then if h6 : i.val < 533 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨532, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies532 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨533, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies533 X) else if h6 : i.val < 535 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨534, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies534 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨535, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies535 X) else if h4 : i.val < 540 then if h5 : i.val < 538 then if h6 : i.val < 537 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨536, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies536 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨537, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies537 X) else if h6 : i.val < 539 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨538, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies538 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨539, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies539 X) else if h5 : i.val < 542 then if h6 : i.val < 541 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨540, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies540 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨541, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies541 X) else if h6 : i.val < 543 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨542, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies542 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨543, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies543 X) else if h2 : i.val < 560 then if h3 : i.val < 552 then if h4 : i.val < 548 then if h5 : i.val < 546 then if h6 : i.val < 545 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨544, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies544 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨545, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies545 X) else if h6 : i.val < 547 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨546, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies546 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨547, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies547 X) else if h5 : i.val < 550 then if h6 : i.val < 549 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨548, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies548 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨549, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies549 X) else if h6 : i.val < 551 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨550, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies550 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨551, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies551 X) else if h4 : i.val < 556 then if h5 : i.val < 554 then if h6 : i.val < 553 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨552, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies552 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨553, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies553 X) else if h6 : i.val < 555 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨554, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies554 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨555, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies555 X) else if h5 : i.val < 558 then if h6 : i.val < 557 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨556, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies556 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨557, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies557 X) else if h6 : i.val < 559 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨558, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies558 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨559, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies559 X) else if h3 : i.val < 568 then if h4 : i.val < 564 then if h5 : i.val < 562 then if h6 : i.val < 561 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨560, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies560 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨561, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies561 X) else if h6 : i.val < 563 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨562, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies562 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨563, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies563 X) else if h5 : i.val < 566 then if h6 : i.val < 565 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨564, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies564 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨565, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies565 X) else if h6 : i.val < 567 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨566, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies566 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨567, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies567 X) else if h4 : i.val < 572 then if h5 : i.val < 570 then if h6 : i.val < 569 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨568, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies568 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨569, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies569 X) else if h6 : i.val < 571 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨570, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies570 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨571, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies571 X) else if h5 : i.val < 574 then if h6 : i.val < 573 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨572, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies572 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨573, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies573 X) else if h6 : i.val < 575 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨574, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies574 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨575, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies575 X) else if h1 : i.val < 608 then if h2 : i.val < 592 then if h3 : i.val < 584 then if h4 : i.val < 580 then if h5 : i.val < 578 then if h6 : i.val < 577 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨576, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies576 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨577, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies577 X) else if h6 : i.val < 579 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨578, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies578 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨579, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies579 X) else if h5 : i.val < 582 then if h6 : i.val < 581 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨580, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies580 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨581, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies581 X) else if h6 : i.val < 583 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨582, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies582 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨583, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies583 X) else if h4 : i.val < 588 then if h5 : i.val < 586 then if h6 : i.val < 585 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨584, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies584 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨585, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies585 X) else if h6 : i.val < 587 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨586, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies586 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨587, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies587 X) else if h5 : i.val < 590 then if h6 : i.val < 589 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨588, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies588 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨589, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies589 X) else if h6 : i.val < 591 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨590, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies590 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨591, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies591 X) else if h3 : i.val < 600 then if h4 : i.val < 596 then if h5 : i.val < 594 then if h6 : i.val < 593 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨592, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies592 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨593, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies593 X) else if h6 : i.val < 595 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨594, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies594 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨595, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies595 X) else if h5 : i.val < 598 then if h6 : i.val < 597 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨596, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies596 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨597, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies597 X) else if h6 : i.val < 599 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨598, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies598 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨599, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies599 X) else if h4 : i.val < 604 then if h5 : i.val < 602 then if h6 : i.val < 601 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨600, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies600 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨601, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies601 X) else if h6 : i.val < 603 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨602, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies602 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨603, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies603 X) else if h5 : i.val < 606 then if h6 : i.val < 605 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨604, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies604 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨605, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies605 X) else if h6 : i.val < 607 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨606, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies606 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨607, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies607 X) else if h2 : i.val < 624 then if h3 : i.val < 616 then if h4 : i.val < 612 then if h5 : i.val < 610 then if h6 : i.val < 609 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨608, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies608 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨609, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies609 X) else if h6 : i.val < 611 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨610, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies610 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨611, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies611 X) else if h5 : i.val < 614 then if h6 : i.val < 613 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨612, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies612 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨613, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies613 X) else if h6 : i.val < 615 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨614, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies614 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨615, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies615 X) else if h4 : i.val < 620 then if h5 : i.val < 618 then if h6 : i.val < 617 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨616, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies616 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨617, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies617 X) else if h6 : i.val < 619 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨618, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies618 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨619, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies619 X) else if h5 : i.val < 622 then if h6 : i.val < 621 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨620, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies620 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨621, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies621 X) else if h6 : i.val < 623 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨622, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies622 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨623, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies623 X) else if h3 : i.val < 632 then if h4 : i.val < 628 then if h5 : i.val < 626 then if h6 : i.val < 625 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨624, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies624 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨625, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies625 X) else if h6 : i.val < 627 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨626, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies626 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨627, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies627 X) else if h5 : i.val < 630 then if h6 : i.val < 629 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨628, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies628 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨629, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies629 X) else if h6 : i.val < 631 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨630, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies630 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨631, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies631 X) else if h4 : i.val < 636 then if h5 : i.val < 634 then if h6 : i.val < 633 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨632, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies632 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨633, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies633 X) else if h6 : i.val < 635 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨634, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies634 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨635, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies635 X) else if h5 : i.val < 638 then if h6 : i.val < 637 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨636, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies636 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨637, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies637 X) else if h6 : i.val < 639 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨638, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies638 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨639, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies639 X)
private theorem topology_satisfies_chunk5 (X : Type u) [TopologicalSpace X] (i : Fin 891) (hlo : 640 ≤ i.val) (hhi : i.val < 768) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 704 then if h1 : i.val < 672 then if h2 : i.val < 656 then if h3 : i.val < 648 then if h4 : i.val < 644 then if h5 : i.val < 642 then if h6 : i.val < 641 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨640, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies640 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨641, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies641 X) else if h6 : i.val < 643 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨642, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies642 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨643, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies643 X) else if h5 : i.val < 646 then if h6 : i.val < 645 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨644, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies644 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨645, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies645 X) else if h6 : i.val < 647 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨646, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies646 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨647, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies647 X) else if h4 : i.val < 652 then if h5 : i.val < 650 then if h6 : i.val < 649 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨648, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies648 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨649, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies649 X) else if h6 : i.val < 651 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨650, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies650 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨651, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies651 X) else if h5 : i.val < 654 then if h6 : i.val < 653 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨652, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies652 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨653, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies653 X) else if h6 : i.val < 655 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨654, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies654 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨655, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies655 X) else if h3 : i.val < 664 then if h4 : i.val < 660 then if h5 : i.val < 658 then if h6 : i.val < 657 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨656, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies656 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨657, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies657 X) else if h6 : i.val < 659 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨658, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies658 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨659, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies659 X) else if h5 : i.val < 662 then if h6 : i.val < 661 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨660, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies660 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨661, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies661 X) else if h6 : i.val < 663 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨662, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies662 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨663, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies663 X) else if h4 : i.val < 668 then if h5 : i.val < 666 then if h6 : i.val < 665 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨664, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies664 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨665, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies665 X) else if h6 : i.val < 667 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨666, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies666 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨667, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies667 X) else if h5 : i.val < 670 then if h6 : i.val < 669 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨668, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies668 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨669, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies669 X) else if h6 : i.val < 671 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨670, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies670 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨671, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies671 X) else if h2 : i.val < 688 then if h3 : i.val < 680 then if h4 : i.val < 676 then if h5 : i.val < 674 then if h6 : i.val < 673 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨672, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies672 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨673, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies673 X) else if h6 : i.val < 675 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨674, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies674 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨675, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies675 X) else if h5 : i.val < 678 then if h6 : i.val < 677 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨676, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies676 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨677, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies677 X) else if h6 : i.val < 679 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨678, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies678 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨679, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies679 X) else if h4 : i.val < 684 then if h5 : i.val < 682 then if h6 : i.val < 681 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨680, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies680 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨681, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies681 X) else if h6 : i.val < 683 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨682, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies682 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨683, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies683 X) else if h5 : i.val < 686 then if h6 : i.val < 685 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨684, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies684 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨685, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies685 X) else if h6 : i.val < 687 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨686, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies686 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨687, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies687 X) else if h3 : i.val < 696 then if h4 : i.val < 692 then if h5 : i.val < 690 then if h6 : i.val < 689 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨688, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies688 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨689, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies689 X) else if h6 : i.val < 691 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨690, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies690 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨691, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies691 X) else if h5 : i.val < 694 then if h6 : i.val < 693 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨692, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies692 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨693, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies693 X) else if h6 : i.val < 695 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨694, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies694 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨695, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies695 X) else if h4 : i.val < 700 then if h5 : i.val < 698 then if h6 : i.val < 697 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨696, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies696 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨697, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies697 X) else if h6 : i.val < 699 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨698, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies698 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨699, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies699 X) else if h5 : i.val < 702 then if h6 : i.val < 701 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨700, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies700 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨701, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies701 X) else if h6 : i.val < 703 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨702, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies702 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨703, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies703 X) else if h1 : i.val < 736 then if h2 : i.val < 720 then if h3 : i.val < 712 then if h4 : i.val < 708 then if h5 : i.val < 706 then if h6 : i.val < 705 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨704, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies704 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨705, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies705 X) else if h6 : i.val < 707 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨706, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies706 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨707, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies707 X) else if h5 : i.val < 710 then if h6 : i.val < 709 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨708, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies708 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨709, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies709 X) else if h6 : i.val < 711 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨710, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies710 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨711, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies711 X) else if h4 : i.val < 716 then if h5 : i.val < 714 then if h6 : i.val < 713 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨712, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies712 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨713, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies713 X) else if h6 : i.val < 715 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨714, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies714 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨715, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies715 X) else if h5 : i.val < 718 then if h6 : i.val < 717 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨716, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies716 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨717, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies717 X) else if h6 : i.val < 719 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨718, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies718 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨719, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies719 X) else if h3 : i.val < 728 then if h4 : i.val < 724 then if h5 : i.val < 722 then if h6 : i.val < 721 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨720, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies720 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨721, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies721 X) else if h6 : i.val < 723 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨722, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies722 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨723, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies723 X) else if h5 : i.val < 726 then if h6 : i.val < 725 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨724, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies724 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨725, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies725 X) else if h6 : i.val < 727 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨726, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies726 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨727, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies727 X) else if h4 : i.val < 732 then if h5 : i.val < 730 then if h6 : i.val < 729 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨728, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies728 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨729, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies729 X) else if h6 : i.val < 731 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨730, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies730 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨731, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies731 X) else if h5 : i.val < 734 then if h6 : i.val < 733 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨732, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies732 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨733, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies733 X) else if h6 : i.val < 735 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨734, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies734 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨735, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies735 X) else if h2 : i.val < 752 then if h3 : i.val < 744 then if h4 : i.val < 740 then if h5 : i.val < 738 then if h6 : i.val < 737 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨736, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies736 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨737, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies737 X) else if h6 : i.val < 739 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨738, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies738 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨739, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies739 X) else if h5 : i.val < 742 then if h6 : i.val < 741 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨740, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies740 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨741, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies741 X) else if h6 : i.val < 743 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨742, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies742 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨743, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies743 X) else if h4 : i.val < 748 then if h5 : i.val < 746 then if h6 : i.val < 745 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨744, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies744 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨745, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies745 X) else if h6 : i.val < 747 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨746, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies746 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨747, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies747 X) else if h5 : i.val < 750 then if h6 : i.val < 749 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨748, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies748 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨749, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies749 X) else if h6 : i.val < 751 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨750, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies750 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨751, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies751 X) else if h3 : i.val < 760 then if h4 : i.val < 756 then if h5 : i.val < 754 then if h6 : i.val < 753 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨752, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies752 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨753, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies753 X) else if h6 : i.val < 755 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨754, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies754 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨755, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies755 X) else if h5 : i.val < 758 then if h6 : i.val < 757 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨756, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies756 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨757, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies757 X) else if h6 : i.val < 759 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨758, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies758 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨759, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies759 X) else if h4 : i.val < 764 then if h5 : i.val < 762 then if h6 : i.val < 761 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨760, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies760 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨761, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies761 X) else if h6 : i.val < 763 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨762, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies762 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨763, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies763 X) else if h5 : i.val < 766 then if h6 : i.val < 765 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨764, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies764 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨765, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies765 X) else if h6 : i.val < 767 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨766, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies766 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨767, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies767 X)
private theorem topology_satisfies_chunk6 (X : Type u) [TopologicalSpace X] (h_amb_0 : CompactSpace X) (h_amb_1 : T2Space X) (i : Fin 891) (hlo : 768 ≤ i.val) (hhi : i.val < 891) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 829 then if h1 : i.val < 798 then if h2 : i.val < 783 then if h3 : i.val < 775 then if h4 : i.val < 771 then if h5 : i.val < 769 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) hlo) : i = ⟨768, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies768 X) else if h6 : i.val < 770 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨769, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies769 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨770, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies770 X) else if h5 : i.val < 773 then if h6 : i.val < 772 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨771, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies771 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨772, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies772 X) else if h6 : i.val < 774 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨773, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies773 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨774, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies774 X) else if h4 : i.val < 779 then if h5 : i.val < 777 then if h6 : i.val < 776 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨775, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies775 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨776, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies776 X) else if h6 : i.val < 778 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨777, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies777 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨778, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies778 X) else if h5 : i.val < 781 then if h6 : i.val < 780 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨779, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies779 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨780, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies780 X) else if h6 : i.val < 782 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨781, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies781 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨782, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies782 X) else if h3 : i.val < 790 then if h4 : i.val < 786 then if h5 : i.val < 784 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨783, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies783 X) else if h6 : i.val < 785 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨784, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies784 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨785, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies785 X) else if h5 : i.val < 788 then if h6 : i.val < 787 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨786, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies786 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨787, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies787 X) else if h6 : i.val < 789 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨788, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies788 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨789, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies789 X) else if h4 : i.val < 794 then if h5 : i.val < 792 then if h6 : i.val < 791 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨790, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies790 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨791, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies791 X) else if h6 : i.val < 793 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨792, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies792 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨793, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies793 X) else if h5 : i.val < 796 then if h6 : i.val < 795 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨794, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies794 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨795, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies795 X) else if h6 : i.val < 797 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨796, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies796 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨797, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies797 X) else if h2 : i.val < 813 then if h3 : i.val < 805 then if h4 : i.val < 801 then if h5 : i.val < 799 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h1)) : i = ⟨798, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies798 X) else if h6 : i.val < 800 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨799, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies799 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨800, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies800 X) else if h5 : i.val < 803 then if h6 : i.val < 802 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨801, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies801 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨802, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies802 X) else if h6 : i.val < 804 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨803, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies803 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨804, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies804 X) else if h4 : i.val < 809 then if h5 : i.val < 807 then if h6 : i.val < 806 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨805, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies805 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨806, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies806 X) else if h6 : i.val < 808 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨807, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies807 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨808, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies808 X) else if h5 : i.val < 811 then if h6 : i.val < 810 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨809, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies809 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨810, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies810 X) else if h6 : i.val < 812 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨811, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies811 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨812, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies812 X) else if h3 : i.val < 821 then if h4 : i.val < 817 then if h5 : i.val < 815 then if h6 : i.val < 814 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨813, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies813 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨814, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies814 X) else if h6 : i.val < 816 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨815, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies815 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨816, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies816 X) else if h5 : i.val < 819 then if h6 : i.val < 818 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨817, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies817 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨818, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies818 X) else if h6 : i.val < 820 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨819, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies819 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨820, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies820 X) else if h4 : i.val < 825 then if h5 : i.val < 823 then if h6 : i.val < 822 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨821, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies821 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨822, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies822 X) else if h6 : i.val < 824 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨823, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies823 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨824, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies824 X) else if h5 : i.val < 827 then if h6 : i.val < 826 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨825, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies825 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨826, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies826 X) else if h6 : i.val < 828 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨827, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies827 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨828, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies828 X) else if h1 : i.val < 860 then if h2 : i.val < 844 then if h3 : i.val < 836 then if h4 : i.val < 832 then if h5 : i.val < 830 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h0)) : i = ⟨829, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies829 X) else if h6 : i.val < 831 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨830, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies830 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨831, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies831 X) else if h5 : i.val < 834 then if h6 : i.val < 833 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨832, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies832 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨833, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies833 X) else if h6 : i.val < 835 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨834, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies834 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨835, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies835 X) else if h4 : i.val < 840 then if h5 : i.val < 838 then if h6 : i.val < 837 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨836, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies836 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨837, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies837 X) else if h6 : i.val < 839 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨838, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies838 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨839, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies839 X) else if h5 : i.val < 842 then if h6 : i.val < 841 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨840, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies840 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨841, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies841 X) else if h6 : i.val < 843 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨842, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies842 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨843, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies843 X) else if h3 : i.val < 852 then if h4 : i.val < 848 then if h5 : i.val < 846 then if h6 : i.val < 845 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨844, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies844 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨845, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies845 X) else if h6 : i.val < 847 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨846, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies846 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨847, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies847 X) else if h5 : i.val < 850 then if h6 : i.val < 849 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨848, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies848 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨849, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies849 X) else if h6 : i.val < 851 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨850, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies850 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨851, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies851 X) else if h4 : i.val < 856 then if h5 : i.val < 854 then if h6 : i.val < 853 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨852, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies852 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨853, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies853 X) else if h6 : i.val < 855 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨854, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies854 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨855, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies855 X) else if h5 : i.val < 858 then if h6 : i.val < 857 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨856, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies856 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨857, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies857 X) else if h6 : i.val < 859 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨858, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies858 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨859, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies859 X) else if h2 : i.val < 875 then if h3 : i.val < 867 then if h4 : i.val < 863 then if h5 : i.val < 861 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h1)) : i = ⟨860, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies860 X) else if h6 : i.val < 862 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨861, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies861 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨862, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies862 X) else if h5 : i.val < 865 then if h6 : i.val < 864 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨863, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies863 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨864, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies864 X) else if h6 : i.val < 866 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨865, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies865 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨866, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies866 X) else if h4 : i.val < 871 then if h5 : i.val < 869 then if h6 : i.val < 868 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨867, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies867 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨868, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies868 X) else if h6 : i.val < 870 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨869, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies869 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨870, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies870 X) else if h5 : i.val < 873 then if h6 : i.val < 872 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨871, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies871 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨872, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies872 X) else if h6 : i.val < 874 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨873, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies873 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨874, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies874 X) else if h3 : i.val < 883 then if h4 : i.val < 879 then if h5 : i.val < 877 then if h6 : i.val < 876 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨875, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies875 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨876, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies876 X) else if h6 : i.val < 878 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨877, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies877 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨878, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies878 X) else if h5 : i.val < 881 then if h6 : i.val < 880 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨879, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies879 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨880, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies880 X) else if h6 : i.val < 882 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨881, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies881 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨882, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies882 X) else if h4 : i.val < 887 then if h5 : i.val < 885 then if h6 : i.val < 884 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨883, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies883 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨884, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies884 X) else if h6 : i.val < 886 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨885, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies885 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨886, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies886 X) else if h5 : i.val < 889 then if h6 : i.val < 888 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨887, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies887 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨888, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies888 X) else if h6 : i.val < 890 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨889, of_decide_eq_true rfl⟩).symm (satisfies889 X h_amb_0) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨890, of_decide_eq_true rfl⟩).symm (satisfies890 X h_amb_1)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem topology_satisfies (X : Type u) [TopologicalSpace X] (h_amb_0 : CompactSpace X) (h_amb_1 : T2Space X) : ∀ i, Satisfies (clauses i) (topologyRow X) := fun i ↦
  if h0 : i.val < 384 then if h1 : i.val < 128 then topology_satisfies_chunk0 X i (Nat.zero_le _) h1 else if h2 : i.val < 256 then topology_satisfies_chunk1 X i (Nat.not_lt.mp h1) h2 else topology_satisfies_chunk2 X i (Nat.not_lt.mp h2) h0 else if h1 : i.val < 640 then if h2 : i.val < 512 then topology_satisfies_chunk3 X i (Nat.not_lt.mp h0) h2 else topology_satisfies_chunk4 X i (Nat.not_lt.mp h2) h1 else if h2 : i.val < 768 then topology_satisfies_chunk5 X i (Nat.not_lt.mp h1) h2 else topology_satisfies_chunk6 X h_amb_0 h_amb_1 i (Nat.not_lt.mp h2) i.isLt
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem topology_coverage (X : Type u) [TopologicalSpace X] (h_amb_0 : CompactSpace X) (h_amb_1 : T2Space X) : ∃ j, (fun i ↦ topologyRow X (projection i)) = candidates j :=
  coverage (topologyRow X) (topology_satisfies X h_amb_0 h_amb_1)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
assert_standard_axioms topology_coverage
end TopologyByExample.Slices.CompactHausdorff.Candidates
