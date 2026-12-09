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
namespace TopologyByExample.Slices.ConnectednessSeparationCovering.Candidates
@[expose] section
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 0 of `rowValue` covering candidate indices `0` to `127`. -/
def rowValueChunk0 (i : Fin 1467) : Nat := (if i.val < 64 then (if i.val < 32 then (if i.val < 16 then (if i.val < 8 then (if i.val < 4 then (if i.val < 2 then (if i.val < 1 then 0 else 134217728) else (if i.val < 3 then 671088640 else 939524096)) else (if i.val < 6 then (if i.val < 5 then 8192 else 134225920) else (if i.val < 7 then 671096832 else 939532288))) else (if i.val < 12 then (if i.val < 10 then (if i.val < 9 then 24576 else 134242304) else (if i.val < 11 then 671113216 else 939548672)) else (if i.val < 14 then (if i.val < 13 then 57344 else 134275072) else (if i.val < 15 then 671145984 else 939581440)))) else (if i.val < 24 then (if i.val < 20 then (if i.val < 18 then (if i.val < 17 then 1024 else 134218752) else (if i.val < 19 then 671089664 else 939525120)) else (if i.val < 22 then (if i.val < 21 then 263168 else 134480896) else (if i.val < 23 then 671351808 else 939787264))) else (if i.val < 28 then (if i.val < 26 then (if i.val < 25 then 9216 else 134226944) else (if i.val < 27 then 671097856 else 939533312)) else (if i.val < 30 then (if i.val < 29 then 271360 else 134489088) else (if i.val < 31 then 671360000 else 939795456))))) else (if i.val < 48 then (if i.val < 40 then (if i.val < 36 then (if i.val < 34 then (if i.val < 33 then 3072 else 134220800) else (if i.val < 35 then 671091712 else 939527168)) else (if i.val < 38 then (if i.val < 37 then 265216 else 134482944) else (if i.val < 39 then 671353856 else 939789312))) else (if i.val < 44 then (if i.val < 42 then (if i.val < 41 then 11264 else 134228992) else (if i.val < 43 then 671099904 else 939535360)) else (if i.val < 46 then (if i.val < 45 then 273408 else 134491136) else (if i.val < 47 then 671362048 else 939797504)))) else (if i.val < 56 then (if i.val < 52 then (if i.val < 50 then (if i.val < 49 then 27648 else 134245376) else (if i.val < 51 then 671116288 else 939551744)) else (if i.val < 54 then (if i.val < 53 then 289792 else 134507520) else (if i.val < 55 then 671378432 else 939813888))) else (if i.val < 60 then (if i.val < 58 then (if i.val < 57 then 60416 else 134278144) else (if i.val < 59 then 671149056 else 939584512)) else (if i.val < 62 then (if i.val < 61 then 322560 else 134540288) else (if i.val < 63 then 671411200 else 939846656)))))) else (if i.val < 96 then (if i.val < 80 then (if i.val < 72 then (if i.val < 68 then (if i.val < 66 then (if i.val < 65 then 7168 else 134224896) else (if i.val < 67 then 671095808 else 939531264)) else (if i.val < 70 then (if i.val < 69 then 269312 else 134487040) else (if i.val < 71 then 671357952 else 939793408))) else (if i.val < 76 then (if i.val < 74 then (if i.val < 73 then 15360 else 134233088) else (if i.val < 75 then 671104000 else 939539456)) else (if i.val < 78 then (if i.val < 77 then 277504 else 134495232) else (if i.val < 79 then 671366144 else 939801600)))) else (if i.val < 88 then (if i.val < 84 then (if i.val < 82 then (if i.val < 81 then 31744 else 134249472) else (if i.val < 83 then 671120384 else 939555840)) else (if i.val < 86 then (if i.val < 85 then 293888 else 134511616) else (if i.val < 87 then 671382528 else 939817984))) else (if i.val < 92 then (if i.val < 90 then (if i.val < 89 then 64512 else 134282240) else (if i.val < 91 then 671153152 else 939588608)) else (if i.val < 94 then (if i.val < 93 then 326656 else 134544384) else (if i.val < 95 then 671415296 else 939850752))))) else (if i.val < 112 then (if i.val < 104 then (if i.val < 100 then (if i.val < 98 then (if i.val < 97 then 128 else 134217856) else (if i.val < 99 then 671088768 else 939524224)) else (if i.val < 102 then (if i.val < 101 then 8320 else 134226048) else (if i.val < 103 then 671096960 else 939532416))) else (if i.val < 108 then (if i.val < 106 then (if i.val < 105 then 24704 else 134242432) else (if i.val < 107 then 671113344 else 939548800)) else (if i.val < 110 then (if i.val < 109 then 57472 else 134275200) else (if i.val < 111 then 671146112 else 939581568)))) else (if i.val < 120 then (if i.val < 116 then (if i.val < 114 then (if i.val < 113 then 1152 else 134218880) else (if i.val < 115 then 671089792 else 939525248)) else (if i.val < 118 then (if i.val < 117 then 9344 else 134227072) else (if i.val < 119 then 671097984 else 939533440))) else (if i.val < 124 then (if i.val < 122 then (if i.val < 121 then 3200 else 134220928) else (if i.val < 123 then 671091840 else 939527296)) else (if i.val < 126 then (if i.val < 125 then 265344 else 134483072) else (if i.val < 127 then 939789440 else 11392)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 1 of `rowValue` covering candidate indices `128` to `255`. -/
def rowValueChunk1 (i : Fin 1467) : Nat := (if i.val < 192 then (if i.val < 160 then (if i.val < 144 then (if i.val < 136 then (if i.val < 132 then (if i.val < 130 then (if i.val < 129 then 134229120 else 671100032) else (if i.val < 131 then 939535488 else 273536)) else (if i.val < 134 then (if i.val < 133 then 134491264 else 939797632) else (if i.val < 135 then 27776 else 134245504))) else (if i.val < 140 then (if i.val < 138 then (if i.val < 137 then 671116416 else 939551872) else (if i.val < 139 then 289920 else 134507648)) else (if i.val < 142 then (if i.val < 141 then 939814016 else 7296) else (if i.val < 143 then 134225024 else 671095936)))) else (if i.val < 152 then (if i.val < 148 then (if i.val < 146 then (if i.val < 145 then 939531392 else 269440) else (if i.val < 147 then 134487168 else 939793536)) else (if i.val < 150 then (if i.val < 149 then 15488 else 134233216) else (if i.val < 151 then 671104128 else 939539584))) else (if i.val < 156 then (if i.val < 154 then (if i.val < 153 then 277632 else 134495360) else (if i.val < 155 then 939801728 else 31872)) else (if i.val < 158 then (if i.val < 157 then 134249600 else 671120512) else (if i.val < 159 then 939555968 else 294016))))) else (if i.val < 176 then (if i.val < 168 then (if i.val < 164 then (if i.val < 162 then (if i.val < 161 then 134511744 else 939818112) else (if i.val < 163 then 64640 else 134282368)) else (if i.val < 166 then (if i.val < 165 then 671153280 else 939588736) else (if i.val < 167 then 326784 else 134544512))) else (if i.val < 172 then (if i.val < 170 then (if i.val < 169 then 939850880 else 384) else (if i.val < 171 then 134218112 else 671089024)) else (if i.val < 174 then (if i.val < 173 then 939524480 else 8576) else (if i.val < 175 then 134226304 else 671097216)))) else (if i.val < 184 then (if i.val < 180 then (if i.val < 178 then (if i.val < 177 then 939532672 else 24960) else (if i.val < 179 then 134242688 else 671113600)) else (if i.val < 182 then (if i.val < 181 then 939549056 else 57728) else (if i.val < 183 then 134275456 else 671146368))) else (if i.val < 188 then (if i.val < 186 then (if i.val < 185 then 939581824 else 1408) else (if i.val < 187 then 134219136 else 671090048)) else (if i.val < 190 then (if i.val < 189 then 939525504 else 9600) else (if i.val < 191 then 134227328 else 671098240)))))) else (if i.val < 224 then (if i.val < 208 then (if i.val < 200 then (if i.val < 196 then (if i.val < 194 then (if i.val < 193 then 939533696 else 3456) else (if i.val < 195 then 134221184 else 671092096)) else (if i.val < 198 then (if i.val < 197 then 939527552 else 265600) else (if i.val < 199 then 134483328 else 939789696))) else (if i.val < 204 then (if i.val < 202 then (if i.val < 201 then 11648 else 134229376) else (if i.val < 203 then 671100288 else 939535744)) else (if i.val < 206 then (if i.val < 205 then 273792 else 134491520) else (if i.val < 207 then 939797888 else 28032)))) else (if i.val < 216 then (if i.val < 212 then (if i.val < 210 then (if i.val < 209 then 134245760 else 671116672) else (if i.val < 211 then 939552128 else 290176)) else (if i.val < 214 then (if i.val < 213 then 134507904 else 939814272) else (if i.val < 215 then 939879808 else 7552))) else (if i.val < 220 then (if i.val < 218 then (if i.val < 217 then 134225280 else 671096192) else (if i.val < 219 then 939531648 else 269696)) else (if i.val < 222 then (if i.val < 221 then 134487424 else 939793792) else (if i.val < 223 then 15744 else 134233472))))) else (if i.val < 240 then (if i.val < 232 then (if i.val < 228 then (if i.val < 226 then (if i.val < 225 then 671104384 else 939539840) else (if i.val < 227 then 277888 else 134495616)) else (if i.val < 230 then (if i.val < 229 then 939801984 else 32128) else (if i.val < 231 then 134249856 else 671120768))) else (if i.val < 236 then (if i.val < 234 then (if i.val < 233 then 939556224 else 294272) else (if i.val < 235 then 134512000 else 939818368)) else (if i.val < 238 then (if i.val < 237 then 64896 else 134282624) else (if i.val < 239 then 671153536 else 939588992)))) else (if i.val < 248 then (if i.val < 244 then (if i.val < 242 then (if i.val < 241 then 327040 else 134544768) else (if i.val < 243 then 939851136 else 32)) else (if i.val < 246 then (if i.val < 245 then 134217760 else 8224) else (if i.val < 247 then 134225952 else 24608))) else (if i.val < 252 then (if i.val < 250 then (if i.val < 249 then 134242336 else 57376) else (if i.val < 251 then 134275104 else 1056)) else (if i.val < 254 then (if i.val < 253 then 134218784 else 263200) else (if i.val < 255 then 134480928 else 9248)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 2 of `rowValue` covering candidate indices `256` to `383`. -/
def rowValueChunk2 (i : Fin 1467) : Nat := (if i.val < 320 then (if i.val < 288 then (if i.val < 272 then (if i.val < 264 then (if i.val < 260 then (if i.val < 258 then (if i.val < 257 then 134226976 else 271392) else (if i.val < 259 then 134489120 else 3104)) else (if i.val < 262 then (if i.val < 261 then 134220832 else 265248) else (if i.val < 263 then 134482976 else 11296))) else (if i.val < 268 then (if i.val < 266 then (if i.val < 265 then 134229024 else 273440) else (if i.val < 267 then 134491168 else 27680)) else (if i.val < 270 then (if i.val < 269 then 134245408 else 289824) else (if i.val < 271 then 134507552 else 7200)))) else (if i.val < 280 then (if i.val < 276 then (if i.val < 274 then (if i.val < 273 then 134224928 else 269344) else (if i.val < 275 then 134487072 else 15392)) else (if i.val < 278 then (if i.val < 277 then 134233120 else 277536) else (if i.val < 279 then 134495264 else 31776))) else (if i.val < 284 then (if i.val < 282 then (if i.val < 281 then 134249504 else 293920) else (if i.val < 283 then 134511648 else 64544)) else (if i.val < 286 then (if i.val < 285 then 134282272 else 326688) else (if i.val < 287 then 134544416 else 96))))) else (if i.val < 304 then (if i.val < 296 then (if i.val < 292 then (if i.val < 290 then (if i.val < 289 then 134217824 else 4194400) else (if i.val < 291 then 138412128 else 8288)) else (if i.val < 294 then (if i.val < 293 then 134226016 else 24672) else (if i.val < 295 then 134242400 else 57440))) else (if i.val < 300 then (if i.val < 298 then (if i.val < 297 then 134275168 else 1120) else (if i.val < 299 then 134218848 else 9312)) else (if i.val < 302 then (if i.val < 301 then 134227040 else 3168) else (if i.val < 303 then 134220896 else 11360)))) else (if i.val < 312 then (if i.val < 308 then (if i.val < 306 then (if i.val < 305 then 134229088 else 27744) else (if i.val < 307 then 134245472 else 7264)) else (if i.val < 310 then (if i.val < 309 then 134224992 else 15456) else (if i.val < 311 then 134233184 else 31840))) else (if i.val < 316 then (if i.val < 314 then (if i.val < 313 then 134249568 else 64608) else (if i.val < 315 then 134282336 else 224)) else (if i.val < 318 then (if i.val < 317 then 134217952 else 671088864) else (if i.val < 319 then 939524320 else 4194528)))))) else (if i.val < 352 then (if i.val < 336 then (if i.val < 328 then (if i.val < 324 then (if i.val < 322 then (if i.val < 321 then 138412256 else 675283168) else (if i.val < 323 then 943718624 else 8416)) else (if i.val < 326 then (if i.val < 325 then 134226144 else 671097056) else (if i.val < 327 then 939532512 else 24800))) else (if i.val < 332 then (if i.val < 330 then (if i.val < 329 then 134242528 else 671113440) else (if i.val < 331 then 939548896 else 57568)) else (if i.val < 334 then (if i.val < 333 then 134275296 else 671146208) else (if i.val < 335 then 939581664 else 1248)))) else (if i.val < 344 then (if i.val < 340 then (if i.val < 338 then (if i.val < 337 then 134218976 else 671089888) else (if i.val < 339 then 939525344 else 9440)) else (if i.val < 342 then (if i.val < 341 then 134227168 else 671098080) else (if i.val < 343 then 939533536 else 3296))) else (if i.val < 348 then (if i.val < 346 then (if i.val < 345 then 134221024 else 671091936) else (if i.val < 347 then 939527392 else 11488)) else (if i.val < 350 then (if i.val < 349 then 134229216 else 671100128) else (if i.val < 351 then 939535584 else 27872))))) else (if i.val < 368 then (if i.val < 360 then (if i.val < 356 then (if i.val < 354 then (if i.val < 353 then 134245600 else 671116512) else (if i.val < 355 then 939551968 else 7392)) else (if i.val < 358 then (if i.val < 357 then 134225120 else 671096032) else (if i.val < 359 then 939531488 else 15584))) else (if i.val < 364 then (if i.val < 362 then (if i.val < 361 then 134233312 else 671104224) else (if i.val < 363 then 939539680 else 31968)) else (if i.val < 366 then (if i.val < 365 then 134249696 else 671120608) else (if i.val < 367 then 939556064 else 64736)))) else (if i.val < 376 then (if i.val < 372 then (if i.val < 370 then (if i.val < 369 then 134282464 else 671153376) else (if i.val < 371 then 939588832 else 480)) else (if i.val < 374 then (if i.val < 373 then 134218208 else 671089120) else (if i.val < 375 then 939524576 else 4194784))) else (if i.val < 380 then (if i.val < 378 then (if i.val < 377 then 138412512 else 675283424) else (if i.val < 379 then 943718880 else 8672)) else (if i.val < 382 then (if i.val < 381 then 134226400 else 671097312) else (if i.val < 383 then 939532768 else 25056)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 3 of `rowValue` covering candidate indices `384` to `511`. -/
def rowValueChunk3 (i : Fin 1467) : Nat := (if i.val < 448 then (if i.val < 416 then (if i.val < 400 then (if i.val < 392 then (if i.val < 388 then (if i.val < 386 then (if i.val < 385 then 134242784 else 671113696) else (if i.val < 387 then 939549152 else 57824)) else (if i.val < 390 then (if i.val < 389 then 134275552 else 671146464) else (if i.val < 391 then 939581920 else 1504))) else (if i.val < 396 then (if i.val < 394 then (if i.val < 393 then 134219232 else 671090144) else (if i.val < 395 then 939525600 else 9696)) else (if i.val < 398 then (if i.val < 397 then 134227424 else 671098336) else (if i.val < 399 then 939533792 else 3552)))) else (if i.val < 408 then (if i.val < 404 then (if i.val < 402 then (if i.val < 401 then 134221280 else 671092192) else (if i.val < 403 then 939527648 else 11744)) else (if i.val < 406 then (if i.val < 405 then 134229472 else 671100384) else (if i.val < 407 then 939535840 else 28128))) else (if i.val < 412 then (if i.val < 410 then (if i.val < 409 then 134245856 else 671116768) else (if i.val < 411 then 939552224 else 7648)) else (if i.val < 414 then (if i.val < 413 then 134225376 else 671096288) else (if i.val < 415 then 939531744 else 15840))))) else (if i.val < 432 then (if i.val < 424 then (if i.val < 420 then (if i.val < 418 then (if i.val < 417 then 134233568 else 671104480) else (if i.val < 419 then 939539936 else 32224)) else (if i.val < 422 then (if i.val < 421 then 134249952 else 671120864) else (if i.val < 423 then 939556320 else 64992))) else (if i.val < 428 then (if i.val < 426 then (if i.val < 425 then 134282720 else 671153632) else (if i.val < 427 then 939589088 else 134218720)) else (if i.val < 430 then (if i.val < 429 then 671089632 else 939525088) else (if i.val < 431 then 138413024 else 675283936)))) else (if i.val < 440 then (if i.val < 436 then (if i.val < 434 then (if i.val < 433 then 943719392 else 134226912) else (if i.val < 435 then 671097824 else 939533280)) else (if i.val < 438 then (if i.val < 437 then 134243296 else 671114208) else (if i.val < 439 then 939549664 else 675308512))) else (if i.val < 444 then (if i.val < 442 then (if i.val < 441 then 943743968 else 134276064) else (if i.val < 443 then 671146976 else 939582432)) else (if i.val < 446 then (if i.val < 445 then 675341280 else 943776736) else (if i.val < 447 then 134219744 else 671090656)))))) else (if i.val < 480 then (if i.val < 464 then (if i.val < 456 then (if i.val < 452 then (if i.val < 450 then (if i.val < 449 then 939526112 else 134227936) else (if i.val < 451 then 671098848 else 939534304)) else (if i.val < 454 then (if i.val < 453 then 134221792 else 671092704) else (if i.val < 455 then 939528160 else 134229984))) else (if i.val < 460 then (if i.val < 458 then (if i.val < 457 then 671100896 else 939536352) else (if i.val < 459 then 134246368 else 671117280)) else (if i.val < 462 then (if i.val < 461 then 939552736 else 944009184) else (if i.val < 463 then 944074720 else 944205792)))) else (if i.val < 472 then (if i.val < 468 then (if i.val < 466 then (if i.val < 465 then 134225888 else 671096800) else (if i.val < 467 then 939532256 else 134234080)) else (if i.val < 470 then (if i.val < 469 then 671104992 else 939540448) else (if i.val < 471 then 134250464 else 671121376))) else (if i.val < 476 then (if i.val < 474 then (if i.val < 473 then 939556832 else 134283232) else (if i.val < 475 then 671154144 else 939589600)) else (if i.val < 478 then (if i.val < 477 then 944046048 else 1) else (if i.val < 479 then 134217729 else 671088641))))) else (if i.val < 496 then (if i.val < 488 then (if i.val < 484 then (if i.val < 482 then (if i.val < 481 then 939524097 else 8388609) else (if i.val < 483 then 142606337 else 679477249)) else (if i.val < 486 then (if i.val < 485 then 947912705 else 8193) else (if i.val < 487 then 134225921 else 671096833))) else (if i.val < 492 then (if i.val < 490 then (if i.val < 489 then 939532289 else 8396801) else (if i.val < 491 then 142614529 else 679485441)) else (if i.val < 494 then (if i.val < 493 then 947920897 else 24577) else (if i.val < 495 then 134242305 else 671113217)))) else (if i.val < 504 then (if i.val < 500 then (if i.val < 498 then (if i.val < 497 then 939548673 else 8413185) else (if i.val < 499 then 142630913 else 679501825)) else (if i.val < 502 then (if i.val < 501 then 947937281 else 57345) else (if i.val < 503 then 134275073 else 671145985))) else (if i.val < 508 then (if i.val < 506 then (if i.val < 505 then 939581441 else 1025) else (if i.val < 507 then 134218753 else 671089665)) else (if i.val < 510 then (if i.val < 509 then 939525121 else 8389633) else (if i.val < 511 then 142607361 else 679478273)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 4 of `rowValue` covering candidate indices `512` to `639`. -/
def rowValueChunk4 (i : Fin 1467) : Nat := (if i.val < 576 then (if i.val < 544 then (if i.val < 528 then (if i.val < 520 then (if i.val < 516 then (if i.val < 514 then (if i.val < 513 then 263169 else 134480897) else (if i.val < 515 then 671351809 else 939787265)) else (if i.val < 518 then (if i.val < 517 then 8651777 else 142869505) else (if i.val < 519 then 679740417 else 948175873))) else (if i.val < 524 then (if i.val < 522 then (if i.val < 521 then 197633 else 134415361) else (if i.val < 523 then 671286273 else 939721729)) else (if i.val < 526 then (if i.val < 525 then 459777 else 134677505) else (if i.val < 527 then 671548417 else 939983873)))) else (if i.val < 536 then (if i.val < 532 then (if i.val < 530 then (if i.val < 529 then 8848385 else 143066113) else (if i.val < 531 then 948372481 else 9217)) else (if i.val < 534 then (if i.val < 533 then 134226945 else 671097857) else (if i.val < 535 then 939533313 else 271361))) else (if i.val < 540 then (if i.val < 538 then (if i.val < 537 then 134489089 else 671360001) else (if i.val < 539 then 939795457 else 8659969)) else (if i.val < 542 then (if i.val < 541 then 142877697 else 679748609) else (if i.val < 543 then 948184065 else 3073))))) else (if i.val < 560 then (if i.val < 552 then (if i.val < 548 then (if i.val < 546 then (if i.val < 545 then 134220801 else 671091713) else (if i.val < 547 then 939527169 else 265217)) else (if i.val < 550 then (if i.val < 549 then 134482945 else 671353857) else (if i.val < 551 then 939789313 else 8653825))) else (if i.val < 556 then (if i.val < 554 then (if i.val < 553 then 142871553 else 679742465) else (if i.val < 555 then 948177921 else 11265)) else (if i.val < 558 then (if i.val < 557 then 134228993 else 671099905) else (if i.val < 559 then 939535361 else 273409)))) else (if i.val < 568 then (if i.val < 564 then (if i.val < 562 then (if i.val < 561 then 134491137 else 671362049) else (if i.val < 563 then 939797505 else 8662017)) else (if i.val < 566 then (if i.val < 565 then 142879745 else 679750657) else (if i.val < 567 then 948186113 else 27649))) else (if i.val < 572 then (if i.val < 570 then (if i.val < 569 then 134245377 else 671116289) else (if i.val < 571 then 939551745 else 289793)) else (if i.val < 574 then (if i.val < 573 then 134507521 else 671378433) else (if i.val < 575 then 939813889 else 8678401)))))) else (if i.val < 608 then (if i.val < 592 then (if i.val < 584 then (if i.val < 580 then (if i.val < 578 then (if i.val < 577 then 142896129 else 679767041) else (if i.val < 579 then 948202497 else 486401)) else (if i.val < 582 then (if i.val < 581 then 134704129 else 940010497) else (if i.val < 583 then 8875009 else 143092737))) else (if i.val < 588 then (if i.val < 586 then (if i.val < 585 then 948399105 else 60417) else (if i.val < 587 then 134278145 else 671149057)) else (if i.val < 590 then (if i.val < 589 then 939584513 else 322561) else (if i.val < 591 then 134540289 else 671411201)))) else (if i.val < 600 then (if i.val < 596 then (if i.val < 594 then (if i.val < 593 then 939846657 else 7169) else (if i.val < 595 then 134224897 else 671095809)) else (if i.val < 598 then (if i.val < 597 then 939531265 else 269313) else (if i.val < 599 then 134487041 else 671357953))) else (if i.val < 604 then (if i.val < 602 then (if i.val < 601 then 939793409 else 15361) else (if i.val < 603 then 134233089 else 671104001)) else (if i.val < 606 then (if i.val < 605 then 939539457 else 277505) else (if i.val < 607 then 134495233 else 671366145))))) else (if i.val < 624 then (if i.val < 616 then (if i.val < 612 then (if i.val < 610 then (if i.val < 609 then 939801601 else 31745) else (if i.val < 611 then 134249473 else 671120385)) else (if i.val < 614 then (if i.val < 613 then 939555841 else 293889) else (if i.val < 615 then 134511617 else 671382529))) else (if i.val < 620 then (if i.val < 618 then (if i.val < 617 then 939817985 else 64513) else (if i.val < 619 then 134282241 else 671153153)) else (if i.val < 622 then (if i.val < 621 then 939588609 else 326657) else (if i.val < 623 then 134544385 else 671415297)))) else (if i.val < 632 then (if i.val < 628 then (if i.val < 626 then (if i.val < 625 then 939850753 else 129) else (if i.val < 627 then 134217857 else 671088769)) else (if i.val < 630 then (if i.val < 629 then 939524225 else 8388737) else (if i.val < 631 then 142606465 else 679477377))) else (if i.val < 636 then (if i.val < 634 then (if i.val < 633 then 947912833 else 8321) else (if i.val < 635 then 134226049 else 671096961)) else (if i.val < 638 then (if i.val < 637 then 939532417 else 8396929) else (if i.val < 639 then 142614657 else 679485569)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 5 of `rowValue` covering candidate indices `640` to `767`. -/
def rowValueChunk5 (i : Fin 1467) : Nat := (if i.val < 704 then (if i.val < 672 then (if i.val < 656 then (if i.val < 648 then (if i.val < 644 then (if i.val < 642 then (if i.val < 641 then 947921025 else 24705) else (if i.val < 643 then 134242433 else 671113345)) else (if i.val < 646 then (if i.val < 645 then 939548801 else 8413313) else (if i.val < 647 then 142631041 else 679501953))) else (if i.val < 652 then (if i.val < 650 then (if i.val < 649 then 947937409 else 57473) else (if i.val < 651 then 134275201 else 671146113)) else (if i.val < 654 then (if i.val < 653 then 939581569 else 1153) else (if i.val < 655 then 134218881 else 671089793)))) else (if i.val < 664 then (if i.val < 660 then (if i.val < 658 then (if i.val < 657 then 939525249 else 8389761) else (if i.val < 659 then 142607489 else 197761)) else (if i.val < 662 then (if i.val < 661 then 134415489 else 671286401) else (if i.val < 663 then 9345 else 134227073))) else (if i.val < 668 then (if i.val < 666 then (if i.val < 665 then 671097985 else 939533441) else (if i.val < 667 then 3201 else 134220929)) else (if i.val < 670 then (if i.val < 669 then 671091841 else 939527297) else (if i.val < 671 then 265345 else 134483073))))) else (if i.val < 688 then (if i.val < 680 then (if i.val < 676 then (if i.val < 674 then (if i.val < 673 then 939789441 else 8653953) else (if i.val < 675 then 142871681 else 948178049)) else (if i.val < 678 then (if i.val < 677 then 939986049 else 948374657) else (if i.val < 679 then 11393 else 134229121))) else (if i.val < 684 then (if i.val < 682 then (if i.val < 681 then 671100033 else 939535489) else (if i.val < 683 then 273537 else 134491265)) else (if i.val < 686 then (if i.val < 685 then 939797633 else 8662145) else (if i.val < 687 then 142879873 else 948186241)))) else (if i.val < 696 then (if i.val < 692 then (if i.val < 690 then (if i.val < 689 then 27777 else 134245505) else (if i.val < 691 then 671116417 else 939551873)) else (if i.val < 694 then (if i.val < 693 then 289921 else 134507649) else (if i.val < 695 then 939814017 else 8678529))) else (if i.val < 700 then (if i.val < 698 then (if i.val < 697 then 142896257 else 948202625) else (if i.val < 699 then 7297 else 134225025)) else (if i.val < 702 then (if i.val < 701 then 671095937 else 939531393) else (if i.val < 703 then 269441 else 134487169)))))) else (if i.val < 736 then (if i.val < 720 then (if i.val < 712 then (if i.val < 708 then (if i.val < 706 then (if i.val < 705 then 939793537 else 15489) else (if i.val < 707 then 134233217 else 671104129)) else (if i.val < 710 then (if i.val < 709 then 939539585 else 277633) else (if i.val < 711 then 134495361 else 939801729))) else (if i.val < 716 then (if i.val < 714 then (if i.val < 713 then 31873 else 134249601) else (if i.val < 715 then 671120513 else 939555969)) else (if i.val < 718 then (if i.val < 717 then 294017 else 134511745) else (if i.val < 719 then 939818113 else 64641)))) else (if i.val < 728 then (if i.val < 724 then (if i.val < 722 then (if i.val < 721 then 134282369 else 671153281) else (if i.val < 723 then 939588737 else 326785)) else (if i.val < 726 then (if i.val < 725 then 134544513 else 939850881) else (if i.val < 727 then 385 else 134218113))) else (if i.val < 732 then (if i.val < 730 then (if i.val < 729 then 671089025 else 939524481) else (if i.val < 731 then 8388993 else 142606721)) else (if i.val < 734 then (if i.val < 733 then 679477633 else 947913089) else (if i.val < 735 then 8577 else 134226305))))) else (if i.val < 752 then (if i.val < 744 then (if i.val < 740 then (if i.val < 738 then (if i.val < 737 then 671097217 else 939532673) else (if i.val < 739 then 24961 else 134242689)) else (if i.val < 742 then (if i.val < 741 then 671113601 else 939549057) else (if i.val < 743 then 8413569 else 142631297))) else (if i.val < 748 then (if i.val < 746 then (if i.val < 745 then 679502209 else 947937665) else (if i.val < 747 then 57729 else 134275457)) else (if i.val < 750 then (if i.val < 749 then 671146369 else 939581825) else (if i.val < 751 then 1409 else 134219137)))) else (if i.val < 760 then (if i.val < 756 then (if i.val < 754 then (if i.val < 753 then 671090049 else 939525505) else (if i.val < 755 then 198017 else 134415745)) else (if i.val < 758 then (if i.val < 757 then 671286657 else 9601) else (if i.val < 759 then 134227329 else 671098241))) else (if i.val < 764 then (if i.val < 762 then (if i.val < 761 then 939533697 else 3457) else (if i.val < 763 then 134221185 else 671092097)) else (if i.val < 766 then (if i.val < 765 then 939527553 else 265601) else (if i.val < 767 then 134483329 else 939789697)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 6 of `rowValue` covering candidate indices `768` to `895`. -/
def rowValueChunk6 (i : Fin 1467) : Nat := (if i.val < 832 then (if i.val < 800 then (if i.val < 784 then (if i.val < 776 then (if i.val < 772 then (if i.val < 770 then (if i.val < 769 then 8654209 else 142871937) else (if i.val < 771 then 948178305 else 939986305)) else (if i.val < 774 then (if i.val < 773 then 948374913 else 11649) else (if i.val < 775 then 134229377 else 671100289))) else (if i.val < 780 then (if i.val < 778 then (if i.val < 777 then 939535745 else 273793) else (if i.val < 779 then 134491521 else 939797889)) else (if i.val < 782 then (if i.val < 781 then 28033 else 134245761) else (if i.val < 783 then 671116673 else 939552129)))) else (if i.val < 792 then (if i.val < 788 then (if i.val < 786 then (if i.val < 785 then 290177 else 134507905) else (if i.val < 787 then 939814273 else 8678785)) else (if i.val < 790 then (if i.val < 789 then 142896513 else 948202881) else (if i.val < 791 then 948268417 else 948399489))) else (if i.val < 796 then (if i.val < 794 then (if i.val < 793 then 7553 else 134225281) else (if i.val < 795 then 671096193 else 939531649)) else (if i.val < 798 then (if i.val < 797 then 269697 else 134487425) else (if i.val < 799 then 939793793 else 15745))))) else (if i.val < 816 then (if i.val < 808 then (if i.val < 804 then (if i.val < 802 then (if i.val < 801 then 134233473 else 671104385) else (if i.val < 803 then 939539841 else 277889)) else (if i.val < 806 then (if i.val < 805 then 134495617 else 939801985) else (if i.val < 807 then 32129 else 134249857))) else (if i.val < 812 then (if i.val < 810 then (if i.val < 809 then 671120769 else 939556225) else (if i.val < 811 then 294273 else 134512001)) else (if i.val < 814 then (if i.val < 813 then 939818369 else 64897) else (if i.val < 815 then 134282625 else 671153537)))) else (if i.val < 824 then (if i.val < 820 then (if i.val < 818 then (if i.val < 817 then 939588993 else 327041) else (if i.val < 819 then 134544769 else 939851137)) else (if i.val < 822 then (if i.val < 821 then 3 else 134217731) else (if i.val < 823 then 671088643 else 939524099))) else (if i.val < 828 then (if i.val < 826 then (if i.val < 825 then 524291 else 134742019) else (if i.val < 827 then 671612931 else 940048387)) else (if i.val < 830 then (if i.val < 829 then 1572867 else 135790595) else (if i.val < 831 then 672661507 else 941096963)))))) else (if i.val < 864 then (if i.val < 848 then (if i.val < 840 then (if i.val < 836 then (if i.val < 834 then (if i.val < 833 then 9961475 else 144179203) else (if i.val < 835 then 681050115 else 949485571)) else (if i.val < 838 then (if i.val < 837 then 8195 else 134225923) else (if i.val < 839 then 671096835 else 939532291))) else (if i.val < 844 then (if i.val < 842 then (if i.val < 841 then 532483 else 134750211) else (if i.val < 843 then 671621123 else 940056579)) else (if i.val < 846 then (if i.val < 845 then 24579 else 134242307) else (if i.val < 847 then 671113219 else 939548675)))) else (if i.val < 856 then (if i.val < 852 then (if i.val < 850 then (if i.val < 849 then 57347 else 134275075) else (if i.val < 851 then 671145987 else 939581443)) else (if i.val < 854 then (if i.val < 853 then 1027 else 134218755) else (if i.val < 855 then 671089667 else 939525123))) else (if i.val < 860 then (if i.val < 858 then (if i.val < 857 then 525315 else 134743043) else (if i.val < 859 then 671613955 else 940049411)) else (if i.val < 862 then (if i.val < 861 then 263171 else 134480899) else (if i.val < 863 then 671351811 else 939787267))))) else (if i.val < 880 then (if i.val < 872 then (if i.val < 868 then (if i.val < 866 then (if i.val < 865 then 787459 else 135005187) else (if i.val < 867 then 671876099 else 940311555)) else (if i.val < 870 then (if i.val < 869 then 590851 else 134808579) else (if i.val < 871 then 671679491 else 940114947))) else (if i.val < 876 then (if i.val < 874 then (if i.val < 873 then 852995 else 135070723) else (if i.val < 875 then 671941635 else 940377091)) else (if i.val < 878 then (if i.val < 877 then 721923 else 134939651) else (if i.val < 879 then 671810563 else 940246019)))) else (if i.val < 888 then (if i.val < 884 then (if i.val < 882 then (if i.val < 881 then 984067 else 135201795) else (if i.val < 883 then 672072707 else 940508163)) else (if i.val < 886 then (if i.val < 885 then 9219 else 134226947) else (if i.val < 887 then 671097859 else 939533315))) else (if i.val < 892 then (if i.val < 890 then (if i.val < 889 then 533507 else 134751235) else (if i.val < 891 then 671622147 else 940057603)) else (if i.val < 894 then (if i.val < 893 then 271363 else 134489091) else (if i.val < 895 then 671360003 else 939795459)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 7 of `rowValue` covering candidate indices `896` to `1023`. -/
def rowValueChunk7 (i : Fin 1467) : Nat := (if i.val < 960 then (if i.val < 928 then (if i.val < 912 then (if i.val < 904 then (if i.val < 900 then (if i.val < 898 then (if i.val < 897 then 795651 else 135013379) else (if i.val < 899 then 671884291 else 940319747)) else (if i.val < 902 then (if i.val < 901 then 861187 else 135078915) else (if i.val < 903 then 940385283 else 3075))) else (if i.val < 908 then (if i.val < 906 then (if i.val < 905 then 134220803 else 671091715) else (if i.val < 907 then 939527171 else 265219)) else (if i.val < 910 then (if i.val < 909 then 134482947 else 671353859) else (if i.val < 911 then 939789315 else 11267)))) else (if i.val < 920 then (if i.val < 916 then (if i.val < 914 then (if i.val < 913 then 134228995 else 671099907) else (if i.val < 915 then 939535363 else 273411)) else (if i.val < 918 then (if i.val < 917 then 134491139 else 671362051) else (if i.val < 919 then 939797507 else 27651))) else (if i.val < 924 then (if i.val < 922 then (if i.val < 921 then 134245379 else 671116291) else (if i.val < 923 then 939551747 else 289795)) else (if i.val < 926 then (if i.val < 925 then 134507523 else 671378435) else (if i.val < 927 then 939813891 else 60419))))) else (if i.val < 944 then (if i.val < 936 then (if i.val < 932 then (if i.val < 930 then (if i.val < 929 then 134278147 else 671149059) else (if i.val < 931 then 939584515 else 322563)) else (if i.val < 934 then (if i.val < 933 then 134540291 else 671411203) else (if i.val < 935 then 939846659 else 7171))) else (if i.val < 940 then (if i.val < 938 then (if i.val < 937 then 134224899 else 671095811) else (if i.val < 939 then 939531267 else 269315)) else (if i.val < 942 then (if i.val < 941 then 134487043 else 671357955) else (if i.val < 943 then 939793411 else 15363)))) else (if i.val < 952 then (if i.val < 948 then (if i.val < 946 then (if i.val < 945 then 134233091 else 671104003) else (if i.val < 947 then 939539459 else 277507)) else (if i.val < 950 then (if i.val < 949 then 134495235 else 671366147) else (if i.val < 951 then 939801603 else 31747))) else (if i.val < 956 then (if i.val < 954 then (if i.val < 953 then 134249475 else 671120387) else (if i.val < 955 then 939555843 else 293891)) else (if i.val < 958 then (if i.val < 957 then 134511619 else 671382531) else (if i.val < 959 then 939817987 else 64515)))))) else (if i.val < 992 then (if i.val < 976 then (if i.val < 968 then (if i.val < 964 then (if i.val < 962 then (if i.val < 961 then 134282243 else 671153155) else (if i.val < 963 then 939588611 else 326659)) else (if i.val < 966 then (if i.val < 965 then 134544387 else 671415299) else (if i.val < 967 then 939850755 else 7))) else (if i.val < 972 then (if i.val < 970 then (if i.val < 969 then 134217735 else 524295) else (if i.val < 971 then 134742023 else 1572871)) else (if i.val < 974 then (if i.val < 973 then 135790599 else 9961479) else (if i.val < 975 then 144179207 else 8199)))) else (if i.val < 984 then (if i.val < 980 then (if i.val < 978 then (if i.val < 977 then 134225927 else 532487) else (if i.val < 979 then 134750215 else 57351)) else (if i.val < 982 then (if i.val < 981 then 134275079 else 1031) else (if i.val < 983 then 134218759 else 525319))) else (if i.val < 988 then (if i.val < 986 then (if i.val < 985 then 134743047 else 263175) else (if i.val < 987 then 134480903 else 787463)) else (if i.val < 990 then (if i.val < 989 then 135005191 else 590855) else (if i.val < 991 then 134808583 else 852999))))) else (if i.val < 1008 then (if i.val < 1000 then (if i.val < 996 then (if i.val < 994 then (if i.val < 993 then 135070727 else 721927) else (if i.val < 995 then 134939655 else 984071)) else (if i.val < 998 then (if i.val < 997 then 135201799 else 9223) else (if i.val < 999 then 134226951 else 533511))) else (if i.val < 1004 then (if i.val < 1002 then (if i.val < 1001 then 134751239 else 271367) else (if i.val < 1003 then 134489095 else 795655)) else (if i.val < 1006 then (if i.val < 1005 then 135013383 else 7175) else (if i.val < 1007 then 134224903 else 269319)))) else (if i.val < 1016 then (if i.val < 1012 then (if i.val < 1010 then (if i.val < 1009 then 134487047 else 15367) else (if i.val < 1011 then 134233095 else 277511)) else (if i.val < 1014 then (if i.val < 1013 then 134495239 else 64519) else (if i.val < 1015 then 134282247 else 326663))) else (if i.val < 1020 then (if i.val < 1018 then (if i.val < 1017 then 134544391 else 15) else (if i.val < 1019 then 134217743 else 524303)) else (if i.val < 1022 then (if i.val < 1021 then 134742031 else 1572879) else (if i.val < 1023 then 135790607 else 9961487)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 8 of `rowValue` covering candidate indices `1024` to `1151`. -/
def rowValueChunk8 (i : Fin 1467) : Nat := (if i.val < 1088 then (if i.val < 1056 then (if i.val < 1040 then (if i.val < 1032 then (if i.val < 1028 then (if i.val < 1026 then (if i.val < 1025 then 144179215 else 8207) else (if i.val < 1027 then 134225935 else 532495)) else (if i.val < 1030 then (if i.val < 1029 then 134750223 else 57359) else (if i.val < 1031 then 134275087 else 1039))) else (if i.val < 1036 then (if i.val < 1034 then (if i.val < 1033 then 134218767 else 525327) else (if i.val < 1035 then 134743055 else 263183)) else (if i.val < 1038 then (if i.val < 1037 then 134480911 else 787471) else (if i.val < 1039 then 135005199 else 590863)))) else (if i.val < 1048 then (if i.val < 1044 then (if i.val < 1042 then (if i.val < 1041 then 134808591 else 853007) else (if i.val < 1043 then 135070735 else 721935)) else (if i.val < 1046 then (if i.val < 1045 then 134939663 else 984079) else (if i.val < 1047 then 135201807 else 9231))) else (if i.val < 1052 then (if i.val < 1050 then (if i.val < 1049 then 134226959 else 533519) else (if i.val < 1051 then 134751247 else 271375)) else (if i.val < 1054 then (if i.val < 1053 then 134489103 else 795663) else (if i.val < 1055 then 135013391 else 7183))))) else (if i.val < 1072 then (if i.val < 1064 then (if i.val < 1060 then (if i.val < 1058 then (if i.val < 1057 then 134224911 else 269327) else (if i.val < 1059 then 134487055 else 15375)) else (if i.val < 1062 then (if i.val < 1061 then 134233103 else 277519) else (if i.val < 1063 then 134495247 else 64527))) else (if i.val < 1068 then (if i.val < 1066 then (if i.val < 1065 then 134282255 else 326671) else (if i.val < 1067 then 134544399 else 47)) else (if i.val < 1070 then (if i.val < 1069 then 134217775 else 524335) else (if i.val < 1071 then 134742063 else 1572911)))) else (if i.val < 1080 then (if i.val < 1076 then (if i.val < 1074 then (if i.val < 1073 then 135790639 else 9961519) else (if i.val < 1075 then 144179247 else 8239)) else (if i.val < 1078 then (if i.val < 1077 then 134225967 else 532527) else (if i.val < 1079 then 134750255 else 57391))) else (if i.val < 1084 then (if i.val < 1082 then (if i.val < 1081 then 134275119 else 1071) else (if i.val < 1083 then 134218799 else 525359)) else (if i.val < 1086 then (if i.val < 1085 then 134743087 else 263215) else (if i.val < 1087 then 134480943 else 787503)))))) else (if i.val < 1120 then (if i.val < 1104 then (if i.val < 1096 then (if i.val < 1092 then (if i.val < 1090 then (if i.val < 1089 then 135005231 else 590895) else (if i.val < 1091 then 134808623 else 853039)) else (if i.val < 1094 then (if i.val < 1093 then 135070767 else 721967) else (if i.val < 1095 then 134939695 else 984111))) else (if i.val < 1100 then (if i.val < 1098 then (if i.val < 1097 then 135201839 else 9263) else (if i.val < 1099 then 134226991 else 533551)) else (if i.val < 1102 then (if i.val < 1101 then 134751279 else 271407) else (if i.val < 1103 then 134489135 else 795695)))) else (if i.val < 1112 then (if i.val < 1108 then (if i.val < 1106 then (if i.val < 1105 then 135013423 else 7215) else (if i.val < 1107 then 134224943 else 269359)) else (if i.val < 1110 then (if i.val < 1109 then 134487087 else 15407) else (if i.val < 1111 then 134233135 else 277551))) else (if i.val < 1116 then (if i.val < 1114 then (if i.val < 1113 then 134495279 else 64559) else (if i.val < 1115 then 134282287 else 326703)) else (if i.val < 1118 then (if i.val < 1117 then 134544431 else 31) else (if i.val < 1119 then 134217759 else 524319))))) else (if i.val < 1136 then (if i.val < 1128 then (if i.val < 1124 then (if i.val < 1122 then (if i.val < 1121 then 134742047 else 1572895) else (if i.val < 1123 then 135790623 else 9961503)) else (if i.val < 1126 then (if i.val < 1125 then 144179231 else 3670047) else (if i.val < 1127 then 137887775 else 12058655))) else (if i.val < 1132 then (if i.val < 1130 then (if i.val < 1129 then 146276383 else 8223) else (if i.val < 1131 then 134225951 else 532511)) else (if i.val < 1134 then (if i.val < 1133 then 134750239 else 57375) else (if i.val < 1135 then 134275103 else 1055)))) else (if i.val < 1144 then (if i.val < 1140 then (if i.val < 1138 then (if i.val < 1137 then 134218783 else 525343) else (if i.val < 1139 then 134743071 else 590879)) else (if i.val < 1142 then (if i.val < 1141 then 134808607 else 721951) else (if i.val < 1143 then 134939679 else 9247))) else (if i.val < 1148 then (if i.val < 1146 then (if i.val < 1145 then 134226975 else 533535) else (if i.val < 1147 then 134751263 else 7199)) else (if i.val < 1150 then (if i.val < 1149 then 134224927 else 15391) else (if i.val < 1151 then 134233119 else 64543)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 9 of `rowValue` covering candidate indices `1152` to `1279`. -/
def rowValueChunk9 (i : Fin 1467) : Nat := (if i.val < 1216 then (if i.val < 1184 then (if i.val < 1168 then (if i.val < 1160 then (if i.val < 1156 then (if i.val < 1154 then (if i.val < 1153 then 134282271 else 63) else (if i.val < 1155 then 134217791 else 524351)) else (if i.val < 1158 then (if i.val < 1157 then 134742079 else 1572927) else (if i.val < 1159 then 135790655 else 9961535))) else (if i.val < 1164 then (if i.val < 1162 then (if i.val < 1161 then 144179263 else 3670079) else (if i.val < 1163 then 137887807 else 12058687)) else (if i.val < 1166 then (if i.val < 1165 then 146276415 else 8255) else (if i.val < 1167 then 134225983 else 532543)))) else (if i.val < 1176 then (if i.val < 1172 then (if i.val < 1170 then (if i.val < 1169 then 134750271 else 57407) else (if i.val < 1171 then 134275135 else 1087)) else (if i.val < 1174 then (if i.val < 1173 then 134218815 else 525375) else (if i.val < 1175 then 134743103 else 590911))) else (if i.val < 1180 then (if i.val < 1178 then (if i.val < 1177 then 134808639 else 721983) else (if i.val < 1179 then 134939711 else 9279)) else (if i.val < 1182 then (if i.val < 1181 then 134227007 else 533567) else (if i.val < 1183 then 134751295 else 7231))))) else (if i.val < 1200 then (if i.val < 1192 then (if i.val < 1188 then (if i.val < 1186 then (if i.val < 1185 then 134224959 else 15423) else (if i.val < 1187 then 134233151 else 64575)) else (if i.val < 1190 then (if i.val < 1189 then 134282303 else 127) else (if i.val < 1191 then 134217855 else 524415))) else (if i.val < 1196 then (if i.val < 1194 then (if i.val < 1193 then 134742143 else 1572991) else (if i.val < 1195 then 135790719 else 9961599)) else (if i.val < 1198 then (if i.val < 1197 then 144179327 else 3670143) else (if i.val < 1199 then 137887871 else 12058751)))) else (if i.val < 1208 then (if i.val < 1204 then (if i.val < 1202 then (if i.val < 1201 then 146276479 else 7864447) else (if i.val < 1203 then 142082175 else 16253055)) else (if i.val < 1206 then (if i.val < 1205 then 150470783 else 8319) else (if i.val < 1207 then 134226047 else 532607))) else (if i.val < 1212 then (if i.val < 1210 then (if i.val < 1209 then 134750335 else 57471) else (if i.val < 1211 then 134275199 else 1151)) else (if i.val < 1214 then (if i.val < 1213 then 134218879 else 525439) else (if i.val < 1215 then 134743167 else 590975)))))) else (if i.val < 1248 then (if i.val < 1232 then (if i.val < 1224 then (if i.val < 1220 then (if i.val < 1218 then (if i.val < 1217 then 134808703 else 722047) else (if i.val < 1219 then 134939775 else 9343)) else (if i.val < 1222 then (if i.val < 1221 then 134227071 else 533631) else (if i.val < 1223 then 134751359 else 7295))) else (if i.val < 1228 then (if i.val < 1226 then (if i.val < 1225 then 134225023 else 15487) else (if i.val < 1227 then 134233215 else 64639)) else (if i.val < 1230 then (if i.val < 1229 then 134282367 else 255) else (if i.val < 1231 then 134217983 else 671088895)))) else (if i.val < 1240 then (if i.val < 1236 then (if i.val < 1234 then (if i.val < 1233 then 939524351 else 524543) else (if i.val < 1235 then 134742271 else 671613183)) else (if i.val < 1238 then (if i.val < 1237 then 940048639 else 1573119) else (if i.val < 1239 then 135790847 else 672661759))) else (if i.val < 1244 then (if i.val < 1242 then (if i.val < 1241 then 9961727 else 144179455) else (if i.val < 1243 then 3670271 else 137887999)) else (if i.val < 1246 then (if i.val < 1245 then 674758911 else 12058879) else (if i.val < 1247 then 146276607 else 7864575))))) else (if i.val < 1264 then (if i.val < 1256 then (if i.val < 1252 then (if i.val < 1250 then (if i.val < 1249 then 142082303 else 678953215) else (if i.val < 1251 then 947388671 else 16253183)) else (if i.val < 1254 then (if i.val < 1253 then 150470911 else 687341823) else (if i.val < 1255 then 955777279 else 8447))) else (if i.val < 1260 then (if i.val < 1258 then (if i.val < 1257 then 134226175 else 671097087) else (if i.val < 1259 then 939532543 else 532735)) else (if i.val < 1262 then (if i.val < 1261 then 134750463 else 671621375) else (if i.val < 1263 then 940056831 else 57599)))) else (if i.val < 1272 then (if i.val < 1268 then (if i.val < 1266 then (if i.val < 1265 then 134275327 else 671146239) else (if i.val < 1267 then 939581695 else 1279)) else (if i.val < 1270 then (if i.val < 1269 then 134219007 else 671089919) else (if i.val < 1271 then 939525375 else 525567))) else (if i.val < 1276 then (if i.val < 1274 then (if i.val < 1273 then 134743295 else 671614207) else (if i.val < 1275 then 940049663 else 591103)) else (if i.val < 1278 then (if i.val < 1277 then 134808831 else 671679743) else (if i.val < 1279 then 722175 else 134939903)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 10 of `rowValue` covering candidate indices `1280` to `1407`. -/
def rowValueChunk10 (i : Fin 1467) : Nat := (if i.val < 1344 then (if i.val < 1312 then (if i.val < 1296 then (if i.val < 1288 then (if i.val < 1284 then (if i.val < 1282 then (if i.val < 1281 then 671810815 else 9471) else (if i.val < 1283 then 134227199 else 671098111)) else (if i.val < 1286 then (if i.val < 1285 then 939533567 else 533759) else (if i.val < 1287 then 134751487 else 671622399))) else (if i.val < 1292 then (if i.val < 1290 then (if i.val < 1289 then 940057855 else 7423) else (if i.val < 1291 then 134225151 else 671096063)) else (if i.val < 1294 then (if i.val < 1293 then 939531519 else 15615) else (if i.val < 1295 then 134233343 else 671104255)))) else (if i.val < 1304 then (if i.val < 1300 then (if i.val < 1298 then (if i.val < 1297 then 939539711 else 64767) else (if i.val < 1299 then 134282495 else 671153407)) else (if i.val < 1302 then (if i.val < 1301 then 939588863 else 511) else (if i.val < 1303 then 134218239 else 671089151))) else (if i.val < 1308 then (if i.val < 1306 then (if i.val < 1305 then 939524607 else 524799) else (if i.val < 1307 then 134742527 else 671613439)) else (if i.val < 1310 then (if i.val < 1309 then 940048895 else 1573375) else (if i.val < 1311 then 135791103 else 672662015))))) else (if i.val < 1328 then (if i.val < 1320 then (if i.val < 1316 then (if i.val < 1314 then (if i.val < 1313 then 9961983 else 144179711) else (if i.val < 1315 then 3670527 else 137888255)) else (if i.val < 1318 then (if i.val < 1317 then 674759167 else 12059135) else (if i.val < 1319 then 146276863 else 7864831))) else (if i.val < 1324 then (if i.val < 1322 then (if i.val < 1321 then 142082559 else 678953471) else (if i.val < 1323 then 947388927 else 16253439)) else (if i.val < 1326 then (if i.val < 1325 then 150471167 else 687342079) else (if i.val < 1327 then 955777535 else 8703)))) else (if i.val < 1336 then (if i.val < 1332 then (if i.val < 1330 then (if i.val < 1329 then 134226431 else 671097343) else (if i.val < 1331 then 939532799 else 532991)) else (if i.val < 1334 then (if i.val < 1333 then 134750719 else 671621631) else (if i.val < 1335 then 940057087 else 57855))) else (if i.val < 1340 then (if i.val < 1338 then (if i.val < 1337 then 134275583 else 671146495) else (if i.val < 1339 then 939581951 else 1535)) else (if i.val < 1342 then (if i.val < 1341 then 134219263 else 671090175) else (if i.val < 1343 then 939525631 else 525823)))))) else (if i.val < 1376 then (if i.val < 1360 then (if i.val < 1352 then (if i.val < 1348 then (if i.val < 1346 then (if i.val < 1345 then 134743551 else 671614463) else (if i.val < 1347 then 940049919 else 591359)) else (if i.val < 1350 then (if i.val < 1349 then 134809087 else 671679999) else (if i.val < 1351 then 722431 else 134940159))) else (if i.val < 1356 then (if i.val < 1354 then (if i.val < 1353 then 671811071 else 9727) else (if i.val < 1355 then 134227455 else 671098367)) else (if i.val < 1358 then (if i.val < 1357 then 939533823 else 534015) else (if i.val < 1359 then 134751743 else 671622655)))) else (if i.val < 1368 then (if i.val < 1364 then (if i.val < 1362 then (if i.val < 1361 then 940058111 else 7679) else (if i.val < 1363 then 134225407 else 671096319)) else (if i.val < 1366 then (if i.val < 1365 then 939531775 else 15871) else (if i.val < 1367 then 134233599 else 671104511))) else (if i.val < 1372 then (if i.val < 1370 then (if i.val < 1369 then 939539967 else 65023) else (if i.val < 1371 then 134282751 else 671153663)) else (if i.val < 1374 then (if i.val < 1373 then 939589119 else 134218751) else (if i.val < 1375 then 671089663 else 939525119))))) else (if i.val < 1392 then (if i.val < 1384 then (if i.val < 1380 then (if i.val < 1378 then (if i.val < 1377 then 704644095 else 771752959) else (if i.val < 1379 then 1040188415 else 134743039)) else (if i.val < 1382 then (if i.val < 1381 then 671613951 else 940049407) else (if i.val < 1383 then 705168383 else 772277247))) else (if i.val < 1388 then (if i.val < 1386 then (if i.val < 1385 then 1040712703 else 135791615) else (if i.val < 1387 then 672662527 else 706216959)) else (if i.val < 1390 then (if i.val < 1389 then 773325823 else 144180223) else (if i.val < 1391 then 137888767 else 674759679)))) else (if i.val < 1400 then (if i.val < 1396 then (if i.val < 1394 then (if i.val < 1393 then 708314111 else 775422975) else (if i.val < 1395 then 146277375 else 142083071)) else (if i.val < 1398 then (if i.val < 1397 then 678953983 else 947389439) else (if i.val < 1399 then 712508415 else 779617279))) else (if i.val < 1404 then (if i.val < 1402 then (if i.val < 1401 then 1048052735 else 150471679) else (if i.val < 1403 then 687342591 else 788005887)) else (if i.val < 1406 then (if i.val < 1405 then 1056441343 else 134226943) else (if i.val < 1407 then 671097855 else 939533311)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 11 of `rowValue` covering candidate indices `1408` to `1466`. -/
def rowValueChunk11 (i : Fin 1467) : Nat := (if i.val < 1437 then (if i.val < 1422 then (if i.val < 1415 then (if i.val < 1411 then (if i.val < 1409 then 704652287 else (if i.val < 1410 then 134751231 else 671622143)) else (if i.val < 1413 then (if i.val < 1412 then 940057599 else 705176575) else (if i.val < 1414 then 134276095 else 671147007))) else (if i.val < 1418 then (if i.val < 1416 then 939582463 else (if i.val < 1417 then 704701439 else 771810303)) else (if i.val < 1420 then (if i.val < 1419 then 1040245759 else 804840447) else (if i.val < 1421 then 1073275903 else 134219775)))) else (if i.val < 1429 then (if i.val < 1425 then (if i.val < 1423 then 671090687 else (if i.val < 1424 then 939526143 else 704645119)) else (if i.val < 1427 then (if i.val < 1426 then 771753983 else 1040189439) else (if i.val < 1428 then 134744063 else 671614975))) else (if i.val < 1433 then (if i.val < 1431 then (if i.val < 1430 then 940050431 else 705169407) else (if i.val < 1432 then 772278271 else 1040713727)) else (if i.val < 1435 then (if i.val < 1434 then 134809599 else 671680511) else (if i.val < 1436 then 705234943 else 772343807))))) else (if i.val < 1452 then (if i.val < 1444 then (if i.val < 1440 then (if i.val < 1438 then 134940671 else (if i.val < 1439 then 671811583 else 705366015)) else (if i.val < 1442 then (if i.val < 1441 then 772474879 else 134227967) else (if i.val < 1443 then 671098879 else 939534335))) else (if i.val < 1448 then (if i.val < 1446 then (if i.val < 1445 then 704653311 else 134752255) else (if i.val < 1447 then 671623167 else 940058623)) else (if i.val < 1450 then (if i.val < 1449 then 705177599 else 134225919) else (if i.val < 1451 then 671096831 else 939532287)))) else (if i.val < 1459 then (if i.val < 1455 then (if i.val < 1453 then 704651263 else (if i.val < 1454 then 771760127 else 1040195583)) else (if i.val < 1457 then (if i.val < 1456 then 134234111 else 671105023) else (if i.val < 1458 then 939540479 else 704659455))) else (if i.val < 1463 then (if i.val < 1461 then (if i.val < 1460 then 134283263 else 671154175) else (if i.val < 1462 then 939589631 else 704708607)) else (if i.val < 1465 then (if i.val < 1464 then 771817471 else 1040252927) else (if i.val < 1466 then 1073610751 else 1073741823))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The natural-number encoding of each candidate, with the first coordinate as bit zero. -/
def rowValue (i : Fin 1467) : Nat := (if i.val < 768 then (if i.val < 384 then (if i.val < 128 then rowValueChunk0 i else (if i.val < 256 then rowValueChunk1 i else rowValueChunk2 i)) else (if i.val < 512 then rowValueChunk3 i else (if i.val < 640 then rowValueChunk4 i else rowValueChunk5 i))) else (if i.val < 1152 then (if i.val < 896 then rowValueChunk6 i else (if i.val < 1024 then rowValueChunk7 i else rowValueChunk8 i)) else (if i.val < 1280 then rowValueChunk9 i else (if i.val < 1408 then rowValueChunk10 i else rowValueChunk11 i))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The finite table of candidate assignments to the projected study coordinates. -/
def candidates (i : Fin 1467) (j : Fin 30) : Bool := (rowValue i).testBit j.val
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The inclusion of the ordered study coordinates into the full Boolean theory. -/
def projection (i : Fin 30) : Fin 113 := (if i.val < 15 then (if i.val < 7 then (if i.val < 3 then (if i.val < 1 then ⟨98, of_decide_eq_true rfl⟩ else (if i.val < 2 then ⟨99, of_decide_eq_true rfl⟩ else ⟨100, of_decide_eq_true rfl⟩)) else (if i.val < 5 then (if i.val < 4 then ⟨106, of_decide_eq_true rfl⟩ else ⟨46, of_decide_eq_true rfl⟩) else (if i.val < 6 then ⟨82, of_decide_eq_true rfl⟩ else ⟨17, of_decide_eq_true rfl⟩))) else (if i.val < 11 then (if i.val < 9 then (if i.val < 8 then ⟨70, of_decide_eq_true rfl⟩ else ⟨16, of_decide_eq_true rfl⟩) else (if i.val < 10 then ⟨76, of_decide_eq_true rfl⟩ else ⟨18, of_decide_eq_true rfl⟩)) else (if i.val < 13 then (if i.val < 12 then ⟨75, of_decide_eq_true rfl⟩ else ⟨4, of_decide_eq_true rfl⟩) else (if i.val < 14 then ⟨65, of_decide_eq_true rfl⟩ else ⟨66, of_decide_eq_true rfl⟩)))) else (if i.val < 22 then (if i.val < 18 then (if i.val < 16 then ⟨63, of_decide_eq_true rfl⟩ else (if i.val < 17 then ⟨6, of_decide_eq_true rfl⟩ else ⟨49, of_decide_eq_true rfl⟩)) else (if i.val < 20 then (if i.val < 19 then ⟨95, of_decide_eq_true rfl⟩ else ⟨102, of_decide_eq_true rfl⟩) else (if i.val < 21 then ⟨101, of_decide_eq_true rfl⟩ else ⟨103, of_decide_eq_true rfl⟩))) else (if i.val < 26 then (if i.val < 24 then (if i.val < 23 then ⟨110, of_decide_eq_true rfl⟩ else ⟨84, of_decide_eq_true rfl⟩) else (if i.val < 25 then ⟨32, of_decide_eq_true rfl⟩ else ⟨69, of_decide_eq_true rfl⟩)) else (if i.val < 28 then (if i.val < 27 then ⟨15, of_decide_eq_true rfl⟩ else ⟨29, of_decide_eq_true rfl⟩) else (if i.val < 29 then ⟨13, of_decide_eq_true rfl⟩ else ⟨74, of_decide_eq_true rfl⟩)))))
end
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The clauses of the encoded Boolean theory, indexed in certificate order. -/
noncomputable def clauses (i : Fin 753) : List (Literal 113) := (if i.val < 376 then (if i.val < 188 then (if i.val < 94 then (if i.val < 47 then (if i.val < 23 then (if i.val < 11 then (if i.val < 5 then (if i.val < 2 then (if i.val < 1 then [(⟨0, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨0, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]) else (if i.val < 3 then [(⟨1, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 4 then [(⟨1, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨1, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 8 then (if i.val < 6 then [(⟨1, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else (if i.val < 7 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)])) else (if i.val < 9 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false)] else (if i.val < 10 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true), (⟨36, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 17 then (if i.val < 14 then (if i.val < 12 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 13 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])) else (if i.val < 15 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 16 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 20 then (if i.val < 18 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else (if i.val < 19 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)])) else (if i.val < 21 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, false)] else (if i.val < 22 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 35 then (if i.val < 29 then (if i.val < 26 then (if i.val < 24 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, true)] else (if i.val < 25 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)])) else (if i.val < 27 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true), (⟨84, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 28 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true), (⟨84, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true), (⟨16, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 32 then (if i.val < 30 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 31 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)])) else (if i.val < 33 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else (if i.val < 34 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 41 then (if i.val < 38 then (if i.val < 36 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else (if i.val < 37 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨9, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)])) else (if i.val < 39 then [(⟨9, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true), (⟨10, of_decide_eq_true rfl⟩, true)] else (if i.val < 40 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 44 then (if i.val < 42 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false)] else (if i.val < 43 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)])) else (if i.val < 45 then [(⟨12, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false)] else (if i.val < 46 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 70 then (if i.val < 58 then (if i.val < 52 then (if i.val < 49 then (if i.val < 48 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)]) else (if i.val < 50 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else (if i.val < 51 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 55 then (if i.val < 53 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else (if i.val < 54 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)])) else (if i.val < 56 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else (if i.val < 57 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 64 then (if i.val < 61 then (if i.val < 59 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, false)] else (if i.val < 60 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)])) else (if i.val < 62 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else (if i.val < 63 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, false)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 67 then (if i.val < 65 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else (if i.val < 66 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 68 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else (if i.val < 69 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 82 then (if i.val < 76 then (if i.val < 73 then (if i.val < 71 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 72 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 74 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else (if i.val < 75 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 79 then (if i.val < 77 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else (if i.val < 78 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)])) else (if i.val < 80 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else (if i.val < 81 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨23, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, false)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨0, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 88 then (if i.val < 85 then (if i.val < 83 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨83, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else (if i.val < 84 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)])) else (if i.val < 86 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else (if i.val < 87 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 91 then (if i.val < 89 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else (if i.val < 90 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 92 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else (if i.val < 93 then [(⟨17, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else [(⟨17, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 141 then (if i.val < 117 then (if i.val < 105 then (if i.val < 99 then (if i.val < 96 then (if i.val < 95 then [(⟨17, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨17, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]) else (if i.val < 97 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else (if i.val < 98 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, false)] else [(⟨18, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 102 then (if i.val < 100 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else (if i.val < 101 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨18, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])) else (if i.val < 103 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else (if i.val < 104 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨18, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 111 then (if i.val < 108 then (if i.val < 106 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else (if i.val < 107 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨18, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)])) else (if i.val < 109 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 110 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 114 then (if i.val < 112 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else (if i.val < 113 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨18, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, false)])) else (if i.val < 115 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, false)] else (if i.val < 116 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨18, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 129 then (if i.val < 123 then (if i.val < 120 then (if i.val < 118 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨97, of_decide_eq_true rfl⟩, true)] else (if i.val < 119 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨18, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)])) else (if i.val < 121 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else (if i.val < 122 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, false)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 126 then (if i.val < 124 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false)] else (if i.val < 125 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false)] else [(⟨20, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)])) else (if i.val < 127 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else (if i.val < 128 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 135 then (if i.val < 132 then (if i.val < 130 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 131 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)])) else (if i.val < 133 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else (if i.val < 134 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 138 then (if i.val < 136 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else (if i.val < 137 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)])) else (if i.val < 139 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else (if i.val < 140 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 164 then (if i.val < 152 then (if i.val < 146 then (if i.val < 143 then (if i.val < 142 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)]) else (if i.val < 144 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else (if i.val < 145 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 149 then (if i.val < 147 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else (if i.val < 148 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)])) else (if i.val < 150 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else (if i.val < 151 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 158 then (if i.val < 155 then (if i.val < 153 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 154 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 156 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else (if i.val < 157 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 161 then (if i.val < 159 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)] else (if i.val < 160 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)])) else (if i.val < 162 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 163 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 176 then (if i.val < 170 then (if i.val < 167 then (if i.val < 165 then [(⟨32, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 166 then [(⟨32, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)])) else (if i.val < 168 then [(⟨32, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else (if i.val < 169 then [(⟨32, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, false)] else [(⟨32, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 173 then (if i.val < 171 then [(⟨32, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)] else (if i.val < 172 then [(⟨32, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 174 then [(⟨32, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 175 then [(⟨32, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 182 then (if i.val < 179 then (if i.val < 177 then [(⟨32, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else (if i.val < 178 then [(⟨32, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)])) else (if i.val < 180 then [(⟨32, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else (if i.val < 181 then [(⟨32, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 185 then (if i.val < 183 then [(⟨32, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else (if i.val < 184 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])) else (if i.val < 186 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else (if i.val < 187 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 282 then (if i.val < 235 then (if i.val < 211 then (if i.val < 199 then (if i.val < 193 then (if i.val < 190 then (if i.val < 189 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨33, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)]) else (if i.val < 191 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else (if i.val < 192 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨33, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 196 then (if i.val < 194 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else (if i.val < 195 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨33, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true), (⟨51, of_decide_eq_true rfl⟩, true)])) else (if i.val < 197 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true), (⟨19, of_decide_eq_true rfl⟩, true)] else (if i.val < 198 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨33, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 205 then (if i.val < 202 then (if i.val < 200 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else (if i.val < 201 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 203 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨23, of_decide_eq_true rfl⟩, true)] else (if i.val < 204 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨62, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 208 then (if i.val < 206 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 207 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨13, of_decide_eq_true rfl⟩, false)])) else (if i.val < 209 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else (if i.val < 210 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 223 then (if i.val < 217 then (if i.val < 214 then (if i.val < 212 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true), (⟨83, of_decide_eq_true rfl⟩, false)] else (if i.val < 213 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)])) else (if i.val < 215 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 216 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 220 then (if i.val < 218 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else (if i.val < 219 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])) else (if i.val < 221 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else (if i.val < 222 then [(⟨37, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨37, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 229 then (if i.val < 226 then (if i.val < 224 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else (if i.val < 225 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])) else (if i.val < 227 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else (if i.val < 228 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 232 then (if i.val < 230 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else (if i.val < 231 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)])) else (if i.val < 233 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else (if i.val < 234 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 258 then (if i.val < 246 then (if i.val < 240 then (if i.val < 237 then (if i.val < 236 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 238 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else (if i.val < 239 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 243 then (if i.val < 241 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, true)] else (if i.val < 242 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)])) else (if i.val < 244 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 245 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 252 then (if i.val < 249 then (if i.val < 247 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 248 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])) else (if i.val < 250 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else (if i.val < 251 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 255 then (if i.val < 253 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 254 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)])) else (if i.val < 256 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else (if i.val < 257 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 270 then (if i.val < 264 then (if i.val < 261 then (if i.val < 259 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 260 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)])) else (if i.val < 262 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else (if i.val < 263 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨54, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 267 then (if i.val < 265 then [(⟨54, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 266 then [(⟨54, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)])) else (if i.val < 268 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else (if i.val < 269 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 276 then (if i.val < 273 then (if i.val < 271 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else (if i.val < 272 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)])) else (if i.val < 274 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 275 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 279 then (if i.val < 277 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else (if i.val < 278 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)])) else (if i.val < 280 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else (if i.val < 281 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 329 then (if i.val < 305 then (if i.val < 293 then (if i.val < 287 then (if i.val < 284 then (if i.val < 283 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)]) else (if i.val < 285 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else (if i.val < 286 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨58, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 290 then (if i.val < 288 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else (if i.val < 289 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨58, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)])) else (if i.val < 291 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else (if i.val < 292 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨58, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 299 then (if i.val < 296 then (if i.val < 294 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 295 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨58, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)])) else (if i.val < 297 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 298 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 302 then (if i.val < 300 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false)] else (if i.val < 301 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false)] else [(⟨59, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 303 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true), (⟨110, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨23, of_decide_eq_true rfl⟩, true)] else (if i.val < 304 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true), (⟨110, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true), (⟨110, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨83, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 317 then (if i.val < 311 then (if i.val < 308 then (if i.val < 306 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 307 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨61, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)])) else (if i.val < 309 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 310 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 314 then (if i.val < 312 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 313 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])) else (if i.val < 315 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 316 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨18, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 323 then (if i.val < 320 then (if i.val < 318 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 319 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)])) else (if i.val < 321 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else (if i.val < 322 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 326 then (if i.val < 324 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else (if i.val < 325 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨63, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)])) else (if i.val < 327 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else (if i.val < 328 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 352 then (if i.val < 340 then (if i.val < 334 then (if i.val < 331 then (if i.val < 330 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 332 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 333 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 337 then (if i.val < 335 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else (if i.val < 336 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)])) else (if i.val < 338 then [(⟨66, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else (if i.val < 339 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 346 then (if i.val < 343 then (if i.val < 341 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else (if i.val < 342 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])) else (if i.val < 344 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else (if i.val < 345 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 349 then (if i.val < 347 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else (if i.val < 348 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)])) else (if i.val < 350 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 351 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 364 then (if i.val < 358 then (if i.val < 355 then (if i.val < 353 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, false)] else (if i.val < 354 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, false)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)])) else (if i.val < 356 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, false)] else (if i.val < 357 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, false)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 361 then (if i.val < 359 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, false)] else (if i.val < 360 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, false)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)])) else (if i.val < 362 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 363 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 370 then (if i.val < 367 then (if i.val < 365 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else (if i.val < 366 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)])) else (if i.val < 368 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else (if i.val < 369 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true), (⟨91, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 373 then (if i.val < 371 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true), (⟨62, of_decide_eq_true rfl⟩, true)] else (if i.val < 372 then [(⟨99, of_decide_eq_true rfl⟩, true), (⟨6, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true), (⟨16, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, true), (⟨6, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true), (⟨40, of_decide_eq_true rfl⟩, true)])) else (if i.val < 374 then [(⟨99, of_decide_eq_true rfl⟩, true), (⟨6, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true), (⟨65, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else (if i.val < 375 then [(⟨99, of_decide_eq_true rfl⟩, true), (⟨6, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true), (⟨65, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, true), (⟨6, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true), (⟨75, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 564 then (if i.val < 470 then (if i.val < 423 then (if i.val < 399 then (if i.val < 387 then (if i.val < 381 then (if i.val < 378 then (if i.val < 377 then [(⟨99, of_decide_eq_true rfl⟩, true), (⟨6, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true), (⟨75, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)]) else (if i.val < 379 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else (if i.val < 380 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨73, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 384 then (if i.val < 382 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 383 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨73, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)])) else (if i.val < 385 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 386 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨73, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 393 then (if i.val < 390 then (if i.val < 388 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 389 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else [(⟨73, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)])) else (if i.val < 391 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else (if i.val < 392 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 396 then (if i.val < 394 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else (if i.val < 395 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)])) else (if i.val < 397 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 398 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨75, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 411 then (if i.val < 405 then (if i.val < 402 then (if i.val < 400 then [(⟨75, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else (if i.val < 401 then [(⟨75, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨75, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true), (⟨104, of_decide_eq_true rfl⟩, true)])) else (if i.val < 403 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else (if i.val < 404 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 408 then (if i.val < 406 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else (if i.val < 407 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true), (⟨42, of_decide_eq_true rfl⟩, false)] else [(⟨17, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)])) else (if i.val < 409 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else (if i.val < 410 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 417 then (if i.val < 414 then (if i.val < 412 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 413 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 415 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else (if i.val < 416 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 420 then (if i.val < 418 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else (if i.val < 419 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)])) else (if i.val < 421 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else (if i.val < 422 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 446 then (if i.val < 434 then (if i.val < 428 then (if i.val < 425 then (if i.val < 424 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 426 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else (if i.val < 427 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 431 then (if i.val < 429 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else (if i.val < 430 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)])) else (if i.val < 432 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else (if i.val < 433 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 440 then (if i.val < 437 then (if i.val < 435 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 436 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨20, of_decide_eq_true rfl⟩, false)])) else (if i.val < 438 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨49, of_decide_eq_true rfl⟩, false)] else (if i.val < 439 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨42, of_decide_eq_true rfl⟩, false)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨0, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 443 then (if i.val < 441 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 442 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)])) else (if i.val < 444 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else (if i.val < 445 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 458 then (if i.val < 452 then (if i.val < 449 then (if i.val < 447 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else (if i.val < 448 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)])) else (if i.val < 450 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 451 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 455 then (if i.val < 453 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else (if i.val < 454 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)])) else (if i.val < 456 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else (if i.val < 457 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 464 then (if i.val < 461 then (if i.val < 459 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else (if i.val < 460 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)])) else (if i.val < 462 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else (if i.val < 463 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 467 then (if i.val < 465 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else (if i.val < 466 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)])) else (if i.val < 468 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else (if i.val < 469 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 517 then (if i.val < 493 then (if i.val < 481 then (if i.val < 475 then (if i.val < 472 then (if i.val < 471 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true), (⟨51, of_decide_eq_true rfl⟩, true)]) else (if i.val < 473 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else (if i.val < 474 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 478 then (if i.val < 476 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 477 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)])) else (if i.val < 479 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else (if i.val < 480 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 487 then (if i.val < 484 then (if i.val < 482 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false)] else (if i.val < 483 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false)])) else (if i.val < 485 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else (if i.val < 486 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 490 then (if i.val < 488 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)] else (if i.val < 489 then [(⟨93, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨93, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)])) else (if i.val < 491 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 492 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 505 then (if i.val < 499 then (if i.val < 496 then (if i.val < 494 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, true)] else (if i.val < 495 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)])) else (if i.val < 497 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else (if i.val < 498 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 502 then (if i.val < 500 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else (if i.val < 501 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)])) else (if i.val < 503 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else (if i.val < 504 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 511 then (if i.val < 508 then (if i.val < 506 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 507 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])) else (if i.val < 509 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else (if i.val < 510 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 514 then (if i.val < 512 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else (if i.val < 513 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)])) else (if i.val < 515 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 516 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, false)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 540 then (if i.val < 528 then (if i.val < 522 then (if i.val < 519 then (if i.val < 518 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)]) else (if i.val < 520 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else (if i.val < 521 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 525 then (if i.val < 523 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else (if i.val < 524 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)])) else (if i.val < 526 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else (if i.val < 527 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨102, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 534 then (if i.val < 531 then (if i.val < 529 then [(⟨102, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else (if i.val < 530 then [(⟨102, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)])) else (if i.val < 532 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 533 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 537 then (if i.val < 535 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true), (⟨16, of_decide_eq_true rfl⟩, true)] else (if i.val < 536 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)])) else (if i.val < 538 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else (if i.val < 539 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 552 then (if i.val < 546 then (if i.val < 543 then (if i.val < 541 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 542 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)])) else (if i.val < 544 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 545 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 549 then (if i.val < 547 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else (if i.val < 548 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])) else (if i.val < 550 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else (if i.val < 551 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 558 then (if i.val < 555 then (if i.val < 553 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else (if i.val < 554 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨61, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)])) else (if i.val < 556 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else (if i.val < 557 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 561 then (if i.val < 559 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else (if i.val < 560 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)])) else (if i.val < 562 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 563 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 658 then (if i.val < 611 then (if i.val < 587 then (if i.val < 575 then (if i.val < 569 then (if i.val < 566 then (if i.val < 565 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)]) else (if i.val < 567 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else (if i.val < 568 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 572 then (if i.val < 570 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false)] else (if i.val < 571 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])) else (if i.val < 573 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else (if i.val < 574 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 581 then (if i.val < 578 then (if i.val < 576 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false)] else (if i.val < 577 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 579 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)] else (if i.val < 580 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 584 then (if i.val < 582 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else (if i.val < 583 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)])) else (if i.val < 585 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 586 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 599 then (if i.val < 593 then (if i.val < 590 then (if i.val < 588 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else (if i.val < 589 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)])) else (if i.val < 591 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else (if i.val < 592 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 596 then (if i.val < 594 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 595 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)])) else (if i.val < 597 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 598 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 605 then (if i.val < 602 then (if i.val < 600 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 601 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])) else (if i.val < 603 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false)] else (if i.val < 604 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 608 then (if i.val < 606 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else (if i.val < 607 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])) else (if i.val < 609 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 610 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 634 then (if i.val < 622 then (if i.val < 616 then (if i.val < 613 then (if i.val < 612 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]) else (if i.val < 614 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else (if i.val < 615 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 619 then (if i.val < 617 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else (if i.val < 618 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)])) else (if i.val < 620 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else (if i.val < 621 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 628 then (if i.val < 625 then (if i.val < 623 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else (if i.val < 624 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)])) else (if i.val < 626 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 627 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 631 then (if i.val < 629 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else (if i.val < 630 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)])) else (if i.val < 632 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else (if i.val < 633 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 646 then (if i.val < 640 then (if i.val < 637 then (if i.val < 635 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else (if i.val < 636 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)])) else (if i.val < 638 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else (if i.val < 639 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 643 then (if i.val < 641 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else (if i.val < 642 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)])) else (if i.val < 644 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else (if i.val < 645 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 652 then (if i.val < 649 then (if i.val < 647 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else (if i.val < 648 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 650 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else (if i.val < 651 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 655 then (if i.val < 653 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 654 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)])) else (if i.val < 656 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else (if i.val < 657 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 705 then (if i.val < 681 then (if i.val < 669 then (if i.val < 663 then (if i.val < 660 then (if i.val < 659 then [(⟨41, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)]) else (if i.val < 661 then [(⟨88, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 662 then [(⟨61, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 666 then (if i.val < 664 then [(⟨100, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 665 then [(⟨13, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)])) else (if i.val < 667 then [(⟨28, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 668 then [(⟨90, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 675 then (if i.val < 672 then (if i.val < 670 then [(⟨98, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 671 then [(⟨99, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)])) else (if i.val < 673 then [(⟨82, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 674 then [(⟨17, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 678 then (if i.val < 676 then [(⟨16, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 677 then [(⟨76, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨18, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)])) else (if i.val < 679 then [(⟨75, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 680 then [(⟨65, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨66, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 693 then (if i.val < 687 then (if i.val < 684 then (if i.val < 682 then [(⟨101, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 683 then [(⟨103, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)])) else (if i.val < 685 then [(⟨60, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 686 then [(⟨22, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 690 then (if i.val < 688 then [(⟨46, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 689 then [(⟨87, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)])) else (if i.val < 691 then [(⟨67, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 692 then [(⟨93, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 699 then (if i.val < 696 then (if i.val < 694 then [(⟨30, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 695 then [(⟨57, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)])) else (if i.val < 697 then [(⟨95, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 698 then [(⟨102, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 702 then (if i.val < 700 then [(⟨84, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 701 then [(⟨15, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)])) else (if i.val < 703 then [(⟨1, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 704 then [(⟨52, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 729 then (if i.val < 717 then (if i.val < 711 then (if i.val < 708 then (if i.val < 706 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 707 then [(⟨41, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)])) else (if i.val < 709 then [(⟨88, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 710 then [(⟨61, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 714 then (if i.val < 712 then [(⟨100, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 713 then [(⟨13, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)])) else (if i.val < 715 then [(⟨28, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 716 then [(⟨90, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 723 then (if i.val < 720 then (if i.val < 718 then [(⟨98, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 719 then [(⟨99, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)])) else (if i.val < 721 then [(⟨82, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 722 then [(⟨17, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 726 then (if i.val < 724 then [(⟨16, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 725 then [(⟨76, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨18, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)])) else (if i.val < 727 then [(⟨75, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 728 then [(⟨65, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨66, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 741 then (if i.val < 735 then (if i.val < 732 then (if i.val < 730 then [(⟨101, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 731 then [(⟨103, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)])) else (if i.val < 733 then [(⟨60, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 734 then [(⟨22, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 738 then (if i.val < 736 then [(⟨46, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 737 then [(⟨87, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)])) else (if i.val < 739 then [(⟨67, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 740 then [(⟨93, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 747 then (if i.val < 744 then (if i.val < 742 then [(⟨30, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 743 then [(⟨57, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)])) else (if i.val < 745 then [(⟨95, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 746 then [(⟨102, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 750 then (if i.val < 748 then [(⟨84, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 749 then [(⟨15, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨1, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)])) else (if i.val < 751 then [(⟨52, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 752 then [(⟨3, of_decide_eq_true rfl⟩, true), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)]))))))))))
/-- The coverage subtree at node 17; `checked17` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert17 : Certificate 113 1467 753 := (.reject ⟨662, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked17 : Certificate.checkMask projection candidates clauses 0 2688924609990063900383322424000512 cert17 = true := by
  decide +kernel
/-- The coverage subtree at node 19; `checked19` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert19 : Certificate 113 1467 753 := (.reject ⟨710, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked19 : Certificate.checkMask projection candidates clauses 2596148429267413814265248164610048 5285073039257477714648570588610560 cert19 = true := by
  decide +kernel
/-- The coverage subtree at node 40; `checked40` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert40 : Certificate 113 1467 753 := (.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨0, of_decide_eq_true rfl⟩)
(.accept ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨4, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨8, of_decide_eq_true rfl⟩)
(.accept ⟨12, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨5, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨9, of_decide_eq_true rfl⟩)
(.accept ⟨13, of_decide_eq_true rfl⟩)))))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨2, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨6, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨10, of_decide_eq_true rfl⟩)
(.accept ⟨14, of_decide_eq_true rfl⟩))))
(.reject ⟨470, of_decide_eq_true rfl⟩)))))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨391, of_decide_eq_true rfl⟩)))
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨477, of_decide_eq_true rfl⟩)
(.accept ⟨478, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨485, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨493, of_decide_eq_true rfl⟩)
(.accept ⟨501, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨486, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨494, of_decide_eq_true rfl⟩)
(.accept ⟨502, of_decide_eq_true rfl⟩)))))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨479, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨487, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨495, of_decide_eq_true rfl⟩)
(.accept ⟨503, of_decide_eq_true rfl⟩))))
(.reject ⟨470, of_decide_eq_true rfl⟩)))))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨391, of_decide_eq_true rfl⟩)))
(.reject ⟨409, of_decide_eq_true rfl⟩)))
(.reject ⟨402, of_decide_eq_true rfl⟩))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨96, of_decide_eq_true rfl⟩)
(.accept ⟨169, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨97, of_decide_eq_true rfl⟩)
(.accept ⟨170, of_decide_eq_true rfl⟩))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩))
(.reject ⟨260, of_decide_eq_true rfl⟩))
(.reject ⟨146, of_decide_eq_true rfl⟩))
(.reject ⟨308, of_decide_eq_true rfl⟩))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨100, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨104, of_decide_eq_true rfl⟩)
(.accept ⟨108, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨173, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨177, of_decide_eq_true rfl⟩)
(.accept ⟨181, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨101, of_decide_eq_true rfl⟩)
(.accept ⟨174, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨105, of_decide_eq_true rfl⟩)
(.accept ⟨109, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨178, of_decide_eq_true rfl⟩)
(.accept ⟨182, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩))
(.reject ⟨260, of_decide_eq_true rfl⟩))
(.reject ⟨146, of_decide_eq_true rfl⟩))
(.reject ⟨308, of_decide_eq_true rfl⟩)))))
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨625, of_decide_eq_true rfl⟩)
(.accept ⟨726, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨626, of_decide_eq_true rfl⟩)
(.accept ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩))
(.reject ⟨260, of_decide_eq_true rfl⟩))
(.reject ⟨146, of_decide_eq_true rfl⟩))
(.reject ⟨308, of_decide_eq_true rfl⟩))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨633, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨641, of_decide_eq_true rfl⟩)
(.accept ⟨649, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨734, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨738, of_decide_eq_true rfl⟩)
(.accept ⟨746, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨634, of_decide_eq_true rfl⟩)
(.accept ⟨735, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨642, of_decide_eq_true rfl⟩)
(.accept ⟨650, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨739, of_decide_eq_true rfl⟩)
(.accept ⟨747, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩))
(.reject ⟨260, of_decide_eq_true rfl⟩))
(.reject ⟨146, of_decide_eq_true rfl⟩))
(.reject ⟨308, of_decide_eq_true rfl⟩))))))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨245, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨98, of_decide_eq_true rfl⟩)
(.accept ⟨171, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨102, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨106, of_decide_eq_true rfl⟩)
(.accept ⟨110, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨175, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨179, of_decide_eq_true rfl⟩)
(.accept ⟨183, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨627, of_decide_eq_true rfl⟩)
(.accept ⟨728, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨635, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨643, of_decide_eq_true rfl⟩)
(.accept ⟨651, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨736, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨740, of_decide_eq_true rfl⟩)
(.accept ⟨748, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩)))))
(.reject ⟨470, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))))
(.reject ⟨153, of_decide_eq_true rfl⟩))))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨367, of_decide_eq_true rfl⟩)))
(.reject ⟨541, of_decide_eq_true rfl⟩))
(.reject ⟨256, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨493, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.reject ⟨398, of_decide_eq_true rfl⟩))
(.reject ⟨240, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked40 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493830144 1439657443825971108438156985688132 cert40 = true := by
  decide +kernel
/-- The coverage subtree at node 43; `checked43` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert43 : Certificate 113 1467 753 := (.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨16, of_decide_eq_true rfl⟩)
(.accept ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨32, of_decide_eq_true rfl⟩)
(.accept ⟨40, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨64, of_decide_eq_true rfl⟩)
(.accept ⟨72, of_decide_eq_true rfl⟩))))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨17, of_decide_eq_true rfl⟩)
(.accept ⟨25, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨33, of_decide_eq_true rfl⟩)
(.accept ⟨41, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨65, of_decide_eq_true rfl⟩)
(.accept ⟨73, of_decide_eq_true rfl⟩)))))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨20, of_decide_eq_true rfl⟩)
(.accept ⟨28, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨36, of_decide_eq_true rfl⟩)
(.accept ⟨44, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨68, of_decide_eq_true rfl⟩)
(.accept ⟨76, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨21, of_decide_eq_true rfl⟩)
(.accept ⟨29, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨37, of_decide_eq_true rfl⟩)
(.accept ⟨45, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨69, of_decide_eq_true rfl⟩)
(.accept ⟨77, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨48, of_decide_eq_true rfl⟩)
(.accept ⟨56, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨80, of_decide_eq_true rfl⟩)
(.accept ⟨88, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨49, of_decide_eq_true rfl⟩)
(.accept ⟨57, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨81, of_decide_eq_true rfl⟩)
(.accept ⟨89, of_decide_eq_true rfl⟩))))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨52, of_decide_eq_true rfl⟩)
(.accept ⟨60, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨84, of_decide_eq_true rfl⟩)
(.accept ⟨92, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨53, of_decide_eq_true rfl⟩)
(.accept ⟨61, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨85, of_decide_eq_true rfl⟩)
(.accept ⟨93, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨18, of_decide_eq_true rfl⟩)
(.accept ⟨26, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨34, of_decide_eq_true rfl⟩)
(.accept ⟨42, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨66, of_decide_eq_true rfl⟩)
(.accept ⟨74, of_decide_eq_true rfl⟩))))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨22, of_decide_eq_true rfl⟩)
(.accept ⟨30, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨38, of_decide_eq_true rfl⟩)
(.accept ⟨46, of_decide_eq_true rfl⟩)))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨16, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨70, of_decide_eq_true rfl⟩)
(.accept ⟨78, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨50, of_decide_eq_true rfl⟩)
(.accept ⟨58, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨82, of_decide_eq_true rfl⟩)
(.accept ⟨90, of_decide_eq_true rfl⟩)))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨54, of_decide_eq_true rfl⟩)
(.accept ⟨62, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨86, of_decide_eq_true rfl⟩)
(.accept ⟨94, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))))))))
(.reject ⟨470, of_decide_eq_true rfl⟩)))
(.reject ⟨216, of_decide_eq_true rfl⟩)))
(.reject ⟨160, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨391, of_decide_eq_true rfl⟩)))
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨505, of_decide_eq_true rfl⟩)
(.accept ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨543, of_decide_eq_true rfl⟩)
(.accept ⟨555, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨593, of_decide_eq_true rfl⟩)
(.accept ⟨601, of_decide_eq_true rfl⟩))))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨506, of_decide_eq_true rfl⟩)
(.accept ⟨532, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨544, of_decide_eq_true rfl⟩)
(.accept ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨594, of_decide_eq_true rfl⟩)
(.accept ⟨602, of_decide_eq_true rfl⟩)))))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨512, of_decide_eq_true rfl⟩)
(.accept ⟨535, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨547, of_decide_eq_true rfl⟩)
(.accept ⟨559, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨597, of_decide_eq_true rfl⟩)
(.accept ⟨605, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨513, of_decide_eq_true rfl⟩)
(.accept ⟨536, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨548, of_decide_eq_true rfl⟩)
(.accept ⟨560, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨598, of_decide_eq_true rfl⟩)
(.accept ⟨606, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨567, of_decide_eq_true rfl⟩)
(.accept ⟨585, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨609, of_decide_eq_true rfl⟩)
(.accept ⟨617, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨568, of_decide_eq_true rfl⟩)
(.accept ⟨586, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨610, of_decide_eq_true rfl⟩)
(.accept ⟨618, of_decide_eq_true rfl⟩))))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨571, of_decide_eq_true rfl⟩)
(.accept ⟨589, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨613, of_decide_eq_true rfl⟩)
(.accept ⟨621, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨572, of_decide_eq_true rfl⟩)
(.accept ⟨590, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨614, of_decide_eq_true rfl⟩)
(.accept ⟨622, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨507, of_decide_eq_true rfl⟩)
(.accept ⟨533, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨545, of_decide_eq_true rfl⟩)
(.accept ⟨557, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨595, of_decide_eq_true rfl⟩)
(.accept ⟨603, of_decide_eq_true rfl⟩))))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨514, of_decide_eq_true rfl⟩)
(.accept ⟨537, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨549, of_decide_eq_true rfl⟩)
(.accept ⟨561, of_decide_eq_true rfl⟩)))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨16, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨599, of_decide_eq_true rfl⟩)
(.accept ⟨607, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨569, of_decide_eq_true rfl⟩)
(.accept ⟨587, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨611, of_decide_eq_true rfl⟩)
(.accept ⟨619, of_decide_eq_true rfl⟩)))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨573, of_decide_eq_true rfl⟩)
(.accept ⟨591, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨615, of_decide_eq_true rfl⟩)
(.accept ⟨623, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))))))))
(.reject ⟨470, of_decide_eq_true rfl⟩)))
(.reject ⟨216, of_decide_eq_true rfl⟩)))
(.reject ⟨160, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨391, of_decide_eq_true rfl⟩)))
(.reject ⟨409, of_decide_eq_true rfl⟩)))
(.reject ⟨540, of_decide_eq_true rfl⟩))
(.reject ⟨402, of_decide_eq_true rfl⟩))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked43 : Certificate.checkMask projection candidates clauses 7788445287802241442795744494092288 1439657443827151700058908756467780 cert43 = true := by
  decide +kernel
/-- The coverage subtree at node 44; `checked44` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert44 : Certificate 113 1467 753 := (.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨112, of_decide_eq_true rfl⟩)
(.accept ⟨116, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨120, of_decide_eq_true rfl⟩)
(.accept ⟨127, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨141, of_decide_eq_true rfl⟩)
(.accept ⟨148, of_decide_eq_true rfl⟩))))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨185, of_decide_eq_true rfl⟩)
(.accept ⟨189, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨193, of_decide_eq_true rfl⟩)
(.accept ⟨200, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨215, of_decide_eq_true rfl⟩)
(.accept ⟨222, of_decide_eq_true rfl⟩))))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨113, of_decide_eq_true rfl⟩)
(.accept ⟨117, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨186, of_decide_eq_true rfl⟩)
(.accept ⟨190, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨121, of_decide_eq_true rfl⟩)
(.accept ⟨128, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨142, of_decide_eq_true rfl⟩)
(.accept ⟨149, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨194, of_decide_eq_true rfl⟩)
(.accept ⟨201, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨216, of_decide_eq_true rfl⟩)
(.accept ⟨223, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩))
(.reject ⟨260, of_decide_eq_true rfl⟩))
(.reject ⟨308, of_decide_eq_true rfl⟩))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨134, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨155, of_decide_eq_true rfl⟩)
(.accept ⟨162, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨207, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨229, of_decide_eq_true rfl⟩)
(.accept ⟨236, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨135, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨156, of_decide_eq_true rfl⟩)
(.accept ⟨163, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨208, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨230, of_decide_eq_true rfl⟩)
(.accept ⟨237, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩))
(.reject ⟨260, of_decide_eq_true rfl⟩))
(.reject ⟨308, of_decide_eq_true rfl⟩)))))))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨653, of_decide_eq_true rfl⟩)
(.accept ⟨662, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨666, of_decide_eq_true rfl⟩)
(.accept ⟨678, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨698, of_decide_eq_true rfl⟩)
(.accept ⟨705, of_decide_eq_true rfl⟩))))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨750, of_decide_eq_true rfl⟩)
(.accept ⟨757, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨761, of_decide_eq_true rfl⟩)
(.accept ⟨773, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨792, of_decide_eq_true rfl⟩)
(.accept ⟨799, of_decide_eq_true rfl⟩))))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨654, of_decide_eq_true rfl⟩)
(.accept ⟨663, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨751, of_decide_eq_true rfl⟩)
(.accept ⟨758, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨667, of_decide_eq_true rfl⟩)
(.accept ⟨679, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨699, of_decide_eq_true rfl⟩)
(.accept ⟨706, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨762, of_decide_eq_true rfl⟩)
(.accept ⟨774, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨793, of_decide_eq_true rfl⟩)
(.accept ⟨800, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩))
(.reject ⟨260, of_decide_eq_true rfl⟩))
(.reject ⟨308, of_decide_eq_true rfl⟩))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨688, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨712, of_decide_eq_true rfl⟩)
(.accept ⟨719, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨780, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨806, of_decide_eq_true rfl⟩)
(.accept ⟨813, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨689, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨713, of_decide_eq_true rfl⟩)
(.accept ⟨720, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨781, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨807, of_decide_eq_true rfl⟩)
(.accept ⟨814, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩))
(.reject ⟨260, of_decide_eq_true rfl⟩))
(.reject ⟨308, of_decide_eq_true rfl⟩))))))))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨245, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨114, of_decide_eq_true rfl⟩)
(.accept ⟨118, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨122, of_decide_eq_true rfl⟩)
(.accept ⟨129, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨143, of_decide_eq_true rfl⟩)
(.accept ⟨150, of_decide_eq_true rfl⟩))))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨187, of_decide_eq_true rfl⟩)
(.accept ⟨191, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨195, of_decide_eq_true rfl⟩)
(.accept ⟨202, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨217, of_decide_eq_true rfl⟩)
(.accept ⟨224, of_decide_eq_true rfl⟩))))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨136, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨157, of_decide_eq_true rfl⟩)
(.accept ⟨164, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨209, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨231, of_decide_eq_true rfl⟩)
(.accept ⟨238, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩))))))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨655, of_decide_eq_true rfl⟩)
(.accept ⟨664, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨668, of_decide_eq_true rfl⟩)
(.accept ⟨680, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨700, of_decide_eq_true rfl⟩)
(.accept ⟨707, of_decide_eq_true rfl⟩))))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨752, of_decide_eq_true rfl⟩)
(.accept ⟨759, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨763, of_decide_eq_true rfl⟩)
(.accept ⟨775, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨794, of_decide_eq_true rfl⟩)
(.accept ⟨801, of_decide_eq_true rfl⟩))))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨690, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨714, of_decide_eq_true rfl⟩)
(.accept ⟨721, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨782, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨808, of_decide_eq_true rfl⟩)
(.accept ⟨815, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩)))))))
(.reject ⟨470, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))))
(.reject ⟨153, of_decide_eq_true rfl⟩))))
(.reject ⟨542, of_decide_eq_true rfl⟩))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨256, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨366, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨305, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨541, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨124, of_decide_eq_true rfl⟩)
(.accept ⟨131, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨145, of_decide_eq_true rfl⟩)
(.accept ⟨152, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨197, of_decide_eq_true rfl⟩)
(.accept ⟨204, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨219, of_decide_eq_true rfl⟩)
(.accept ⟨226, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨274, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨125, of_decide_eq_true rfl⟩)
(.accept ⟨132, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨146, of_decide_eq_true rfl⟩)
(.accept ⟨153, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨198, of_decide_eq_true rfl⟩)
(.accept ⟨205, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨220, of_decide_eq_true rfl⟩)
(.accept ⟨227, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨274, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨159, of_decide_eq_true rfl⟩))
(.reject ⟨153, of_decide_eq_true rfl⟩)))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩)))
(.reject ⟨260, of_decide_eq_true rfl⟩))
(.reject ⟨146, of_decide_eq_true rfl⟩))
(.reject ⟨307, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨257, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨138, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨159, of_decide_eq_true rfl⟩)
(.accept ⟨166, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨211, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨233, of_decide_eq_true rfl⟩)
(.accept ⟨240, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨139, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨160, of_decide_eq_true rfl⟩)
(.accept ⟨167, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨212, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨234, of_decide_eq_true rfl⟩)
(.accept ⟨241, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨159, of_decide_eq_true rfl⟩))
(.reject ⟨153, of_decide_eq_true rfl⟩)))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩)))
(.reject ⟨260, of_decide_eq_true rfl⟩))
(.reject ⟨146, of_decide_eq_true rfl⟩))
(.reject ⟨307, of_decide_eq_true rfl⟩)))))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨670, of_decide_eq_true rfl⟩)
(.accept ⟨682, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨702, of_decide_eq_true rfl⟩)
(.accept ⟨709, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨765, of_decide_eq_true rfl⟩)
(.accept ⟨777, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨796, of_decide_eq_true rfl⟩)
(.accept ⟨803, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨274, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨671, of_decide_eq_true rfl⟩)
(.accept ⟨683, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨703, of_decide_eq_true rfl⟩)
(.accept ⟨710, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨766, of_decide_eq_true rfl⟩)
(.accept ⟨778, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨797, of_decide_eq_true rfl⟩)
(.accept ⟨804, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨274, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨159, of_decide_eq_true rfl⟩))
(.reject ⟨153, of_decide_eq_true rfl⟩)))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩)))
(.reject ⟨260, of_decide_eq_true rfl⟩))
(.reject ⟨146, of_decide_eq_true rfl⟩))
(.reject ⟨307, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨257, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨692, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨716, of_decide_eq_true rfl⟩)
(.accept ⟨723, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨784, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨810, of_decide_eq_true rfl⟩)
(.accept ⟨817, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨693, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨717, of_decide_eq_true rfl⟩)
(.accept ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨785, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨811, of_decide_eq_true rfl⟩)
(.accept ⟨818, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨159, of_decide_eq_true rfl⟩))
(.reject ⟨153, of_decide_eq_true rfl⟩)))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩)))
(.reject ⟨260, of_decide_eq_true rfl⟩))
(.reject ⟨146, of_decide_eq_true rfl⟩))
(.reject ⟨307, of_decide_eq_true rfl⟩))))))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.reject ⟨393, of_decide_eq_true rfl⟩))
(.reject ⟨544, of_decide_eq_true rfl⟩)))
(.reject ⟨538, of_decide_eq_true rfl⟩))
(.reject ⟨44, of_decide_eq_true rfl⟩)))))))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨367, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked44 : Certificate.checkMask projection candidates clauses 7788445287803422034416461905395712 1439657443825971108438191345164356 cert44 = true := by
  decide +kernel
/-- The coverage subtree at node 42; `checked42` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert42 : Certificate 113 1467 753 := .split ⟨70, of_decide_eq_true rfl⟩ cert43 cert44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked42 : Certificate.checkMask projection candidates clauses 7788445287802241442795744494092288 1439657443825971108438191345164356 cert42 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802241442795744494092288 1439657443825971108438191345164356 7788445287803422034416461905395712 1439657443827151700058908756467780 ⟨70, of_decide_eq_true rfl⟩ cert43 cert44 (by decide +kernel) checked43 checked44
/-- The coverage subtree at node 45; `checked45` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert45 : Certificate 113 1467 753 := (.reject ⟨103, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked45 : Certificate.checkMask projection candidates clauses 7788445287802241442795778853830656 1439657443825971108438156985425988 cert45 = true := by
  decide +kernel
/-- The coverage subtree at node 41; `checked41` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert41 : Certificate 113 1467 753 := .split ⟨35, of_decide_eq_true rfl⟩ cert42 cert45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked41 : Certificate.checkMask projection candidates clauses 7788445287802241442795744494092288 1439657443825971108438156985425988 cert41 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802241442795744494092288 1439657443825971108438156985425988 7788445287802241442795778853830656 1439657443825971108438191345164356 ⟨35, of_decide_eq_true rfl⟩ cert42 cert45 (by decide +kernel) checked42 checked45
/-- The coverage subtree at node 39; `checked39` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert39 : Certificate 113 1467 753 := .split ⟨18, of_decide_eq_true rfl⟩ cert40 cert41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked39 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493830144 1439657443825971108438156985425988 cert39 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802241442795744493830144 1439657443825971108438156985425988 7788445287802241442795744494092288 1439657443825971108438156985688132 ⟨18, of_decide_eq_true rfl⟩ cert40 cert41 (by decide +kernel) checked40 checked41
/-- The coverage subtree at node 46; `checked46` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert46 : Certificate 113 1467 753 := (.reject ⟨372, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked46 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493830208 1439657443825971108438156985425924 cert46 = true := by
  decide +kernel
/-- The coverage subtree at node 38; `checked38` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert38 : Certificate 113 1467 753 := .split ⟨6, of_decide_eq_true rfl⟩ cert39 cert46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked38 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493830144 1439657443825971108438156985425924 cert38 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802241442795744493830144 1439657443825971108438156985425924 7788445287802241442795744493830208 1439657443825971108438156985425988 ⟨6, of_decide_eq_true rfl⟩ cert39 cert46 (by decide +kernel) checked39 checked46
/-- The coverage subtree at node 47; `checked47` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert47 : Certificate 113 1467 753 := (.split ⟨6, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨23, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨29, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨520, of_decide_eq_true rfl⟩)
(.accept ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.accept ⟨522, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨391, of_decide_eq_true rfl⟩)))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.reject ⟨30, of_decide_eq_true rfl⟩))
(.reject ⟨25, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨524, of_decide_eq_true rfl⟩)
(.accept ⟨525, of_decide_eq_true rfl⟩))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.accept ⟨526, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨391, of_decide_eq_true rfl⟩)))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨378, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨400, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨275, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.reject ⟨276, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨217, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨378, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨185, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨579, of_decide_eq_true rfl⟩)
(.accept ⟨580, of_decide_eq_true rfl⟩))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨390, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.reject ⟨160, of_decide_eq_true rfl⟩))
(.reject ⟨306, of_decide_eq_true rfl⟩))))))
(.reject ⟨281, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨659, of_decide_eq_true rfl⟩)
(.accept ⟨754, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨660, of_decide_eq_true rfl⟩)
(.accept ⟨755, of_decide_eq_true rfl⟩))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩))
(.reject ⟨260, of_decide_eq_true rfl⟩))
(.reject ⟨308, of_decide_eq_true rfl⟩))))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨245, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨661, of_decide_eq_true rfl⟩)
(.accept ⟨756, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))))
(.reject ⟨153, of_decide_eq_true rfl⟩))))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.reject ⟨30, of_decide_eq_true rfl⟩))
(.reject ⟨25, of_decide_eq_true rfl⟩))
(.reject ⟨368, of_decide_eq_true rfl⟩)))
(.reject ⟨537, of_decide_eq_true rfl⟩))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨409, of_decide_eq_true rfl⟩))
(.reject ⟨253, of_decide_eq_true rfl⟩)))
(.reject ⟨103, of_decide_eq_true rfl⟩)))
(.reject ⟨24, of_decide_eq_true rfl⟩)))
(.reject ⟨22, of_decide_eq_true rfl⟩)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked47 : Certificate.checkMask projection candidates clauses 7788445287802241443358694447251456 1439657443825971107875207032004612 cert47 = true := by
  decide +kernel
/-- The coverage subtree at node 37; `checked37` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert37 : Certificate 113 1467 753 := .split ⟨49, of_decide_eq_true rfl⟩ cert38 cert47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked37 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493830144 1439657443825971107875207032004612 cert37 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802241442795744493830144 1439657443825971107875207032004612 7788445287802241443358694447251456 1439657443825971108438156985425924 ⟨49, of_decide_eq_true rfl⟩ cert38 cert47 (by decide +kernel) checked38 checked47
/-- The coverage subtree at node 48; `checked48` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert48 : Certificate 113 1467 753 := (.reject ⟨552, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked48 : Certificate.checkMask projection candidates clauses 9086519502435948349928368576135168 141583229192264200742582949699588 cert48 = true := by
  decide +kernel
/-- The coverage subtree at node 36; `checked36` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert36 : Certificate 113 1467 753 := .split ⟨110, of_decide_eq_true rfl⟩ cert37 cert48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked36 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493830144 141583229192264200742582949699588 cert36 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802241442795744493830144 141583229192264200742582949699588 9086519502435948349928368576135168 1439657443825971107875207032004612 ⟨110, of_decide_eq_true rfl⟩ cert37 cert48 (by decide +kernel) checked37 checked48
/-- The coverage subtree at node 49; `checked49` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert49 : Certificate 113 1467 753 := (.reject ⟨93, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked49 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493961216 141583229192264200742582949568516 cert49 = true := by
  decide +kernel
/-- The coverage subtree at node 35; `checked35` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert35 : Certificate 113 1467 753 := .split ⟨17, of_decide_eq_true rfl⟩ cert36 cert49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked35 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493830144 141583229192264200742582949568516 cert35 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802241442795744493830144 141583229192264200742582949568516 7788445287802241442795744493961216 141583229192264200742582949699588 ⟨17, of_decide_eq_true rfl⟩ cert36 cert49 (by decide +kernel) checked36 checked49
/-- The coverage subtree at node 53; `checked53` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert53 : Certificate 113 1467 753 := (.reject ⟨416, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked53 : Certificate.checkMask projection candidates clauses 7788445292637944721254261192654848 141583224961023980710168541323268 cert53 = true := by
  decide +kernel
/-- The coverage subtree at node 58; `checked58` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert58 : Certificate 113 1467 753 := (.reject ⟨417, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked58 : Certificate.checkMask projection candidates clauses 7788445293242407631061575780007936 141900291749123039488712445583428 cert58 = true := by
  decide +kernel
/-- The coverage subtree at node 61; `checked61` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert61 : Certificate 113 1467 753 := (.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨243, of_decide_eq_true rfl⟩)
(.accept ⟨244, of_decide_eq_true rfl⟩))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨428, of_decide_eq_true rfl⟩))
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨287, of_decide_eq_true rfl⟩)
(.accept ⟨288, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨245, of_decide_eq_true rfl⟩)
(.accept ⟨247, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨246, of_decide_eq_true rfl⟩)
(.accept ⟨248, of_decide_eq_true rfl⟩)))
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨324, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨249, of_decide_eq_true rfl⟩)
(.accept ⟨250, of_decide_eq_true rfl⟩))
(.reject ⟨325, of_decide_eq_true rfl⟩))))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨331, of_decide_eq_true rfl⟩))
(.reject ⟨3, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨428, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨291, of_decide_eq_true rfl⟩)
(.accept ⟨292, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨293, of_decide_eq_true rfl⟩)
(.accept ⟨295, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨294, of_decide_eq_true rfl⟩)
(.accept ⟨296, of_decide_eq_true rfl⟩))))))
(.reject ⟨386, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨552, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨553, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨289, of_decide_eq_true rfl⟩)
(.accept ⟨290, of_decide_eq_true rfl⟩))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.reject ⟨335, of_decide_eq_true rfl⟩)))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩))
(.reject ⟨424, of_decide_eq_true rfl⟩))
(.reject ⟨418, of_decide_eq_true rfl⟩))
(.reject ⟨402, of_decide_eq_true rfl⟩))
(.reject ⟨144, of_decide_eq_true rfl⟩))
(.reject ⟨261, of_decide_eq_true rfl⟩))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.reject ⟨394, of_decide_eq_true rfl⟩))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨367, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨315, of_decide_eq_true rfl⟩)
(.accept ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨316, of_decide_eq_true rfl⟩)
(.accept ⟨372, of_decide_eq_true rfl⟩))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨323, of_decide_eq_true rfl⟩)
(.accept ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨327, of_decide_eq_true rfl⟩)
(.accept ⟨331, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨383, of_decide_eq_true rfl⟩)
(.accept ⟨387, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨324, of_decide_eq_true rfl⟩)
(.accept ⟨380, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨328, of_decide_eq_true rfl⟩)
(.accept ⟨332, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨384, of_decide_eq_true rfl⟩)
(.accept ⟨388, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))))))
(.reject ⟨421, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨427, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨433, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨436, of_decide_eq_true rfl⟩)
(.accept ⟨441, of_decide_eq_true rfl⟩))))))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩))
(.reject ⟨419, of_decide_eq_true rfl⟩))
(.reject ⟨261, of_decide_eq_true rfl⟩))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨245, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨317, of_decide_eq_true rfl⟩)
(.accept ⟨373, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨325, of_decide_eq_true rfl⟩)
(.accept ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨329, of_decide_eq_true rfl⟩)
(.accept ⟨333, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨385, of_decide_eq_true rfl⟩)
(.accept ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))))
(.reject ⟨450, of_decide_eq_true rfl⟩))
(.reject ⟨421, of_decide_eq_true rfl⟩))
(.reject ⟨415, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨428, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨434, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨437, of_decide_eq_true rfl⟩)
(.accept ⟨442, of_decide_eq_true rfl⟩))))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨407, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))))
(.reject ⟨153, of_decide_eq_true rfl⟩))))
(.reject ⟨386, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))
(.reject ⟨137, of_decide_eq_true rfl⟩))
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨553, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨319, of_decide_eq_true rfl⟩)
(.accept ⟨375, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨320, of_decide_eq_true rfl⟩)
(.accept ⟨376, of_decide_eq_true rfl⟩))))
(.reject ⟨421, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.accept ⟨430, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩))
(.reject ⟨419, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.reject ⟨335, of_decide_eq_true rfl⟩))
(.reject ⟨144, of_decide_eq_true rfl⟩))
(.reject ⟨261, of_decide_eq_true rfl⟩))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨245, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨321, of_decide_eq_true rfl⟩)
(.accept ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩))
(.reject ⟨421, of_decide_eq_true rfl⟩))
(.reject ⟨144, of_decide_eq_true rfl⟩))
(.reject ⟨415, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.accept ⟨431, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨333, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨327, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨336, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨427, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨20, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨430, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨468, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨439, of_decide_eq_true rfl⟩)
(.accept ⟨444, of_decide_eq_true rfl⟩))))))
(.reject ⟨122, of_decide_eq_true rfl⟩)))))))))))))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨407, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))))
(.reject ⟨153, of_decide_eq_true rfl⟩))))))))
(.reject ⟨493, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.reject ⟨398, of_decide_eq_true rfl⟩))
(.reject ⟨240, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked61 : Certificate.checkMask projection candidates clauses 7788445447984912541734110142398464 162182546610269799240125334741060 cert61 = true := by
  decide +kernel
/-- The coverage subtree at node 62; `checked62` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert62 : Certificate 113 1467 753 := (.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨251, of_decide_eq_true rfl⟩)
(.accept ⟨255, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨252, of_decide_eq_true rfl⟩)
(.accept ⟨256, of_decide_eq_true rfl⟩)))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨253, of_decide_eq_true rfl⟩)
(.accept ⟨257, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨254, of_decide_eq_true rfl⟩)
(.accept ⟨258, of_decide_eq_true rfl⟩)))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.accept ⟨259, of_decide_eq_true rfl⟩)
(.accept ⟨271, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨263, of_decide_eq_true rfl⟩)
(.accept ⟨267, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨275, of_decide_eq_true rfl⟩)
(.accept ⟨279, of_decide_eq_true rfl⟩))))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.accept ⟨260, of_decide_eq_true rfl⟩)
(.accept ⟨272, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨264, of_decide_eq_true rfl⟩)
(.accept ⟨268, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨276, of_decide_eq_true rfl⟩)
(.accept ⟨280, of_decide_eq_true rfl⟩)))))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨261, of_decide_eq_true rfl⟩)
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨265, of_decide_eq_true rfl⟩)
(.accept ⟨269, of_decide_eq_true rfl⟩)))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨273, of_decide_eq_true rfl⟩)
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨277, of_decide_eq_true rfl⟩)
(.accept ⟨281, of_decide_eq_true rfl⟩)))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨262, of_decide_eq_true rfl⟩)
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨266, of_decide_eq_true rfl⟩)
(.accept ⟨270, of_decide_eq_true rfl⟩)))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨274, of_decide_eq_true rfl⟩)
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨278, of_decide_eq_true rfl⟩)
(.accept ⟨282, of_decide_eq_true rfl⟩)))
(.reject ⟨17, of_decide_eq_true rfl⟩))))))
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨324, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨422, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.accept ⟨283, of_decide_eq_true rfl⟩)
(.accept ⟨285, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨95, of_decide_eq_true rfl⟩
(.accept ⟨284, of_decide_eq_true rfl⟩)
(.accept ⟨286, of_decide_eq_true rfl⟩)))))
(.reject ⟨325, of_decide_eq_true rfl⟩)))))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨3, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨428, of_decide_eq_true rfl⟩))
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨297, of_decide_eq_true rfl⟩)
(.accept ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨298, of_decide_eq_true rfl⟩)
(.accept ⟨300, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨301, of_decide_eq_true rfl⟩)
(.accept ⟨303, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨307, of_decide_eq_true rfl⟩)
(.accept ⟨309, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨302, of_decide_eq_true rfl⟩)
(.accept ⟨304, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨308, of_decide_eq_true rfl⟩)
(.accept ⟨310, of_decide_eq_true rfl⟩))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨305, of_decide_eq_true rfl⟩)
(.reject ⟨422, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨311, of_decide_eq_true rfl⟩)
(.accept ⟨313, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨306, of_decide_eq_true rfl⟩)
(.reject ⟨422, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨312, of_decide_eq_true rfl⟩)
(.accept ⟨314, of_decide_eq_true rfl⟩)))))))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨491, of_decide_eq_true rfl⟩)))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩))
(.reject ⟨424, of_decide_eq_true rfl⟩))
(.reject ⟨418, of_decide_eq_true rfl⟩))
(.reject ⟨402, of_decide_eq_true rfl⟩))
(.reject ⟨144, of_decide_eq_true rfl⟩))
(.reject ⟨261, of_decide_eq_true rfl⟩))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.reject ⟨394, of_decide_eq_true rfl⟩))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨367, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨335, of_decide_eq_true rfl⟩)
(.accept ⟨339, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨391, of_decide_eq_true rfl⟩)
(.accept ⟨395, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨336, of_decide_eq_true rfl⟩)
(.accept ⟨340, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨392, of_decide_eq_true rfl⟩)
(.accept ⟨396, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨343, of_decide_eq_true rfl⟩)
(.accept ⟨347, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨355, of_decide_eq_true rfl⟩)
(.accept ⟨359, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨399, of_decide_eq_true rfl⟩)
(.accept ⟨403, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨411, of_decide_eq_true rfl⟩)
(.accept ⟨415, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨344, of_decide_eq_true rfl⟩)
(.accept ⟨348, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨356, of_decide_eq_true rfl⟩)
(.accept ⟨360, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨400, of_decide_eq_true rfl⟩)
(.accept ⟨404, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨412, of_decide_eq_true rfl⟩)
(.accept ⟨416, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩)))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨351, of_decide_eq_true rfl⟩)
(.accept ⟨407, of_decide_eq_true rfl⟩))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨363, of_decide_eq_true rfl⟩)
(.accept ⟨367, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨419, of_decide_eq_true rfl⟩)
(.accept ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨352, of_decide_eq_true rfl⟩)
(.accept ⟨408, of_decide_eq_true rfl⟩))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨364, of_decide_eq_true rfl⟩)
(.accept ⟨368, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨420, of_decide_eq_true rfl⟩)
(.accept ⟨424, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨421, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨446, of_decide_eq_true rfl⟩)
(.accept ⟨449, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨452, of_decide_eq_true rfl⟩)
(.accept ⟨455, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨464, of_decide_eq_true rfl⟩)
(.accept ⟨467, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨458, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨470, of_decide_eq_true rfl⟩)
(.accept ⟨473, of_decide_eq_true rfl⟩))))))))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩))
(.reject ⟨419, of_decide_eq_true rfl⟩))
(.reject ⟨261, of_decide_eq_true rfl⟩))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨245, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨337, of_decide_eq_true rfl⟩)
(.accept ⟨341, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨393, of_decide_eq_true rfl⟩)
(.accept ⟨397, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨345, of_decide_eq_true rfl⟩)
(.accept ⟨349, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨357, of_decide_eq_true rfl⟩)
(.accept ⟨361, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨401, of_decide_eq_true rfl⟩)
(.accept ⟨405, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨413, of_decide_eq_true rfl⟩)
(.accept ⟨417, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨353, of_decide_eq_true rfl⟩)
(.accept ⟨409, of_decide_eq_true rfl⟩))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨365, of_decide_eq_true rfl⟩)
(.accept ⟨369, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨421, of_decide_eq_true rfl⟩)
(.accept ⟨425, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))))))
(.reject ⟨450, of_decide_eq_true rfl⟩))
(.reject ⟨421, of_decide_eq_true rfl⟩))
(.reject ⟨415, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨447, of_decide_eq_true rfl⟩)
(.accept ⟨450, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨453, of_decide_eq_true rfl⟩)
(.accept ⟨456, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨465, of_decide_eq_true rfl⟩)
(.accept ⟨468, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨459, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨471, of_decide_eq_true rfl⟩)
(.accept ⟨474, of_decide_eq_true rfl⟩))))))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨407, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))))
(.reject ⟨153, of_decide_eq_true rfl⟩))))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.reject ⟨137, of_decide_eq_true rfl⟩))))
(.reject ⟨386, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨120, of_decide_eq_true rfl⟩))
(.reject ⟨103, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked62 : Certificate.checkMask projection candidates clauses 7788445447984912541734110142660608 162182546610269799240125334478916 cert62 = true := by
  decide +kernel
/-- The coverage subtree at node 60; `checked60` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert60 : Certificate 113 1467 753 := .split ⟨18, of_decide_eq_true rfl⟩ cert61 cert62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked60 : Certificate.checkMask projection candidates clauses 7788445447984912541734110142398464 162182546610269799240125334478916 cert60 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445447984912541734110142398464 162182546610269799240125334478916 7788445447984912541734110142660608 162182546610269799240125334741060 ⟨18, of_decide_eq_true rfl⟩ cert61 cert62 (by decide +kernel) checked61 checked62
/-- The coverage subtree at node 63; `checked63` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert63 : Certificate 113 1467 753 := (.reject ⟨545, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked63 : Certificate.checkMask projection candidates clauses 7808727857588564212158057393684480 141900137006618128816178083192900 cert63 = true := by
  decide +kernel
/-- The coverage subtree at node 59; `checked59` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert59 : Certificate 113 1467 753 := .split ⟨104, of_decide_eq_true rfl⟩ cert60 cert63
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked59 : Certificate.checkMask projection candidates clauses 7788445447984912541734110142398464 141900137006618128816178083192900 cert59 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445447984912541734110142398464 141900137006618128816178083192900 7808727857588564212158057393684480 162182546610269799240125334478916 ⟨104, of_decide_eq_true rfl⟩ cert60 cert63 (by decide +kernel) checked60 checked63
/-- The coverage subtree at node 57; `checked57` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert57 : Certificate 113 1467 753 := .split ⟨87, of_decide_eq_true rfl⟩ cert58 cert59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked57 : Certificate.checkMask projection candidates clauses 7788445293242407631061575780007936 141900137006618128816178083192900 cert57 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445293242407631061575780007936 141900137006618128816178083192900 7788445447984912541734110142398464 141900291749123039488712445583428 ⟨87, of_decide_eq_true rfl⟩ cert58 cert59 (by decide +kernel) checked58 checked59
/-- The coverage subtree at node 64; `checked64` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert64 : Certificate 113 1467 753 := (.reject ⟨183, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked64 : Certificate.checkMask projection candidates clauses 7788445293242407631624525733429248 141900137006618128253228129771588 cert64 = true := by
  decide +kernel
/-- The coverage subtree at node 56; `checked56` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert56 : Certificate 113 1467 753 := .split ⟨49, of_decide_eq_true rfl⟩ cert57 cert64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked56 : Certificate.checkMask projection candidates clauses 7788445293242407631061575780007936 141900137006618128253228129771588 cert56 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445293242407631061575780007936 141900137006618128253228129771588 7788445293242407631624525733429248 141900137006618128816178083192900 ⟨49, of_decide_eq_true rfl⟩ cert57 cert64 (by decide +kernel) checked57 checked64
/-- The coverage subtree at node 65; `checked65` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert65 : Certificate 113 1467 753 := (.reject ⟨29, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked65 : Certificate.checkMask projection candidates clauses 7788445293242407631061575780008000 141900137006618128253228129771524 cert65 = true := by
  decide +kernel
/-- The coverage subtree at node 55; `checked55` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert55 : Certificate 113 1467 753 := .split ⟨6, of_decide_eq_true rfl⟩ cert56 cert65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked55 : Certificate.checkMask projection candidates clauses 7788445293242407631061575780007936 141900137006618128253228129771524 cert55 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445293242407631061575780007936 141900137006618128253228129771524 7788445293242407631061575780008000 141900137006618128253228129771588 ⟨6, of_decide_eq_true rfl⟩ cert56 cert65 (by decide +kernel) checked56 checked65
/-- The coverage subtree at node 66; `checked66` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert66 : Certificate 113 1467 753 := (.reject ⟨409, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked66 : Certificate.checkMask projection candidates clauses 7788762205892464688411949955809280 141583224356561070902853953970180 cert66 = true := by
  decide +kernel
/-- The coverage subtree at node 54; `checked54` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert54 : Certificate 113 1467 753 := .split ⟨98, of_decide_eq_true rfl⟩ cert55 cert66
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked54 : Certificate.checkMask projection candidates clauses 7788445293242407631061575780007936 141583224356561070902853953970180 cert54 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445293242407631061575780007936 141583224356561070902853953970180 7788762205892464688411949955809280 141900137006618128253228129771524 ⟨98, of_decide_eq_true rfl⟩ cert55 cert66 (by decide +kernel) checked55 checked66
/-- The coverage subtree at node 52; `checked52` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert52 : Certificate 113 1467 753 := .split ⟨79, of_decide_eq_true rfl⟩ cert53 cert54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked52 : Certificate.checkMask projection candidates clauses 7788445292637944721254261192654848 141583224356561070902853953970180 cert52 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445292637944721254261192654848 141583224356561070902853953970180 7788445293242407631061575780007936 141583224961023980710168541323268 ⟨79, of_decide_eq_true rfl⟩ cert53 cert54 (by decide +kernel) checked53 checked54
/-- The coverage subtree at node 67; `checked67` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert67 : Certificate 113 1467 753 := (.reject ⟨256, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked67 : Certificate.checkMask projection candidates clauses 7788445292637944725757860820025344 141583224356561066399254326599684 cert67 = true := by
  decide +kernel
/-- The coverage subtree at node 51; `checked51` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert51 : Certificate 113 1467 753 := .split ⟨52, of_decide_eq_true rfl⟩ cert52 cert67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked51 : Certificate.checkMask projection candidates clauses 7788445292637944721254261192654848 141583224356561066399254326599684 cert51 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445292637944721254261192654848 141583224356561066399254326599684 7788445292637944725757860820025344 141583224356561070902853953970180 ⟨52, of_decide_eq_true rfl⟩ cert52 cert67 (by decide +kernel) checked52 checked67
/-- The coverage subtree at node 68; `checked68` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert68 : Certificate 113 1467 753 := (.reject ⟨282, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked68 : Certificate.checkMask projection candidates clauses 7788445292637944865369449268510720 141583224356560922284066250743812 cert68 = true := by
  decide +kernel
/-- The coverage subtree at node 50; `checked50` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert50 : Certificate 113 1467 753 := .split ⟨57, of_decide_eq_true rfl⟩ cert51 cert68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked50 : Certificate.checkMask projection candidates clauses 7788445292637944721254261192654848 141583224356560922284066250743812 cert50 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445292637944721254261192654848 141583224356560922284066250743812 7788445292637944865369449268510720 141583224356561066399254326599684 ⟨57, of_decide_eq_true rfl⟩ cert51 cert68 (by decide +kernel) checked51 checked68
/-- The coverage subtree at node 34; `checked34` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert34 : Certificate 113 1467 753 := .split ⟨82, of_decide_eq_true rfl⟩ cert35 cert50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked34 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493830144 141583224356560922284066250743812 cert34 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802241442795744493830144 141583224356560922284066250743812 7788445292637944721254261192654848 141583229192264200742582949568516 ⟨82, of_decide_eq_true rfl⟩ cert35 cert50 (by decide +kernel) checked35 checked50
/-- The coverage subtree at node 69; `checked69` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert69 : Certificate 113 1467 753 := (.reject ⟨287, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked69 : Certificate.checkMask projection candidates clauses 7788445287802241731026120645541888 141583224356560634053690099032068 cert69 = true := by
  decide +kernel
/-- The coverage subtree at node 33; `checked33` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert33 : Certificate 113 1467 753 := .split ⟨58, of_decide_eq_true rfl⟩ cert34 cert69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked33 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493830144 141583224356560634053690099032068 cert33 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802241442795744493830144 141583224356560634053690099032068 7788445287802241731026120645541888 141583224356560922284066250743812 ⟨58, of_decide_eq_true rfl⟩ cert34 cert69 (by decide +kernel) checked34 checked69
/-- The coverage subtree at node 70; `checked70` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert70 : Certificate 113 1467 753 := (.reject ⟨226, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked70 : Certificate.checkMask projection candidates clauses 7788445287802241442796844005457920 141583224356560634052590587404292 cert70 = true := by
  decide +kernel
/-- The coverage subtree at node 32; `checked32` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert32 : Certificate 113 1467 753 := .split ⟨40, of_decide_eq_true rfl⟩ cert33 cert70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked32 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493830144 141583224356560634052590587404292 cert32 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802241442795744493830144 141583224356560634052590587404292 7788445287802241442796844005457920 141583224356560634053690099032068 ⟨40, of_decide_eq_true rfl⟩ cert33 cert70 (by decide +kernel) checked33 checked70
/-- The coverage subtree at node 73; `checked73` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert73 : Certificate 113 1467 753 := (.reject ⟨51, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked73 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493838336 141583224356560634052625215569924 cert73 = true := by
  decide +kernel
/-- The coverage subtree at node 75; `checked75` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert75 : Certificate 113 1467 753 := (.reject ⟨52, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked75 : Certificate.checkMask projection candidates clauses 7788445287802241442795744762273792 141583224356708208005214623547396 cert75 = true := by
  decide +kernel
/-- The coverage subtree at node 77; `checked77` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert77 : Certificate 113 1467 753 := (.reject ⟨53, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked77 : Certificate.checkMask projection candidates clauses 7788445287802389016748334438686720 141583224375450099984103527989252 cert77 = true := by
  decide +kernel
/-- The coverage subtree at node 79; `checked79` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert79 : Certificate 113 1467 753 := (.reject ⟨54, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked79 : Certificate.checkMask projection candidates clauses 7788445287821278482679813019541504 141588176116717775573724543631364 cert79 = true := by
  decide +kernel
/-- The coverage subtree at node 81; `checked81` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert81 : Certificate 113 1467 753 := (.reject ⟨55, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked81 : Certificate.checkMask projection candidates clauses 7788450239581435624200912616038400 466101778014987360835780967710724 cert81 = true := by
  decide +kernel
/-- The coverage subtree at node 83; `checked83` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert83 : Certificate 113 1467 753 := (.reject ⟨154, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked83 : Certificate.checkMask projection candidates clauses 8112968793239862350984068636614656 141583224356560634052626020876292 cert83 = true := by
  decide +kernel
/-- The coverage subtree at node 85; `checked85` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert85 : Certificate 113 1467 753 := (.reject ⟨155, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked85 : Certificate.checkMask projection candidates clauses 8112968793239862350984069710356480 141583224356561786974129553981444 cert85 = true := by
  decide +kernel
/-- The coverage subtree at node 87; `checked87` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert87 : Certificate 113 1467 753 := (.reject ⟨156, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked87 : Certificate.checkMask projection candidates clauses 8112968793239863503905574317203456 141583224507676361504453593972740 cert87 = true := by
  decide +kernel
/-- The coverage subtree at node 89; `checked89` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert89 : Certificate 113 1467 753 := (.reject ⟨161, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked89 : Certificate.checkMask projection candidates clauses 8112968793390979231357402964041728 141583224356560634052625484005380 cert89 = true := by
  decide +kernel
/-- The coverage subtree at node 91; `checked91` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert91 : Certificate 113 1467 753 := (.reject ⟨305, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked91 : Certificate.checkMask projection candidates clauses 8112968793390979231357403500912640 141583224356560634052624980688900 cert91 = true := by
  decide +kernel
/-- The coverage subtree at node 94; `checked94` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert94 : Certificate 113 1467 753 := (.reject ⟨393, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked94 : Certificate.checkMask projection candidates clauses 8112968793390979231357403534467072 141583224356855781957804299964420 cert94 = true := by
  decide +kernel
/-- The coverage subtree at node 96; `checked96` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert96 : Certificate 113 1467 753 := (.reject ⟨476, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked96 : Certificate.checkMask projection candidates clauses 8112968793391274379262582887292928 141583224356562939895634160832516 cert96 = true := by
  decide +kernel
/-- The coverage subtree at node 98; `checked98` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert98 : Certificate 113 1467 753 := (.reject ⟨487, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked98 : Certificate.checkMask projection candidates clauses 8112968793391276685105592100986880 141593127876874917094824140132356 cert98 = true := by
  decide +kernel
/-- The coverage subtree at node 100; `checked100` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert100 : Certificate 113 1467 753 := (.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨3, of_decide_eq_true rfl⟩)
(.accept ⟨7, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨11, of_decide_eq_true rfl⟩)
(.accept ⟨15, of_decide_eq_true rfl⟩))))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨99, of_decide_eq_true rfl⟩)
(.accept ⟨103, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨172, of_decide_eq_true rfl⟩)
(.accept ⟨176, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨107, of_decide_eq_true rfl⟩)
(.accept ⟨111, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨180, of_decide_eq_true rfl⟩)
(.accept ⟨184, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))))
(.reject ⟨367, of_decide_eq_true rfl⟩))))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨157, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨311, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨259, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨90, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.reject ⟨367, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨541, of_decide_eq_true rfl⟩))
(.reject ⟨256, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨493, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.reject ⟨398, of_decide_eq_true rfl⟩))
(.reject ⟨240, of_decide_eq_true rfl⟩))
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨19, of_decide_eq_true rfl⟩)
(.accept ⟨27, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨35, of_decide_eq_true rfl⟩)
(.accept ⟨43, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨67, of_decide_eq_true rfl⟩)
(.accept ⟨75, of_decide_eq_true rfl⟩))))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨23, of_decide_eq_true rfl⟩)
(.accept ⟨31, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨39, of_decide_eq_true rfl⟩)
(.accept ⟨47, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨71, of_decide_eq_true rfl⟩)
(.accept ⟨79, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨51, of_decide_eq_true rfl⟩)
(.accept ⟨59, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨83, of_decide_eq_true rfl⟩)
(.accept ⟨91, of_decide_eq_true rfl⟩)))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨227, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨12, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨55, of_decide_eq_true rfl⟩)
(.accept ⟨63, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨87, of_decide_eq_true rfl⟩)
(.accept ⟨95, of_decide_eq_true rfl⟩))
(.reject ⟨227, of_decide_eq_true rfl⟩))
(.reject ⟨12, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))))))
(.reject ⟨540, of_decide_eq_true rfl⟩))
(.reject ⟨402, of_decide_eq_true rfl⟩))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨115, of_decide_eq_true rfl⟩)
(.accept ⟨119, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨123, of_decide_eq_true rfl⟩)
(.accept ⟨130, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨144, of_decide_eq_true rfl⟩)
(.accept ⟨151, of_decide_eq_true rfl⟩))))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨188, of_decide_eq_true rfl⟩)
(.accept ⟨192, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨196, of_decide_eq_true rfl⟩)
(.accept ⟨203, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨218, of_decide_eq_true rfl⟩)
(.accept ⟨225, of_decide_eq_true rfl⟩))))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨542, of_decide_eq_true rfl⟩))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨79, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨471, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨541, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨126, of_decide_eq_true rfl⟩)
(.accept ⟨133, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨147, of_decide_eq_true rfl⟩)
(.accept ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨199, of_decide_eq_true rfl⟩)
(.accept ⟨206, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨221, of_decide_eq_true rfl⟩)
(.accept ⟨228, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨274, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩))))))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨257, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨137, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨158, of_decide_eq_true rfl⟩)
(.accept ⟨165, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨210, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨232, of_decide_eq_true rfl⟩)
(.accept ⟨239, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨542, of_decide_eq_true rfl⟩))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨256, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨227, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨12, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨79, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨140, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨471, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨161, of_decide_eq_true rfl⟩)
(.accept ⟨168, of_decide_eq_true rfl⟩)))
(.reject ⟨227, of_decide_eq_true rfl⟩))
(.reject ⟨12, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨213, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨471, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨235, of_decide_eq_true rfl⟩)
(.accept ⟨242, of_decide_eq_true rfl⟩)))
(.reject ⟨227, of_decide_eq_true rfl⟩))
(.reject ⟨12, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨367, of_decide_eq_true rfl⟩)))))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨23, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨28, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨29, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨90, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.reject ⟨61, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨225, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.reject ⟨227, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨140, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨142, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨143, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨144, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨145, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨147, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨259, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨266, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨214, of_decide_eq_true rfl⟩)
(.reject ⟨404, of_decide_eq_true rfl⟩)))
(.reject ⟨367, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨228, of_decide_eq_true rfl⟩))))))))
(.reject ⟨41, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨122, of_decide_eq_true rfl⟩))))))
(.reject ⟨24, of_decide_eq_true rfl⟩)))
(.reject ⟨22, of_decide_eq_true rfl⟩)))
(.reject ⟨188, of_decide_eq_true rfl⟩))
(.reject ⟨294, of_decide_eq_true rfl⟩))
(.reject ⟨552, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨158, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨20, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨394, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨416, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨367, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨318, of_decide_eq_true rfl⟩)
(.accept ⟨326, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨374, of_decide_eq_true rfl⟩)
(.accept ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨330, of_decide_eq_true rfl⟩)
(.accept ⟨334, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨386, of_decide_eq_true rfl⟩)
(.accept ⟨390, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))))
(.reject ⟨450, of_decide_eq_true rfl⟩))
(.reject ⟨421, of_decide_eq_true rfl⟩))
(.reject ⟨415, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨157, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨311, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨259, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨261, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨467, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨468, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨471, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨429, of_decide_eq_true rfl⟩)
(.accept ⟨435, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨438, of_decide_eq_true rfl⟩)
(.accept ⟨443, of_decide_eq_true rfl⟩)))))))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨92, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨386, of_decide_eq_true rfl⟩))
(.reject ⟨227, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))
(.reject ⟨12, of_decide_eq_true rfl⟩))
(.reject ⟨137, of_decide_eq_true rfl⟩))
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨553, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨554, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.reject ⟨162, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨322, of_decide_eq_true rfl⟩)
(.accept ⟨378, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩))
(.reject ⟨421, of_decide_eq_true rfl⟩))
(.reject ⟨144, of_decide_eq_true rfl⟩))
(.reject ⟨415, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.reject ⟨336, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨157, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨311, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨259, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨261, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨467, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨468, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨432, of_decide_eq_true rfl⟩)
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨333, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨440, of_decide_eq_true rfl⟩)
(.accept ⟨445, of_decide_eq_true rfl⟩)))))))
(.reject ⟨122, of_decide_eq_true rfl⟩)))))))))))))))
(.reject ⟨541, of_decide_eq_true rfl⟩))
(.reject ⟨491, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.reject ⟨398, of_decide_eq_true rfl⟩))
(.reject ⟨256, of_decide_eq_true rfl⟩))
(.reject ⟨282, of_decide_eq_true rfl⟩))
(.reject ⟨286, of_decide_eq_true rfl⟩))
(.reject ⟨240, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨338, of_decide_eq_true rfl⟩)
(.accept ⟨342, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨394, of_decide_eq_true rfl⟩)
(.accept ⟨398, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨346, of_decide_eq_true rfl⟩)
(.accept ⟨350, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨358, of_decide_eq_true rfl⟩)
(.accept ⟨362, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨402, of_decide_eq_true rfl⟩)
(.accept ⟨406, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨414, of_decide_eq_true rfl⟩)
(.accept ⟨418, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨354, of_decide_eq_true rfl⟩)
(.accept ⟨410, of_decide_eq_true rfl⟩))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨366, of_decide_eq_true rfl⟩)
(.accept ⟨370, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨422, of_decide_eq_true rfl⟩)
(.accept ⟨426, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))))))
(.reject ⟨450, of_decide_eq_true rfl⟩))
(.reject ⟨421, of_decide_eq_true rfl⟩))
(.reject ⟨415, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨157, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨311, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨259, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨261, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨467, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨468, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨471, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨448, of_decide_eq_true rfl⟩)
(.accept ⟨451, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨454, of_decide_eq_true rfl⟩)
(.accept ⟨457, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨466, of_decide_eq_true rfl⟩)
(.accept ⟨469, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨460, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨472, of_decide_eq_true rfl⟩)
(.accept ⟨475, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨92, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨542, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨491, of_decide_eq_true rfl⟩))
(.reject ⟨386, of_decide_eq_true rfl⟩))
(.reject ⟨288, of_decide_eq_true rfl⟩))
(.reject ⟨256, of_decide_eq_true rfl⟩))
(.reject ⟨276, of_decide_eq_true rfl⟩))
(.reject ⟨227, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))
(.reject ⟨12, of_decide_eq_true rfl⟩))
(.reject ⟨137, of_decide_eq_true rfl⟩))
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨120, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨288, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨275, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.reject ⟨276, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨217, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.reject ⟨277, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨289, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨291, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨292, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨293, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨296, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨157, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨311, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨261, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨333, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨274, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨451, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨266, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨267, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨454, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨455, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨553, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨139, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨554, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.reject ⟨162, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨461, of_decide_eq_true rfl⟩)
(.reject ⟨295, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨285, of_decide_eq_true rfl⟩)
(.accept ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨227, of_decide_eq_true rfl⟩))
(.reject ⟨12, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))))))))))))
(.reject ⟨122, of_decide_eq_true rfl⟩)))))))))))))))))))))))))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨23, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨28, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨29, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.reject ⟨61, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨225, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.reject ⟨227, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨137, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨120, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨140, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨142, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨143, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨144, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨145, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨147, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨259, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨261, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨266, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨288, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨274, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨258, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.reject ⟨276, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨217, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨296, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨454, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨455, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨553, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨139, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨554, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.reject ⟨162, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨462, of_decide_eq_true rfl⟩)
(.accept ⟨463, of_decide_eq_true rfl⟩)))))))))))))))))))))
(.reject ⟨228, of_decide_eq_true rfl⟩))))))))
(.reject ⟨41, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨122, of_decide_eq_true rfl⟩)))))
(.reject ⟨24, of_decide_eq_true rfl⟩)))
(.reject ⟨22, of_decide_eq_true rfl⟩))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked100 : Certificate.checkMask projection candidates clauses 8112978696911590968147791293980672 141900137006617691402999122939908 cert100 = true := by
  decide +kernel
/-- The coverage subtree at node 101; `checked101` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert101 : Certificate 113 1467 753 := (.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨480, of_decide_eq_true rfl⟩)
(.accept ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨496, of_decide_eq_true rfl⟩)
(.accept ⟨504, of_decide_eq_true rfl⟩))))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨628, of_decide_eq_true rfl⟩)
(.accept ⟨636, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨729, of_decide_eq_true rfl⟩)
(.accept ⟨737, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨644, of_decide_eq_true rfl⟩)
(.accept ⟨652, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨741, of_decide_eq_true rfl⟩)
(.accept ⟨749, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))))))
(.reject ⟨541, of_decide_eq_true rfl⟩))
(.reject ⟨256, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨493, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.reject ⟨398, of_decide_eq_true rfl⟩))
(.reject ⟨240, of_decide_eq_true rfl⟩))
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨508, of_decide_eq_true rfl⟩)
(.accept ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨546, of_decide_eq_true rfl⟩)
(.accept ⟨558, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨596, of_decide_eq_true rfl⟩)
(.accept ⟨604, of_decide_eq_true rfl⟩))))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨515, of_decide_eq_true rfl⟩)
(.accept ⟨538, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨550, of_decide_eq_true rfl⟩)
(.accept ⟨562, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨600, of_decide_eq_true rfl⟩)
(.accept ⟨608, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨570, of_decide_eq_true rfl⟩)
(.accept ⟨588, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨612, of_decide_eq_true rfl⟩)
(.accept ⟨620, of_decide_eq_true rfl⟩)))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨574, of_decide_eq_true rfl⟩)
(.accept ⟨592, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨616, of_decide_eq_true rfl⟩)
(.accept ⟨624, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))))))
(.reject ⟨540, of_decide_eq_true rfl⟩))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨656, of_decide_eq_true rfl⟩)
(.accept ⟨665, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨669, of_decide_eq_true rfl⟩)
(.accept ⟨681, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨701, of_decide_eq_true rfl⟩)
(.accept ⟨708, of_decide_eq_true rfl⟩))))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨753, of_decide_eq_true rfl⟩)
(.accept ⟨760, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨764, of_decide_eq_true rfl⟩)
(.accept ⟨776, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨795, of_decide_eq_true rfl⟩)
(.accept ⟨802, of_decide_eq_true rfl⟩))))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨542, of_decide_eq_true rfl⟩))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨79, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨471, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨541, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨672, of_decide_eq_true rfl⟩)
(.accept ⟨684, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨704, of_decide_eq_true rfl⟩)
(.accept ⟨711, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨767, of_decide_eq_true rfl⟩)
(.accept ⟨779, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨798, of_decide_eq_true rfl⟩)
(.accept ⟨805, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨274, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩))))))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨257, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨691, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨715, of_decide_eq_true rfl⟩)
(.accept ⟨722, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨783, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨809, of_decide_eq_true rfl⟩)
(.accept ⟨816, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨542, of_decide_eq_true rfl⟩))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨256, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨79, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨471, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨694, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨718, of_decide_eq_true rfl⟩)
(.accept ⟨725, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨786, of_decide_eq_true rfl⟩)
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨812, of_decide_eq_true rfl⟩)
(.accept ⟨819, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩)))))))))))))
(.reject ⟨372, of_decide_eq_true rfl⟩))
(.split ⟨6, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨23, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨523, of_decide_eq_true rfl⟩)
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.reject ⟨61, of_decide_eq_true rfl⟩))
(.reject ⟨30, of_decide_eq_true rfl⟩))
(.reject ⟨25, of_decide_eq_true rfl⟩))
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨527, of_decide_eq_true rfl⟩)
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨400, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨275, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.reject ⟨276, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨217, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨378, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨185, of_decide_eq_true rfl⟩)
(.accept ⟨581, of_decide_eq_true rfl⟩)))
(.reject ⟨218, of_decide_eq_true rfl⟩)))))))
(.reject ⟨540, of_decide_eq_true rfl⟩))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨79, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨471, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨541, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨676, of_decide_eq_true rfl⟩)
(.accept ⟨771, of_decide_eq_true rfl⟩)))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨378, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.reject ⟨506, of_decide_eq_true rfl⟩))))))))
(.reject ⟨253, of_decide_eq_true rfl⟩)))
(.reject ⟨24, of_decide_eq_true rfl⟩)))
(.reject ⟨22, of_decide_eq_true rfl⟩))))
(.reject ⟨552, of_decide_eq_true rfl⟩))
(.reject ⟨416, of_decide_eq_true rfl⟩))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨409, of_decide_eq_true rfl⟩))
(.reject ⟨297, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.reject ⟨230, of_decide_eq_true rfl⟩))
(.reject ⟨94, of_decide_eq_true rfl⟩)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked101 : Certificate.checkMask projection candidates clauses 8113295609561648025498165469782016 141583224356560634052624947138564 cert101 = true := by
  decide +kernel
/-- The coverage subtree at node 99; `checked99` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert99 : Certificate 113 1467 753 := .split ⟨98, of_decide_eq_true rfl⟩ cert100 cert101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked99 : Certificate.checkMask projection candidates clauses 8112978696911590968147791293980672 141583224356560634052624947138564 cert99 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8112978696911590968147791293980672 141583224356560634052624947138564 8113295609561648025498165469782016 141900137006617691402999122939908 ⟨98, of_decide_eq_true rfl⟩ cert100 cert101 (by decide +kernel) checked100 checked101
/-- The coverage subtree at node 97; `checked97` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert97 : Certificate 113 1467 753 := .split ⟨93, of_decide_eq_true rfl⟩ cert98 cert99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked97 : Certificate.checkMask projection candidates clauses 8112968793391276685105592100986880 141583224356560634052624947138564 cert97 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8112968793391276685105592100986880 141583224356560634052624947138564 8112978696911590968147791293980672 141593127876874917094824140132356 ⟨93, of_decide_eq_true rfl⟩ cert98 cert99 (by decide +kernel) checked98 checked99
/-- The coverage subtree at node 95; `checked95` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert95 : Certificate 113 1467 753 := .split ⟨61, of_decide_eq_true rfl⟩ cert96 cert97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked95 : Certificate.checkMask projection candidates clauses 8112968793391274379262582887292928 141583224356560634052624947138564 cert95 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8112968793391274379262582887292928 141583224356560634052624947138564 8112968793391276685105592100986880 141583224356562939895634160832516 ⟨61, of_decide_eq_true rfl⟩ cert96 cert97 (by decide +kernel) checked96 checked97
/-- The coverage subtree at node 93; `checked93` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert93 : Certificate 113 1467 753 := .split ⟨68, of_decide_eq_true rfl⟩ cert94 cert95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked93 : Certificate.checkMask projection candidates clauses 8112968793390979231357403534467072 141583224356560634052624947138564 cert93 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8112968793390979231357403534467072 141583224356560634052624947138564 8112968793391274379262582887292928 141583224356855781957804299964420 ⟨68, of_decide_eq_true rfl⟩ cert94 cert95 (by decide +kernel) checked94 checked95
/-- The coverage subtree at node 102; `checked102` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert102 : Certificate 113 1467 753 := (.reject ⟨44, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked102 : Certificate.checkMask projection candidates clauses 8112968793390979231357403534471168 141583224356560634052624947134468 cert102 = true := by
  decide +kernel
/-- The coverage subtree at node 92; `checked92` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert92 : Certificate 113 1467 753 := .split ⟨12, of_decide_eq_true rfl⟩ cert93 cert102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked92 : Certificate.checkMask projection candidates clauses 8112968793390979231357403534467072 141583224356560634052624947134468 cert92 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8112968793390979231357403534467072 141583224356560634052624947134468 8112968793390979231357403534471168 141583224356560634052624947138564 ⟨12, of_decide_eq_true rfl⟩ cert93 cert102 (by decide +kernel) checked93 checked102
/-- The coverage subtree at node 90; `checked90` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert90 : Certificate 113 1467 753 := .split ⟨25, of_decide_eq_true rfl⟩ cert91 cert92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked90 : Certificate.checkMask projection candidates clauses 8112968793390979231357403500912640 141583224356560634052624947134468 cert90 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8112968793390979231357403500912640 141583224356560634052624947134468 8112968793390979231357403534467072 141583224356560634052624980688900 ⟨25, of_decide_eq_true rfl⟩ cert91 cert92 (by decide +kernel) checked91 checked92
/-- The coverage subtree at node 88; `checked88` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert88 : Certificate 113 1467 753 := .split ⟨29, of_decide_eq_true rfl⟩ cert89 cert90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked88 : Certificate.checkMask projection candidates clauses 8112968793390979231357402964041728 141583224356560634052624947134468 cert88 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8112968793390979231357402964041728 141583224356560634052624947134468 8112968793390979231357403500912640 141583224356560634052625484005380 ⟨29, of_decide_eq_true rfl⟩ cert89 cert90 (by decide +kernel) checked89 checked90
/-- The coverage subtree at node 86; `checked86` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert86 : Certificate 113 1467 753 := .split ⟨77, of_decide_eq_true rfl⟩ cert87 cert88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked86 : Certificate.checkMask projection candidates clauses 8112968793239863503905574317203456 141583224356560634052624947134468 cert86 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8112968793239863503905574317203456 141583224356560634052624947134468 8112968793390979231357402964041728 141583224507676361504453593972740 ⟨77, of_decide_eq_true rfl⟩ cert87 cert88 (by decide +kernel) checked87 checked88
/-- The coverage subtree at node 84; `checked84` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert84 : Certificate 113 1467 753 := .split ⟨60, of_decide_eq_true rfl⟩ cert85 cert86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked84 : Certificate.checkMask projection candidates clauses 8112968793239862350984069710356480 141583224356560634052624947134468 cert84 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8112968793239862350984069710356480 141583224356560634052624947134468 8112968793239863503905574317203456 141583224356561786974129553981444 ⟨60, of_decide_eq_true rfl⟩ cert85 cert86 (by decide +kernel) checked85 checked86
/-- The coverage subtree at node 82; `checked82` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert82 : Certificate 113 1467 753 := .split ⟨30, of_decide_eq_true rfl⟩ cert83 cert84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked82 : Certificate.checkMask projection candidates clauses 8112968793239862350984068636614656 141583224356560634052624947134468 cert82 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8112968793239862350984068636614656 141583224356560634052624947134468 8112968793239862350984069710356480 141583224356560634052626020876292 ⟨30, of_decide_eq_true rfl⟩ cert83 cert84 (by decide +kernel) checked83 checked84
/-- The coverage subtree at node 80; `checked80` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert80 : Certificate 113 1467 753 := .split ⟨108, of_decide_eq_true rfl⟩ cert81 cert82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked80 : Certificate.checkMask projection candidates clauses 7788450239581435624200912616038400 141583224356560634052624947134468 cert80 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788450239581435624200912616038400 141583224356560634052624947134468 8112968793239862350984068636614656 466101778014987360835780967710724 ⟨108, of_decide_eq_true rfl⟩ cert81 cert82 (by decide +kernel) checked81 checked82
/-- The coverage subtree at node 78; `checked78` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert78 : Certificate 113 1467 753 := .split ⟨92, of_decide_eq_true rfl⟩ cert79 cert80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked78 : Certificate.checkMask projection candidates clauses 7788445287821278482679813019541504 141583224356560634052624947134468 cert78 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287821278482679813019541504 141583224356560634052624947134468 7788450239581435624200912616038400 141588176116717775573724543631364 ⟨92, of_decide_eq_true rfl⟩ cert79 cert80 (by decide +kernel) checked79 checked80
/-- The coverage subtree at node 76; `checked76` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert76 : Certificate 113 1467 753 := .split ⟨74, of_decide_eq_true rfl⟩ cert77 cert78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked76 : Certificate.checkMask projection candidates clauses 7788445287802389016748334438686720 141583224356560634052624947134468 cert76 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802389016748334438686720 141583224356560634052624947134468 7788445287821278482679813019541504 141583224375450099984103527989252 ⟨74, of_decide_eq_true rfl⟩ cert77 cert78 (by decide +kernel) checked77 checked78
/-- The coverage subtree at node 74; `checked74` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert74 : Certificate 113 1467 753 := .split ⟨67, of_decide_eq_true rfl⟩ cert75 cert76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked74 : Certificate.checkMask projection candidates clauses 7788445287802241442795744762273792 141583224356560634052624947134468 cert74 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802241442795744762273792 141583224356560634052624947134468 7788445287802389016748334438686720 141583224356708208005214623547396 ⟨67, of_decide_eq_true rfl⟩ cert75 cert76 (by decide +kernel) checked75 checked76
/-- The coverage subtree at node 72; `checked72` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert72 : Certificate 113 1467 753 := .split ⟨28, of_decide_eq_true rfl⟩ cert73 cert74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked72 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493838336 141583224356560634052624947134468 cert72 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802241442795744493838336 141583224356560634052624947134468 7788445287802241442795744762273792 141583224356560634052625215569924 ⟨28, of_decide_eq_true rfl⟩ cert73 cert74 (by decide +kernel) checked73 checked74
/-- The coverage subtree at node 103; `checked103` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert103 : Certificate 113 1467 753 := (.reject ⟨49, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked103 : Certificate.checkMask projection candidates clauses 7788445287802241442795778853576704 141583224356560634052590587396100 cert103 = true := by
  decide +kernel
/-- The coverage subtree at node 71; `checked71` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert71 : Certificate 113 1467 753 := .split ⟨35, of_decide_eq_true rfl⟩ cert72 cert103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked71 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493838336 141583224356560634052590587396100 cert71 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802241442795744493838336 141583224356560634052590587396100 7788445287802241442795778853576704 141583224356560634052624947134468 ⟨35, of_decide_eq_true rfl⟩ cert72 cert103 (by decide +kernel) checked72 checked103
/-- The coverage subtree at node 31; `checked31` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert31 : Certificate 113 1467 753 := .split ⟨13, of_decide_eq_true rfl⟩ cert32 cert71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked31 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493830144 141583224356560634052590587396100 cert31 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802241442795744493830144 141583224356560634052590587396100 7788445287802241442795744493838336 141583224356560634052590587404292 ⟨13, of_decide_eq_true rfl⟩ cert32 cert71 (by decide +kernel) checked32 checked71
/-- The coverage subtree at node 104; `checked104` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert104 : Certificate 113 1467 753 := (.reject ⟨223, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked104 : Certificate.checkMask projection candidates clauses 7788445287802241442796019371737088 141583224356560634052315709489156 cert104 = true := by
  decide +kernel
/-- The coverage subtree at node 30; `checked30` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert30 : Certificate 113 1467 753 := .split ⟨38, of_decide_eq_true rfl⟩ cert31 cert104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked30 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493830144 141583224356560634052315709489156 cert30 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802241442795744493830144 141583224356560634052315709489156 7788445287802241442796019371737088 141583224356560634052590587396100 ⟨38, of_decide_eq_true rfl⟩ cert31 cert104 (by decide +kernel) checked31 checked104
/-- The coverage subtree at node 105; `checked105` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert105 : Certificate 113 1467 753 := (.reject ⟨9, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked105 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493830148 141583224356560634052315709489152 cert105 = true := by
  decide +kernel
/-- The coverage subtree at node 29; `checked29` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert29 : Certificate 113 1467 753 := .split ⟨2, of_decide_eq_true rfl⟩ cert30 cert105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked29 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493830144 141583224356560634052315709489152 cert29 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802241442795744493830144 141583224356560634052315709489152 7788445287802241442795744493830148 141583224356560634052315709489156 ⟨2, of_decide_eq_true rfl⟩ cert30 cert105 (by decide +kernel) checked30 checked105
/-- The coverage subtree at node 106; `checked106` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert106 : Certificate 113 1467 753 := (.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨432, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨20, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨433, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.reject ⟨441, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨481, of_decide_eq_true rfl⟩)
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨489, of_decide_eq_true rfl⟩)
(.accept ⟨497, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨482, of_decide_eq_true rfl⟩)
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨490, of_decide_eq_true rfl⟩)
(.accept ⟨498, of_decide_eq_true rfl⟩))))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨629, of_decide_eq_true rfl⟩)
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨637, of_decide_eq_true rfl⟩)
(.accept ⟨645, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨630, of_decide_eq_true rfl⟩)
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨638, of_decide_eq_true rfl⟩)
(.accept ⟨646, of_decide_eq_true rfl⟩)))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨443, of_decide_eq_true rfl⟩))
(.reject ⟨260, of_decide_eq_true rfl⟩))
(.reject ⟨146, of_decide_eq_true rfl⟩))
(.reject ⟨308, of_decide_eq_true rfl⟩))))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨730, of_decide_eq_true rfl⟩)
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨91, of_decide_eq_true rfl⟩)
(.accept ⟨742, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨731, of_decide_eq_true rfl⟩)
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨91, of_decide_eq_true rfl⟩)
(.accept ⟨743, of_decide_eq_true rfl⟩)))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨443, of_decide_eq_true rfl⟩))
(.reject ⟨260, of_decide_eq_true rfl⟩))
(.reject ⟨146, of_decide_eq_true rfl⟩))
(.reject ⟨308, of_decide_eq_true rfl⟩))))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨483, of_decide_eq_true rfl⟩)
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨491, of_decide_eq_true rfl⟩)
(.accept ⟨499, of_decide_eq_true rfl⟩)))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨631, of_decide_eq_true rfl⟩)
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨639, of_decide_eq_true rfl⟩)
(.accept ⟨647, of_decide_eq_true rfl⟩)))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨732, of_decide_eq_true rfl⟩)
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨91, of_decide_eq_true rfl⟩)
(.accept ⟨744, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩)))))
(.reject ⟨470, of_decide_eq_true rfl⟩)))))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨391, of_decide_eq_true rfl⟩)))
(.reject ⟨541, of_decide_eq_true rfl⟩))
(.reject ⟨493, of_decide_eq_true rfl⟩))
(.reject ⟨256, of_decide_eq_true rfl⟩))
(.reject ⟨279, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨398, of_decide_eq_true rfl⟩))
(.reject ⟨240, of_decide_eq_true rfl⟩))
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨509, of_decide_eq_true rfl⟩)
(.accept ⟨510, of_decide_eq_true rfl⟩))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨657, of_decide_eq_true rfl⟩)
(.accept ⟨658, of_decide_eq_true rfl⟩)))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.accept ⟨511, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨391, of_decide_eq_true rfl⟩))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨364, of_decide_eq_true rfl⟩)))
(.reject ⟨541, of_decide_eq_true rfl⟩))
(.reject ⟨443, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨399, of_decide_eq_true rfl⟩))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨262, of_decide_eq_true rfl⟩))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.reject ⟨89, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨516, of_decide_eq_true rfl⟩)
(.accept ⟨539, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨551, of_decide_eq_true rfl⟩)
(.accept ⟨563, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨517, of_decide_eq_true rfl⟩)
(.accept ⟨540, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨552, of_decide_eq_true rfl⟩)
(.accept ⟨564, of_decide_eq_true rfl⟩))))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨278, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨575, of_decide_eq_true rfl⟩)
(.accept ⟨576, of_decide_eq_true rfl⟩)))))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨518, of_decide_eq_true rfl⟩)
(.accept ⟨541, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨553, of_decide_eq_true rfl⟩)
(.accept ⟨565, of_decide_eq_true rfl⟩)))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.accept ⟨577, of_decide_eq_true rfl⟩))))
(.reject ⟨470, of_decide_eq_true rfl⟩)))
(.reject ⟨216, of_decide_eq_true rfl⟩)))
(.reject ⟨160, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨391, of_decide_eq_true rfl⟩)))
(.reject ⟨540, of_decide_eq_true rfl⟩))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨366, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨305, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨541, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨673, of_decide_eq_true rfl⟩)
(.accept ⟨685, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨278, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.accept ⟨695, of_decide_eq_true rfl⟩)))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨674, of_decide_eq_true rfl⟩)
(.accept ⟨686, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨278, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.accept ⟨696, of_decide_eq_true rfl⟩)))
(.reject ⟨159, of_decide_eq_true rfl⟩))
(.reject ⟨153, of_decide_eq_true rfl⟩)))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨443, of_decide_eq_true rfl⟩)))
(.reject ⟨260, of_decide_eq_true rfl⟩))
(.reject ⟨146, of_decide_eq_true rfl⟩))
(.reject ⟨307, of_decide_eq_true rfl⟩)))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨768, of_decide_eq_true rfl⟩)
(.accept ⟨769, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨274, of_decide_eq_true rfl⟩))
(.reject ⟨257, of_decide_eq_true rfl⟩))
(.reject ⟨91, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨787, of_decide_eq_true rfl⟩)
(.accept ⟨788, of_decide_eq_true rfl⟩))))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.reject ⟨393, of_decide_eq_true rfl⟩))
(.reject ⟨544, of_decide_eq_true rfl⟩)))
(.reject ⟨538, of_decide_eq_true rfl⟩)))
(.reject ⟨44, of_decide_eq_true rfl⟩)))))))
(.reject ⟨103, of_decide_eq_true rfl⟩)))
(.reject ⟨26, of_decide_eq_true rfl⟩))
(.split ⟨6, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨23, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨528, of_decide_eq_true rfl⟩)
(.accept ⟨529, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨278, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨400, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨275, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.reject ⟨276, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨217, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨278, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨280, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨582, of_decide_eq_true rfl⟩)
(.accept ⟨583, of_decide_eq_true rfl⟩))
(.reject ⟨464, of_decide_eq_true rfl⟩)))
(.reject ⟨281, of_decide_eq_true rfl⟩))))
(.reject ⟨218, of_decide_eq_true rfl⟩)))))))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.reject ⟨537, of_decide_eq_true rfl⟩)))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.reject ⟨395, of_decide_eq_true rfl⟩))
(.reject ⟨253, of_decide_eq_true rfl⟩)))
(.reject ⟨103, of_decide_eq_true rfl⟩))))))
(.reject ⟨226, of_decide_eq_true rfl⟩))
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨51, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨52, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨54, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨55, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨155, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨156, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨305, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨487, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨484, of_decide_eq_true rfl⟩)
(.accept ⟨492, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.accept ⟨500, of_decide_eq_true rfl⟩)))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨632, of_decide_eq_true rfl⟩)
(.accept ⟨640, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.accept ⟨648, of_decide_eq_true rfl⟩)))))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨90, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨733, of_decide_eq_true rfl⟩)
(.reject ⟨91, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.accept ⟨745, of_decide_eq_true rfl⟩))))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨541, of_decide_eq_true rfl⟩))
(.reject ⟨493, of_decide_eq_true rfl⟩))
(.reject ⟨256, of_decide_eq_true rfl⟩))
(.reject ⟨279, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨398, of_decide_eq_true rfl⟩))
(.reject ⟨240, of_decide_eq_true rfl⟩))
(.split ⟨95, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨519, of_decide_eq_true rfl⟩)
(.accept ⟨542, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨554, of_decide_eq_true rfl⟩)
(.accept ⟨566, of_decide_eq_true rfl⟩)))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨278, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.accept ⟨578, of_decide_eq_true rfl⟩))))
(.reject ⟨540, of_decide_eq_true rfl⟩))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨79, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨541, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨471, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨675, of_decide_eq_true rfl⟩)
(.accept ⟨687, of_decide_eq_true rfl⟩)))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨278, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.accept ⟨697, of_decide_eq_true rfl⟩))))))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨90, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨79, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨541, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨770, of_decide_eq_true rfl⟩)
(.reject ⟨91, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.accept ⟨789, of_decide_eq_true rfl⟩)))))))
(.reject ⟨122, of_decide_eq_true rfl⟩))))))
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨23, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨26, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨27, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.reject ⟨25, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨225, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.reject ⟨227, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨140, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨142, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨143, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨144, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨145, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨147, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨230, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨259, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨266, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨371, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨90, of_decide_eq_true rfl⟩)
(.accept ⟨790, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨228, of_decide_eq_true rfl⟩))))))
(.reject ⟨121, of_decide_eq_true rfl⟩))))
(.reject ⟨41, of_decide_eq_true rfl⟩)))
(.reject ⟨115, of_decide_eq_true rfl⟩)))))))))))))))
(.split ⟨6, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.reject ⟨23, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.accept ⟨530, of_decide_eq_true rfl⟩)
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.reject ⟨541, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨278, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨400, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨275, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.reject ⟨276, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨217, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨278, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨280, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.accept ⟨584, of_decide_eq_true rfl⟩))))
(.reject ⟨218, of_decide_eq_true rfl⟩))))))
(.reject ⟨540, of_decide_eq_true rfl⟩))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨79, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨677, of_decide_eq_true rfl⟩)
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.reject ⟨504, of_decide_eq_true rfl⟩)))))))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨90, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨79, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨541, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨772, of_decide_eq_true rfl⟩)
(.reject ⟨91, of_decide_eq_true rfl⟩))
(.reject ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.accept ⟨791, of_decide_eq_true rfl⟩)))))))
(.reject ⟨122, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨44, of_decide_eq_true rfl⟩)))))))))))))
(.reject ⟨49, of_decide_eq_true rfl⟩)))
(.reject ⟨552, of_decide_eq_true rfl⟩))
(.reject ⟨250, of_decide_eq_true rfl⟩)))
(.reject ⟨416, of_decide_eq_true rfl⟩))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨409, of_decide_eq_true rfl⟩))
(.reject ⟨297, of_decide_eq_true rfl⟩))
(.reject ⟨94, of_decide_eq_true rfl⟩)))))
(.reject ⟨326, of_decide_eq_true rfl⟩))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨36, of_decide_eq_true rfl⟩))
(.reject ⟨271, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked106 : Certificate.checkMask projection candidates clauses 7788445307145054556629811289128960 141583205013747520218248914190336 cert106 = true := by
  decide +kernel
/-- The coverage subtree at node 28; `checked28` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert28 : Certificate 113 1467 753 := .split ⟨84, of_decide_eq_true rfl⟩ cert29 cert106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked28 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493830144 141583205013747520218248914190336 cert28 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802241442795744493830144 141583205013747520218248914190336 7788445307145054556629811289128960 141583224356560634052315709489152 ⟨84, of_decide_eq_true rfl⟩ cert29 cert106 (by decide +kernel) checked29 checked106
/-- The coverage subtree at node 107; `checked107` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert107 : Certificate 113 1467 753 := (.reject ⟨301, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked107 : Certificate.checkMask projection candidates clauses 7788445287802242019256496797253632 141583205013746943757496610766848 cert107 = true := by
  decide +kernel
/-- The coverage subtree at node 27; `checked27` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert27 : Certificate 113 1467 753 := .split ⟨59, of_decide_eq_true rfl⟩ cert28 cert107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked27 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493830144 141583205013746943757496610766848 cert27 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802241442795744493830144 141583205013746943757496610766848 7788445287802242019256496797253632 141583205013747520218248914190336 ⟨59, of_decide_eq_true rfl⟩ cert28 cert107 (by decide +kernel) checked28 checked107
/-- The coverage subtree at node 108; `checked108` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert108 : Certificate 113 1467 753 := (.reject ⟨546, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked108 : Certificate.checkMask projection candidates clauses 7829010107009544783643638996402176 101018385806443602909602108194816 cert108 = true := by
  decide +kernel
/-- The coverage subtree at node 26; `checked26` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert26 : Certificate 113 1467 753 := .split ⟨105, of_decide_eq_true rfl⟩ cert27 cert108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked26 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493830144 101018385806443602909602108194816 cert26 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802241442795744493830144 101018385806443602909602108194816 7829010107009544783643638996402176 141583205013746943757496610766848 ⟨105, of_decide_eq_true rfl⟩ cert27 cert108 (by decide +kernel) checked27 checked108
/-- The coverage subtree at node 109; `checked109` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert109 : Certificate 113 1467 753 := (.reject ⟨474, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked109 : Certificate.checkMask projection candidates clauses 7788447763682320013556294292078592 101015909926365032149052309946368 cert109 = true := by
  decide +kernel
/-- The coverage subtree at node 25; `checked25` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert25 : Certificate 113 1467 753 := .split ⟨91, of_decide_eq_true rfl⟩ cert26 cert109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked25 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493830144 101015909926365032149052309946368 cert25 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802241442795744493830144 101015909926365032149052309946368 7788447763682320013556294292078592 101018385806443602909602108194816 ⟨91, of_decide_eq_true rfl⟩ cert26 cert109 (by decide +kernel) checked26 checked109
/-- The coverage subtree at node 110; `checked110` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert110 : Certificate 113 1467 753 := (.reject ⟨408, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked110 : Certificate.checkMask projection candidates clauses 7788445288104472897699401787506688 101015909624133577245395016269824 cert110 = true := by
  decide +kernel
/-- The coverage subtree at node 24; `checked24` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert24 : Certificate 113 1467 753 := .split ⟨78, of_decide_eq_true rfl⟩ cert25 cert110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked24 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493830144 101015909624133577245395016269824 cert24 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802241442795744493830144 101015909624133577245395016269824 7788445288104472897699401787506688 101015909926365032149052309946368 ⟨78, of_decide_eq_true rfl⟩ cert25 cert110 (by decide +kernel) checked25 checked110
/-- The coverage subtree at node 111; `checked111` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert111 : Certificate 113 1467 753 := (.reject ⟨527, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked111 : Certificate.checkMask projection candidates clauses 7793515890203154360401731306651648 95945307223220659639408203448320 cert111 = true := by
  decide +kernel
/-- The coverage subtree at node 23; `checked23` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert23 : Certificate 113 1467 753 := .split ⟨102, of_decide_eq_true rfl⟩ cert24 cert111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked23 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493830144 95945307223220659639408203448320 cert23 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802241442795744493830144 95945307223220659639408203448320 7793515890203154360401731306651648 101015909624133577245395016269824 ⟨102, of_decide_eq_true rfl⟩ cert24 cert111 (by decide +kernel) checked24 checked111
/-- The coverage subtree at node 112; `checked112` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert112 : Certificate 113 1467 753 := (.reject ⟨525, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked112 : Certificate.checkMask projection candidates clauses 7790980589002697901598737900240896 93410006022764200836414797037568 cert112 = true := by
  decide +kernel
/-- The coverage subtree at node 22; `checked22` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert22 : Certificate 113 1467 753 := .split ⟨101, of_decide_eq_true rfl⟩ cert23 cert112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked22 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493830144 93410006022764200836414797037568 cert22 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802241442795744493830144 93410006022764200836414797037568 7790980589002697901598737900240896 95945307223220659639408203448320 ⟨101, of_decide_eq_true rfl⟩ cert23 cert112 (by decide +kernel) checked23 checked112
/-- The coverage subtree at node 113; `checked113` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert113 : Certificate 113 1467 753 := (.reject ⟨244, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked113 : Certificate.checkMask projection candidates clauses 7788445287802241442813336679874560 93410006022764200818822610993152 cert113 = true := by
  decide +kernel
/-- The coverage subtree at node 21; `checked21` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert21 : Certificate 113 1467 753 := .split ⟨44, of_decide_eq_true rfl⟩ cert22 cert113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked21 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493830144 93410006022764200818822610993152 cert21 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802241442795744493830144 93410006022764200818822610993152 7788445287802241442813336679874560 93410006022764200836414797037568 ⟨44, of_decide_eq_true rfl⟩ cert22 cert113 (by decide +kernel) checked22 checked113
/-- The coverage subtree at node 117; `checked117` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert117 : Certificate 113 1467 753 := (.reject ⟨511, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked117 : Certificate.checkMask projection candidates clauses 7789079113102355557496492845432832 92776181327112995926488358371330 cert117 = true := by
  decide +kernel
/-- The coverage subtree at node 119; `checked119` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert119 : Certificate 113 1467 753 := (.reject ⟨512, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked119 : Certificate.checkMask projection candidates clauses 7789079113706818467303807432785920 93093093372707143469547946819586 cert119 = true := by
  decide +kernel
/-- The coverage subtree at node 131; `checked131` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert131 : Certificate 113 1467 753 := (.reject ⟨515, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked131 : Certificate.checkMask projection candidates clauses 7789396026356875524654181608587264 92776185635092112851812030332934 cert131 = true := by
  decide +kernel
/-- The coverage subtree at node 135; `checked135` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert135 : Certificate 113 1467 753 := (.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨820, of_decide_eq_true rfl⟩)
(.accept ⟨821, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨836, of_decide_eq_true rfl⟩)
(.accept ⟨844, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨324, of_decide_eq_true rfl⟩)
(.accept ⟨848, of_decide_eq_true rfl⟩)))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨837, of_decide_eq_true rfl⟩)
(.accept ⟨845, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨324, of_decide_eq_true rfl⟩)
(.accept ⟨849, of_decide_eq_true rfl⟩)))))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨822, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨838, of_decide_eq_true rfl⟩)
(.accept ⟨846, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨324, of_decide_eq_true rfl⟩)
(.accept ⟨850, of_decide_eq_true rfl⟩))))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩)))))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨391, of_decide_eq_true rfl⟩)))
(.reject ⟨387, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.reject ⟨150, of_decide_eq_true rfl⟩))
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨824, of_decide_eq_true rfl⟩)
(.accept ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨149, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨825, of_decide_eq_true rfl⟩)
(.accept ⟨841, of_decide_eq_true rfl⟩)))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨826, of_decide_eq_true rfl⟩)
(.accept ⟨842, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩)))))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨391, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨214, of_decide_eq_true rfl⟩)))
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨522, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨524, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨828, of_decide_eq_true rfl⟩)
(.accept ⟨829, of_decide_eq_true rfl⟩))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.accept ⟨830, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨391, of_decide_eq_true rfl⟩))))
(.reject ⟨213, of_decide_eq_true rfl⟩))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.reject ⟨332, of_decide_eq_true rfl⟩)))
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨51, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨52, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨54, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨55, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨155, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨156, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨305, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨487, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨823, of_decide_eq_true rfl⟩)
(.accept ⟨839, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨847, of_decide_eq_true rfl⟩)
(.accept ⟨851, of_decide_eq_true rfl⟩))))
(.reject ⟨524, of_decide_eq_true rfl⟩)))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.reject ⟨150, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨827, of_decide_eq_true rfl⟩)
(.accept ⟨843, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨831, of_decide_eq_true rfl⟩)
(.reject ⟨332, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))))))
(.reject ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨44, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨49, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩)))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨493, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.reject ⟨398, of_decide_eq_true rfl⟩))
(.reject ⟨240, of_decide_eq_true rfl⟩))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨23, of_decide_eq_true rfl⟩))
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨852, of_decide_eq_true rfl⟩)
(.accept ⟨884, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨856, of_decide_eq_true rfl⟩)
(.accept ⟨888, of_decide_eq_true rfl⟩)))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨853, of_decide_eq_true rfl⟩)
(.accept ⟨885, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨857, of_decide_eq_true rfl⟩)
(.accept ⟨889, of_decide_eq_true rfl⟩))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨903, of_decide_eq_true rfl⟩)
(.accept ⟨911, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨935, of_decide_eq_true rfl⟩)
(.accept ⟨943, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨919, of_decide_eq_true rfl⟩)
(.accept ⟨927, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨951, of_decide_eq_true rfl⟩)
(.accept ⟨959, of_decide_eq_true rfl⟩)))))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨904, of_decide_eq_true rfl⟩)
(.accept ⟨912, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨936, of_decide_eq_true rfl⟩)
(.accept ⟨944, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨920, of_decide_eq_true rfl⟩)
(.accept ⟨928, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨952, of_decide_eq_true rfl⟩)
(.accept ⟨960, of_decide_eq_true rfl⟩)))))))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.reject ⟨529, of_decide_eq_true rfl⟩)))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨860, of_decide_eq_true rfl⟩)
(.accept ⟨892, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.accept ⟨907, of_decide_eq_true rfl⟩)
(.accept ⟨939, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨378, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨915, of_decide_eq_true rfl⟩)
(.accept ⟨923, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨947, of_decide_eq_true rfl⟩)
(.accept ⟨955, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨324, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.accept ⟨931, of_decide_eq_true rfl⟩)
(.accept ⟨963, of_decide_eq_true rfl⟩))
(.reject ⟨325, of_decide_eq_true rfl⟩))))))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨861, of_decide_eq_true rfl⟩)
(.accept ⟨893, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.accept ⟨908, of_decide_eq_true rfl⟩)
(.accept ⟨940, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨378, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨916, of_decide_eq_true rfl⟩)
(.accept ⟨924, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨948, of_decide_eq_true rfl⟩)
(.accept ⟨956, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨324, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.accept ⟨932, of_decide_eq_true rfl⟩)
(.accept ⟨964, of_decide_eq_true rfl⟩))
(.reject ⟨325, of_decide_eq_true rfl⟩)))))))
(.reject ⟨387, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.reject ⟨150, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨864, of_decide_eq_true rfl⟩)
(.accept ⟨896, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨149, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨865, of_decide_eq_true rfl⟩)
(.accept ⟨897, of_decide_eq_true rfl⟩)))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.reject ⟨529, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩)))))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨854, of_decide_eq_true rfl⟩)
(.accept ⟨886, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨862, of_decide_eq_true rfl⟩)
(.accept ⟨894, of_decide_eq_true rfl⟩))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨905, of_decide_eq_true rfl⟩)
(.accept ⟨913, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨937, of_decide_eq_true rfl⟩)
(.accept ⟨945, of_decide_eq_true rfl⟩)))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨909, of_decide_eq_true rfl⟩)
(.accept ⟨917, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨941, of_decide_eq_true rfl⟩)
(.accept ⟨949, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨921, of_decide_eq_true rfl⟩)
(.accept ⟨929, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨953, of_decide_eq_true rfl⟩)
(.accept ⟨961, of_decide_eq_true rfl⟩)))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨925, of_decide_eq_true rfl⟩)
(.accept ⟨933, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨957, of_decide_eq_true rfl⟩)
(.accept ⟨965, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))))))))
(.reject ⟨387, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.reject ⟨150, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨858, of_decide_eq_true rfl⟩)
(.accept ⟨890, of_decide_eq_true rfl⟩))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨866, of_decide_eq_true rfl⟩)
(.accept ⟨898, of_decide_eq_true rfl⟩))))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.reject ⟨529, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩)))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩)))
(.reject ⟨216, of_decide_eq_true rfl⟩)))
(.reject ⟨160, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨391, of_decide_eq_true rfl⟩)))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨508, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨868, of_decide_eq_true rfl⟩)
(.accept ⟨869, of_decide_eq_true rfl⟩))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.accept ⟨870, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨391, of_decide_eq_true rfl⟩)))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.reject ⟨25, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨872, of_decide_eq_true rfl⟩)
(.accept ⟨900, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨149, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨873, of_decide_eq_true rfl⟩)
(.accept ⟨901, of_decide_eq_true rfl⟩)))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨874, of_decide_eq_true rfl⟩)
(.reject ⟨514, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩)))
(.reject ⟨216, of_decide_eq_true rfl⟩)))
(.reject ⟨160, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨391, of_decide_eq_true rfl⟩)))))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨529, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩)))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨22, of_decide_eq_true rfl⟩)))
(.split ⟨6, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨508, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨876, of_decide_eq_true rfl⟩)
(.accept ⟨877, of_decide_eq_true rfl⟩))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨880, of_decide_eq_true rfl⟩)
(.accept ⟨881, of_decide_eq_true rfl⟩))))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.accept ⟨878, of_decide_eq_true rfl⟩)
(.accept ⟨882, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩)))))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨391, of_decide_eq_true rfl⟩)))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨400, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨378, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩)))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨36, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩)))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨22, of_decide_eq_true rfl⟩))))
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨51, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨52, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨54, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨55, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨155, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨156, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨305, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨487, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨855, of_decide_eq_true rfl⟩)
(.accept ⟨887, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨863, of_decide_eq_true rfl⟩)
(.accept ⟨895, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.accept ⟨906, of_decide_eq_true rfl⟩)
(.accept ⟨910, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.accept ⟨938, of_decide_eq_true rfl⟩)
(.accept ⟨942, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩)))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨378, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨914, of_decide_eq_true rfl⟩)
(.accept ⟨922, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨946, of_decide_eq_true rfl⟩)
(.accept ⟨954, of_decide_eq_true rfl⟩)))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨918, of_decide_eq_true rfl⟩)
(.accept ⟨926, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨950, of_decide_eq_true rfl⟩)
(.accept ⟨958, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))))
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨324, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.accept ⟨930, of_decide_eq_true rfl⟩)
(.accept ⟨962, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.accept ⟨934, of_decide_eq_true rfl⟩)
(.accept ⟨966, of_decide_eq_true rfl⟩)))
(.reject ⟨325, of_decide_eq_true rfl⟩)))))))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.reject ⟨150, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨859, of_decide_eq_true rfl⟩)
(.accept ⟨891, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨867, of_decide_eq_true rfl⟩)
(.accept ⟨899, of_decide_eq_true rfl⟩)))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.reject ⟨529, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩)))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨508, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨871, of_decide_eq_true rfl⟩)
(.reject ⟨25, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨875, of_decide_eq_true rfl⟩)
(.accept ⟨902, of_decide_eq_true rfl⟩)))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨529, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩)))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨22, of_decide_eq_true rfl⟩)))
(.split ⟨6, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨508, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.accept ⟨879, of_decide_eq_true rfl⟩)
(.accept ⟨883, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨400, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨378, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩)))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨36, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩)))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨22, of_decide_eq_true rfl⟩)))))))
(.reject ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨44, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨11, of_decide_eq_true rfl⟩)))
(.reject ⟨118, of_decide_eq_true rfl⟩))
(.reject ⟨116, of_decide_eq_true rfl⟩))
(.reject ⟨103, of_decide_eq_true rfl⟩)))
(.reject ⟨223, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked135 : Certificate.checkMask projection candidates clauses 7789396026356875524794919096942592 1411132829215263804101712670867462 cert135 = true := by
  decide +kernel
/-- The coverage subtree at node 136; `checked136` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert136 : Certificate 113 1467 753 := (.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨432, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨20, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.reject ⟨441, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨522, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨524, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨832, of_decide_eq_true rfl⟩)
(.accept ⟨833, of_decide_eq_true rfl⟩))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.accept ⟨834, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨391, of_decide_eq_true rfl⟩)))
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨51, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨52, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨54, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨55, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨155, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨156, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.accept ⟨835, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨11, of_decide_eq_true rfl⟩))))
(.reject ⟨213, of_decide_eq_true rfl⟩))))
(.reject ⟨493, of_decide_eq_true rfl⟩))
(.reject ⟨446, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.reject ⟨332, of_decide_eq_true rfl⟩)))
(.reject ⟨279, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨398, of_decide_eq_true rfl⟩))
(.reject ⟨250, of_decide_eq_true rfl⟩))
(.reject ⟨240, of_decide_eq_true rfl⟩))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨23, of_decide_eq_true rfl⟩))
(.reject ⟨116, of_decide_eq_true rfl⟩)))))
(.reject ⟨326, of_decide_eq_true rfl⟩))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨36, of_decide_eq_true rfl⟩))
(.reject ⟨271, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked136 : Certificate.checkMask projection candidates clauses 7789396045699688638628985892241408 1411132809872450690267645875568646 cert136 = true := by
  decide +kernel
/-- The coverage subtree at node 134; `checked134` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert134 : Certificate 113 1467 753 := .split ⟨84, of_decide_eq_true rfl⟩ cert135 cert136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked134 : Certificate.checkMask projection candidates clauses 7789396026356875524794919096942592 1411132809872450690267645875568646 cert134 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7789396026356875524794919096942592 1411132809872450690267645875568646 7789396045699688638628985892241408 1411132829215263804101712670867462 ⟨84, of_decide_eq_true rfl⟩ cert135 cert136 (by decide +kernel) checked135 checked136
/-- The coverage subtree at node 137; `checked137` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert137 : Certificate 113 1467 753 := (.reject ⟨552, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked137 : Certificate.checkMask projection candidates clauses 9087470240990582431927543179247616 113058595238743783135021793263622 cert137 = true := by
  decide +kernel
/-- The coverage subtree at node 133; `checked133` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert133 : Certificate 113 1467 753 := .split ⟨110, of_decide_eq_true rfl⟩ cert134 cert137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked133 : Certificate.checkMask projection candidates clauses 7789396026356875524794919096942592 113058595238743783135021793263622 cert133 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7789396026356875524794919096942592 113058595238743783135021793263622 9087470240990582431927543179247616 1411132809872450690267645875568646 ⟨110, of_decide_eq_true rfl⟩ cert134 cert137 (by decide +kernel) checked134 checked137
/-- The coverage subtree at node 138; `checked138` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert138 : Certificate 113 1467 753 := (.reject ⟨540, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked138 : Certificate.checkMask projection candidates clauses 7809678435960527195218866348228608 92776185635092112711074541977606 cert138 = true := by
  decide +kernel
/-- The coverage subtree at node 132; `checked132` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert132 : Certificate 113 1467 753 := .split ⟨104, of_decide_eq_true rfl⟩ cert133 cert138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked132 : Certificate.checkMask projection candidates clauses 7789396026356875524794919096942592 92776185635092112711074541977606 cert132 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7789396026356875524794919096942592 92776185635092112711074541977606 7809678435960527195218866348228608 113058595238743783135021793263622 ⟨104, of_decide_eq_true rfl⟩ cert133 cert138 (by decide +kernel) checked133 checked138
/-- The coverage subtree at node 130; `checked130` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert130 : Certificate 113 1467 753 := .split ⟨47, of_decide_eq_true rfl⟩ cert131 cert132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked130 : Certificate.checkMask projection candidates clauses 7789396026356875524654181608587264 92776185635092112711074541977606 cert130 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7789396026356875524654181608587264 92776185635092112711074541977606 7789396026356875524794919096942592 92776185635092112851812030332934 ⟨47, of_decide_eq_true rfl⟩ cert131 cert132 (by decide +kernel) checked131 checked132
/-- The coverage subtree at node 139; `checked139` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert139 : Certificate 113 1467 753 := (.reject ⟨507, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked139 : Certificate.checkMask projection candidates clauses 7789396031192578803112698307411968 92776180799388834252557843152902 cert139 = true := by
  decide +kernel
/-- The coverage subtree at node 129; `checked129` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert129 : Certificate 113 1467 753 := .split ⟨82, of_decide_eq_true rfl⟩ cert130 cert139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked129 : Certificate.checkMask projection candidates clauses 7789396026356875524654181608587264 92776180799388834252557843152902 cert129 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7789396026356875524654181608587264 92776180799388834252557843152902 7789396031192578803112698307411968 92776185635092112711074541977606 ⟨82, of_decide_eq_true rfl⟩ cert130 cert139 (by decide +kernel) checked130 checked139
/-- The coverage subtree at node 140; `checked140` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert140 : Certificate 113 1467 753 := (.reject ⟨402, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked140 : Certificate.checkMask projection candidates clauses 7789396026432433388380095932006400 92776180723830970526643519733766 cert140 = true := by
  decide +kernel
/-- The coverage subtree at node 128; `checked128` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert128 : Certificate 113 1467 753 := .split ⟨76, of_decide_eq_true rfl⟩ cert129 cert140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked128 : Certificate.checkMask projection candidates clauses 7789396026356875524654181608587264 92776180723830970526643519733766 cert128 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7789396026356875524654181608587264 92776180723830970526643519733766 7789396026432433388380095932006400 92776180799388834252557843152902 ⟨76, of_decide_eq_true rfl⟩ cert129 cert140 (by decide +kernel) checked129 checked140
/-- The coverage subtree at node 141; `checked141` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert141 : Certificate 113 1467 753 := (.reject ⟨255, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked141 : Certificate.checkMask projection candidates clauses 7789396026356875529157781235957760 92776180723830966023043892363270 cert141 = true := by
  decide +kernel
/-- The coverage subtree at node 127; `checked127` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert127 : Certificate 113 1467 753 := .split ⟨52, of_decide_eq_true rfl⟩ cert128 cert141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked127 : Certificate.checkMask projection candidates clauses 7789396026356875524654181608587264 92776180723830966023043892363270 cert127 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7789396026356875524654181608587264 92776180723830966023043892363270 7789396026356875529157781235957760 92776180723830970526643519733766 ⟨52, of_decide_eq_true rfl⟩ cert128 cert141 (by decide +kernel) checked128 checked141
/-- The coverage subtree at node 142; `checked142` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert142 : Certificate 113 1467 753 := (.reject ⟨243, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked142 : Certificate.checkMask projection candidates clauses 7789396026356875524671773794631680 92776180723830966005451706318854 cert142 = true := by
  decide +kernel
/-- The coverage subtree at node 126; `checked126` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert126 : Certificate 113 1467 753 := .split ⟨44, of_decide_eq_true rfl⟩ cert127 cert142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked126 : Certificate.checkMask projection candidates clauses 7789396026356875524654181608587264 92776180723830966005451706318854 cert126 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7789396026356875524654181608587264 92776180723830966005451706318854 7789396026356875524671773794631680 92776180723830966023043892363270 ⟨44, of_decide_eq_true rfl⟩ cert127 cert142 (by decide +kernel) checked127 checked142
/-- The coverage subtree at node 143; `checked143` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert143 : Certificate 113 1467 753 := (.reject ⟨246, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked143 : Certificate.checkMask projection candidates clauses 7789396026356875524689365980676096 92776180723830965970267334230022 cert143 = true := by
  decide +kernel
/-- The coverage subtree at node 125; `checked125` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert125 : Certificate 113 1467 753 := .split ⟨45, of_decide_eq_true rfl⟩ cert126 cert143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked125 : Certificate.checkMask projection candidates clauses 7789396026356875524654181608587264 92776180723830965970267334230022 cert125 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7789396026356875524654181608587264 92776180723830965970267334230022 7789396026356875524689365980676096 92776180723830966005451706318854 ⟨45, of_decide_eq_true rfl⟩ cert126 cert143 (by decide +kernel) checked126 checked143
/-- The coverage subtree at node 144; `checked144` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert144 : Certificate 113 1467 753 := (.reject ⟨7, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked144 : Certificate.checkMask projection candidates clauses 7789396026356875524654181608587268 92776180723830965970267334230018 cert144 = true := by
  decide +kernel
/-- The coverage subtree at node 124; `checked124` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert124 : Certificate 113 1467 753 := .split ⟨2, of_decide_eq_true rfl⟩ cert125 cert144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked124 : Certificate.checkMask projection candidates clauses 7789396026356875524654181608587264 92776180723830965970267334230018 cert124 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7789396026356875524654181608587264 92776180723830965970267334230018 7789396026356875524654181608587268 92776180723830965970267334230022 ⟨2, of_decide_eq_true rfl⟩ cert125 cert144 (by decide +kernel) checked125 checked144
/-- The coverage subtree at node 145; `checked145` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert145 : Certificate 113 1467 753 := (.reject ⟨90, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked145 : Certificate.checkMask projection candidates clauses 7789396026356875524654181608652800 92776180723830965970267334164482 cert145 = true := by
  decide +kernel
/-- The coverage subtree at node 123; `checked123` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert123 : Certificate 113 1467 753 := .split ⟨16, of_decide_eq_true rfl⟩ cert124 cert145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked123 : Certificate.checkMask projection candidates clauses 7789396026356875524654181608587264 92776180723830965970267334164482 cert123 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7789396026356875524654181608587264 92776180723830965970267334164482 7789396026356875524654181608652800 92776180723830965970267334230018 ⟨16, of_decide_eq_true rfl⟩ cert124 cert145 (by decide +kernel) checked124 checked145
/-- The coverage subtree at node 146; `checked146` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert146 : Certificate 113 1467 753 := (.reject ⟨367, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked146 : Certificate.checkMask projection candidates clauses 7789396026358056116274899019890688 92776180722650374349549922861058 cert146 = true := by
  decide +kernel
/-- The coverage subtree at node 122; `checked122` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert122 : Certificate 113 1467 753 := .split ⟨70, of_decide_eq_true rfl⟩ cert123 cert146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked122 : Certificate.checkMask projection candidates clauses 7789396026356875524654181608587264 92776180722650374349549922861058 cert122 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7789396026356875524654181608587264 92776180722650374349549922861058 7789396026358056116274899019890688 92776180723830965970267334164482 ⟨70, of_decide_eq_true rfl⟩ cert123 cert146 (by decide +kernel) checked123 checked146
/-- The coverage subtree at node 147; `checked147` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert147 : Certificate 113 1467 753 := (.reject ⟨297, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked147 : Certificate.checkMask projection candidates clauses 7789396026356875812884557760299008 92776180722650086119173771149314 cert147 = true := by
  decide +kernel
/-- The coverage subtree at node 121; `checked121` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert121 : Certificate 113 1467 753 := .split ⟨58, of_decide_eq_true rfl⟩ cert122 cert147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked121 : Certificate.checkMask projection candidates clauses 7789396026356875524654181608587264 92776180722650086119173771149314 cert121 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7789396026356875524654181608587264 92776180722650086119173771149314 7789396026356875812884557760299008 92776180722650374349549922861058 ⟨58, of_decide_eq_true rfl⟩ cert122 cert147 (by decide +kernel) checked122 checked147
/-- The coverage subtree at node 148; `checked148` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert148 : Certificate 113 1467 753 := (.reject ⟨94, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked148 : Certificate.checkMask projection candidates clauses 7789396026356875524654181608718336 92776180722650086119173771018242 cert148 = true := by
  decide +kernel
/-- The coverage subtree at node 120; `checked120` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert120 : Certificate 113 1467 753 := .split ⟨17, of_decide_eq_true rfl⟩ cert121 cert148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked120 : Certificate.checkMask projection candidates clauses 7789396026356875524654181608587264 92776180722650086119173771018242 cert120 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7789396026356875524654181608587264 92776180722650086119173771018242 7789396026356875524654181608718336 92776180722650086119173771149314 ⟨17, of_decide_eq_true rfl⟩ cert121 cert148 (by decide +kernel) checked121 checked148
/-- The coverage subtree at node 118; `checked118` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert118 : Certificate 113 1467 753 := .split ⟨98, of_decide_eq_true rfl⟩ cert119 cert120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked118 : Certificate.checkMask projection candidates clauses 7789079113706818467303807432785920 92776180722650086119173771018242 cert118 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7789079113706818467303807432785920 92776180722650086119173771018242 7789396026356875524654181608587264 93093093372707143469547946819586 ⟨98, of_decide_eq_true rfl⟩ cert119 cert120 (by decide +kernel) checked119 checked120
/-- The coverage subtree at node 116; `checked116` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert116 : Certificate 113 1467 753 := .split ⟨79, of_decide_eq_true rfl⟩ cert117 cert118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked116 : Certificate.checkMask projection candidates clauses 7789079113102355557496492845432832 92776180722650086119173771018242 cert116 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7789079113102355557496492845432832 92776180722650086119173771018242 7789079113706818467303807432785920 92776181327112995926488358371330 ⟨79, of_decide_eq_true rfl⟩ cert117 cert118 (by decide +kernel) checked117 checked118
/-- The coverage subtree at node 149; `checked149` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert149 : Certificate 113 1467 753 := (.reject ⟨225, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked149 : Certificate.checkMask projection candidates clauses 7789079113102355557497592357060608 92776180722650086118074259390466 cert149 = true := by
  decide +kernel
/-- The coverage subtree at node 115; `checked115` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert115 : Certificate 113 1467 753 := .split ⟨40, of_decide_eq_true rfl⟩ cert116 cert149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked115 : Certificate.checkMask projection candidates clauses 7789079113102355557496492845432832 92776180722650086118074259390466 cert115 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7789079113102355557496492845432832 92776180722650086118074259390466 7789079113102355557497592357060608 92776180722650086119173771018242 ⟨40, of_decide_eq_true rfl⟩ cert116 cert149 (by decide +kernel) checked116 checked149
/-- The coverage subtree at node 150; `checked150` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert150 : Certificate 113 1467 753 := (.reject ⟨5, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked150 : Certificate.checkMask projection candidates clauses 7789079113102355557496492845432834 92776180722650086118074259390464 cert150 = true := by
  decide +kernel
/-- The coverage subtree at node 114; `checked114` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert114 : Certificate 113 1467 753 := .split ⟨1, of_decide_eq_true rfl⟩ cert115 cert150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked114 : Certificate.checkMask projection candidates clauses 7789079113102355557496492845432832 92776180722650086118074259390464 cert114 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7789079113102355557496492845432832 92776180722650086118074259390464 7789079113102355557496492845432834 92776180722650086118074259390466 ⟨1, of_decide_eq_true rfl⟩ cert115 cert150 (by decide +kernel) checked115 checked150
/-- The coverage subtree at node 20; `checked20` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert20 : Certificate 113 1467 753 := .split ⟨99, of_decide_eq_true rfl⟩ cert21 cert114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked20 : Certificate.checkMask projection candidates clauses 7788445287802241442795744493830144 92776180722650086118074259390464 cert20 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7788445287802241442795744493830144 92776180722650086118074259390464 7789079113102355557496492845432832 93410006022764200818822610993152 ⟨99, of_decide_eq_true rfl⟩ cert21 cert114 (by decide +kernel) checked21 checked114
/-- The coverage subtree at node 18; `checked18` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert18 : Certificate 113 1467 753 := .split ⟨112, of_decide_eq_true rfl⟩ cert19 cert20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked18 : Certificate.checkMask projection candidates clauses 2596148429267413814265248164610048 92776180722650086118074259390464 cert18 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2596148429267413814265248164610048 92776180722650086118074259390464 7788445287802241442795744493830144 5285073039257477714648570588610560 ⟨112, of_decide_eq_true rfl⟩ cert19 cert20 (by decide +kernel) checked19 checked20
/-- The coverage subtree at node 16; `checked16` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert16 : Certificate 113 1467 753 := .split ⟨111, of_decide_eq_true rfl⟩ cert17 cert18
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked16 : Certificate.checkMask projection candidates clauses 0 92776180722650086118074259390464 cert16 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 92776180722650086118074259390464 2596148429267413814265248164610048 2688924609990063900383322424000512 ⟨111, of_decide_eq_true rfl⟩ cert17 cert18 (by decide +kernel) checked17 checked18
/-- The coverage subtree at node 151; `checked151` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert151 : Certificate 113 1467 753 := (.reject ⟨497, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked151 : Certificate.checkMask projection candidates clauses 79228162514264337593543950336 92696952560135821780480715440128 cert151 = true := by
  decide +kernel
/-- The coverage subtree at node 15; `checked15` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert15 : Certificate 113 1467 753 := .split ⟨96, of_decide_eq_true rfl⟩ cert16 cert151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked15 : Certificate.checkMask projection candidates clauses 0 92696952560135821780480715440128 cert15 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 92696952560135821780480715440128 79228162514264337593543950336 92776180722650086118074259390464 ⟨96, of_decide_eq_true rfl⟩ cert16 cert151 (by decide +kernel) checked16 checked151
/-- The coverage subtree at node 152; `checked152` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert152 : Certificate 113 1467 753 := (.reject ⟨248, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked152 : Certificate.checkMask projection candidates clauses 70368744177664 92696952560135821710111971262464 cert152 = true := by
  decide +kernel
/-- The coverage subtree at node 14; `checked14` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert14 : Certificate 113 1467 753 := .split ⟨46, of_decide_eq_true rfl⟩ cert15 cert152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked14 : Certificate.checkMask projection candidates clauses 0 92696952560135821710111971262464 cert14 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 92696952560135821710111971262464 70368744177664 92696952560135821780480715440128 ⟨46, of_decide_eq_true rfl⟩ cert15 cert152 (by decide +kernel) checked15 checked152
/-- The coverage subtree at node 153; `checked153` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert153 : Certificate 113 1467 753 := (.reject ⟨547, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked153 : Certificate.checkMask projection candidates clauses 81129638414606681695789005144064 11567314145529140014322966118400 cert153 = true := by
  decide +kernel
/-- The coverage subtree at node 13; `checked13` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert13 : Certificate 113 1467 753 := .split ⟨106, of_decide_eq_true rfl⟩ cert14 cert153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked13 : Certificate.checkMask projection candidates clauses 0 11567314145529140014322966118400 cert13 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 11567314145529140014322966118400 81129638414606681695789005144064 92696952560135821710111971262464 ⟨106, of_decide_eq_true rfl⟩ cert14 cert153 (by decide +kernel) checked14 checked153
/-- The coverage subtree at node 154; `checked154` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert154 : Certificate 113 1467 753 := (.reject ⟨531, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked154 : Certificate.checkMask projection candidates clauses 10141204801825835211973625643008 1426109343703304802349340475392 cert154 = true := by
  decide +kernel
/-- The coverage subtree at node 12; `checked12` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert12 : Certificate 113 1467 753 := .split ⟨103, of_decide_eq_true rfl⟩ cert13 cert154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked12 : Certificate.checkMask projection candidates clauses 0 1426109343703304802349340475392 cert12 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1426109343703304802349340475392 10141204801825835211973625643008 11567314145529140014322966118400 ⟨103, of_decide_eq_true rfl⟩ cert13 cert154 (by decide +kernel) checked13 checked154
/-- The coverage subtree at node 155; `checked155` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert155 : Certificate 113 1467 753 := (.reject ⟨500, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked155 : Certificate.checkMask projection candidates clauses 158456325028528675187087900672 1267653018674776127162252574720 cert155 = true := by
  decide +kernel
/-- The coverage subtree at node 11; `checked11` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert11 : Certificate 113 1467 753 := .split ⟨97, of_decide_eq_true rfl⟩ cert12 cert155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked11 : Certificate.checkMask projection candidates clauses 0 1267653018674776127162252574720 cert11 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1267653018674776127162252574720 158456325028528675187087900672 1426109343703304802349340475392 ⟨97, of_decide_eq_true rfl⟩ cert12 cert155 (by decide +kernel) checked12 checked155
/-- The coverage subtree at node 156; `checked156` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert156 : Certificate 113 1467 753 := (.reject ⟨413, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked156 : Certificate.checkMask projection candidates clauses 2417851639229258349412352 1267650600823136897903903162368 cert156 = true := by
  decide +kernel
/-- The coverage subtree at node 10; `checked10` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert10 : Certificate 113 1467 753 := .split ⟨81, of_decide_eq_true rfl⟩ cert11 cert156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked10 : Certificate.checkMask projection candidates clauses 0 1267650600823136897903903162368 cert10 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1267650600823136897903903162368 2417851639229258349412352 1267653018674776127162252574720 ⟨81, of_decide_eq_true rfl⟩ cert11 cert156 (by decide +kernel) checked11 checked156
/-- The coverage subtree at node 157; `checked157` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert157 : Certificate 113 1467 753 := (.reject ⟨169, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked157 : Certificate.checkMask projection candidates clauses 4294967296 1267650600823136897899608195072 cert157 = true := by
  decide +kernel
/-- The coverage subtree at node 9; `checked9` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert9 : Certificate 113 1467 753 := .split ⟨32, of_decide_eq_true rfl⟩ cert10 cert157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked9 : Certificate.checkMask projection candidates clauses 0 1267650600823136897899608195072 cert9 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1267650600823136897899608195072 4294967296 1267650600823136897903903162368 ⟨32, of_decide_eq_true rfl⟩ cert10 cert157 (by decide +kernel) checked10 checked157
/-- The coverage subtree at node 158; `checked158` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert158 : Certificate 113 1467 753 := (.reject ⟨87, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked158 : Certificate.checkMask projection candidates clauses 32768 1267650600823136897899608162304 cert158 = true := by
  decide +kernel
/-- The coverage subtree at node 8; `checked8` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert8 : Certificate 113 1467 753 := .split ⟨15, of_decide_eq_true rfl⟩ cert9 cert158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked8 : Certificate.checkMask projection candidates clauses 0 1267650600823136897899608162304 cert8 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1267650600823136897899608162304 32768 1267650600823136897899608195072 ⟨15, of_decide_eq_true rfl⟩ cert9 cert158 (by decide +kernel) checked9 checked158
/-- The coverage subtree at node 159; `checked159` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert159 : Certificate 113 1467 753 := (.reject ⟨349, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked159 : Certificate.checkMask projection candidates clauses 590295810358705651712 1267650600232841087540902510592 cert159 = true := by
  decide +kernel
/-- The coverage subtree at node 7; `checked7` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert7 : Certificate 113 1467 753 := .split ⟨69, of_decide_eq_true rfl⟩ cert8 cert159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked7 : Certificate.checkMask projection candidates clauses 0 1267650600232841087540902510592 cert7 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1267650600232841087540902510592 590295810358705651712 1267650600823136897899608162304 ⟨69, of_decide_eq_true rfl⟩ cert8 cert159 (by decide +kernel) checked8 checked159
/-- The coverage subtree at node 160; `checked160` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert160 : Certificate 113 1467 753 := (.reject ⟨84, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked160 : Certificate.checkMask projection candidates clauses 16384 1267650600232841087540902494208 cert160 = true := by
  decide +kernel
/-- The coverage subtree at node 6; `checked6` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert6 : Certificate 113 1467 753 := .split ⟨14, of_decide_eq_true rfl⟩ cert7 cert160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked6 : Certificate.checkMask projection candidates clauses 0 1267650600232841087540902494208 cert6 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1267650600232841087540902494208 16384 1267650600232841087540902510592 ⟨14, of_decide_eq_true rfl⟩ cert7 cert160 (by decide +kernel) checked7 checked160
/-- The coverage subtree at node 161; `checked161` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert161 : Certificate 113 1467 753 := (.reject ⟨321, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked161 : Certificate.checkMask projection candidates clauses 4611686018427387904 1267650600228229401522475106304 cert161 = true := by
  decide +kernel
/-- The coverage subtree at node 5; `checked5` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert5 : Certificate 113 1467 753 := .split ⟨62, of_decide_eq_true rfl⟩ cert6 cert161
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked5 : Certificate.checkMask projection candidates clauses 0 1267650600228229401522475106304 cert5 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1267650600228229401522475106304 4611686018427387904 1267650600232841087540902494208 ⟨62, of_decide_eq_true rfl⟩ cert6 cert161 (by decide +kernel) checked6 checked161
/-- The coverage subtree at node 162; `checked162` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert162 : Certificate 113 1467 753 := (.reject ⟨201, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked162 : Certificate.checkMask projection candidates clauses 17179869184 1267650600228229401505295237120 cert162 = true := by
  decide +kernel
/-- The coverage subtree at node 4; `checked4` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert4 : Certificate 113 1467 753 := .split ⟨34, of_decide_eq_true rfl⟩ cert5 cert162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked4 : Certificate.checkMask projection candidates clauses 0 1267650600228229401505295237120 cert4 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1267650600228229401505295237120 17179869184 1267650600228229401522475106304 ⟨34, of_decide_eq_true rfl⟩ cert5 cert162 (by decide +kernel) checked5 checked162
/-- The coverage subtree at node 163; `checked163` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert163 : Certificate 113 1467 753 := (.reject ⟨194, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked163 : Certificate.checkMask projection candidates clauses 8589934592 1267650600228229401496705302528 cert163 = true := by
  decide +kernel
/-- The coverage subtree at node 3; `checked3` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert3 : Certificate 113 1467 753 := .split ⟨33, of_decide_eq_true rfl⟩ cert4 cert163
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked3 : Certificate.checkMask projection candidates clauses 0 1267650600228229401496705302528 cert3 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1267650600228229401496705302528 8589934592 1267650600228229401505295237120 ⟨33, of_decide_eq_true rfl⟩ cert4 cert163 (by decide +kernel) checked4 checked163
/-- The coverage subtree at node 164; `checked164` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert164 : Certificate 113 1467 753 := (.reject ⟨129, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked164 : Certificate.checkMask projection candidates clauses 2097152 1267650600228229401496703205376 cert164 = true := by
  decide +kernel
/-- The coverage subtree at node 2; `checked2` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert2 : Certificate 113 1467 753 := .split ⟨21, of_decide_eq_true rfl⟩ cert3 cert164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked2 : Certificate.checkMask projection candidates clauses 0 1267650600228229401496703205376 cert2 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 1267650600228229401496703205376 2097152 1267650600228229401496705302528 ⟨21, of_decide_eq_true rfl⟩ cert3 cert164 (by decide +kernel) checked3 checked164
/-- The coverage subtree at node 166; `checked166` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert166 : Certificate 113 1467 753 := (.reject ⟨516, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked166 : Certificate.checkMask projection candidates clauses 1267650600228229401496703205376 576460752303423488 cert166 = true := by
  decide +kernel
/-- The coverage subtree at node 168; `checked168` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert168 : Certificate 113 1467 753 := (.reject ⟨301, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked168 : Certificate.checkMask projection candidates clauses 1267650600228805862249006628864 40564819207303340847894502572032 cert168 = true := by
  decide +kernel
/-- The coverage subtree at node 170; `checked170` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert170 : Certificate 113 1467 753 := (.reject ⟨517, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked170 : Certificate.checkMask projection candidates clauses 41832469807532146710143509200896 633825300114114700748351602688 cert170 = true := by
  decide +kernel
/-- The coverage subtree at node 172; `checked172` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert172 : Certificate 113 1467 753 := (.reject ⟨511, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked172 : Certificate.checkMask projection candidates clauses 42466295107646261410891860803584 604462909807314587353088 cert172 = true := by
  decide +kernel
/-- The coverage subtree at node 174; `checked174` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert174 : Certificate 113 1467 753 := (.reject ⟨512, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked174 : Certificate.checkMask projection candidates clauses 42466295712109171218206448156672 316912650057057350374175801344 cert174 = true := by
  decide +kernel
/-- The coverage subtree at node 187; `checked187` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert187 : Certificate 113 1467 753 := (.reject ⟨664, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked187 : Certificate.checkMask projection candidates clauses 42783208362166228568580623958016 2616589295196094450214671642288128 cert187 = true := by
  decide +kernel
/-- The coverage subtree at node 189; `checked189` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert189 : Certificate 113 1467 753 := (.reject ⟨515, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked189 : Certificate.checkMask projection candidates clauses 2638931637629580042833828788568064 20440865928680636090160966033408 cert189 = true := by
  decide +kernel
/-- The coverage subtree at node 191; `checked191` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert191 : Certificate 113 1467 753 := (.reject ⟨712, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked191 : Certificate.checkMask projection candidates clauses 2638931637629580042974566276923392 5212737724463508264479919806898176 cert191 = true := by
  decide +kernel
/-- The coverage subtree at node 198; `checked198` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert198 : Certificate 113 1467 753 := (.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨967, of_decide_eq_true rfl⟩)
(.accept ⟨1017, of_decide_eq_true rfl⟩))
(.reject ⟨497, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨248, of_decide_eq_true rfl⟩)
(.accept ⟨1117, of_decide_eq_true rfl⟩)))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨968, of_decide_eq_true rfl⟩)
(.accept ⟨1018, of_decide_eq_true rfl⟩))
(.reject ⟨497, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨248, of_decide_eq_true rfl⟩)
(.accept ⟨1118, of_decide_eq_true rfl⟩))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨975, of_decide_eq_true rfl⟩)
(.accept ⟨1025, of_decide_eq_true rfl⟩))
(.reject ⟨497, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨248, of_decide_eq_true rfl⟩)
(.accept ⟨1129, of_decide_eq_true rfl⟩)))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨976, of_decide_eq_true rfl⟩)
(.accept ⟨1026, of_decide_eq_true rfl⟩))
(.reject ⟨497, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨248, of_decide_eq_true rfl⟩)
(.accept ⟨1130, of_decide_eq_true rfl⟩))))
(.reject ⟨251, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨324, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨979, of_decide_eq_true rfl⟩)
(.accept ⟨1029, of_decide_eq_true rfl⟩))
(.reject ⟨497, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨248, of_decide_eq_true rfl⟩)
(.accept ⟨1133, of_decide_eq_true rfl⟩)))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨980, of_decide_eq_true rfl⟩)
(.accept ⟨1030, of_decide_eq_true rfl⟩))
(.reject ⟨497, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨248, of_decide_eq_true rfl⟩)
(.accept ⟨1134, of_decide_eq_true rfl⟩))))
(.reject ⟨325, of_decide_eq_true rfl⟩))))
(.reject ⟨331, of_decide_eq_true rfl⟩)))
(.reject ⟨387, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.reject ⟨150, of_decide_eq_true rfl⟩))
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨969, of_decide_eq_true rfl⟩)
(.accept ⟨977, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1019, of_decide_eq_true rfl⟩)
(.accept ⟨1027, of_decide_eq_true rfl⟩)))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨149, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨970, of_decide_eq_true rfl⟩)
(.accept ⟨978, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1020, of_decide_eq_true rfl⟩)
(.accept ⟨1028, of_decide_eq_true rfl⟩))))
(.reject ⟨497, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨248, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1119, of_decide_eq_true rfl⟩)
(.accept ⟨1131, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨149, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1120, of_decide_eq_true rfl⟩)
(.accept ⟨1132, of_decide_eq_true rfl⟩)))
(.reject ⟨383, of_decide_eq_true rfl⟩))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨214, of_decide_eq_true rfl⟩)))
(.reject ⟨220, of_decide_eq_true rfl⟩))
(.reject ⟨532, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨522, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨524, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨971, of_decide_eq_true rfl⟩)
(.accept ⟨1021, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨149, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨972, of_decide_eq_true rfl⟩)
(.accept ⟨1022, of_decide_eq_true rfl⟩)))
(.reject ⟨220, of_decide_eq_true rfl⟩))
(.reject ⟨530, of_decide_eq_true rfl⟩))
(.reject ⟨497, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨248, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1121, of_decide_eq_true rfl⟩)
(.accept ⟨1125, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨149, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1122, of_decide_eq_true rfl⟩)
(.accept ⟨1126, of_decide_eq_true rfl⟩))))))
(.reject ⟨213, of_decide_eq_true rfl⟩))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.reject ⟨332, of_decide_eq_true rfl⟩)))
(.reject ⟨493, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.reject ⟨398, of_decide_eq_true rfl⟩))
(.reject ⟨240, of_decide_eq_true rfl⟩))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨23, of_decide_eq_true rfl⟩))
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨981, of_decide_eq_true rfl⟩)
(.accept ⟨997, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1031, of_decide_eq_true rfl⟩)
(.accept ⟨1047, of_decide_eq_true rfl⟩))))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨983, of_decide_eq_true rfl⟩)
(.accept ⟨999, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1033, of_decide_eq_true rfl⟩)
(.accept ⟨1049, of_decide_eq_true rfl⟩))))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨982, of_decide_eq_true rfl⟩)
(.accept ⟨998, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1032, of_decide_eq_true rfl⟩)
(.accept ⟨1048, of_decide_eq_true rfl⟩))))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨984, of_decide_eq_true rfl⟩)
(.accept ⟨1000, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1034, of_decide_eq_true rfl⟩)
(.accept ⟨1050, of_decide_eq_true rfl⟩)))))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨985, of_decide_eq_true rfl⟩)
(.accept ⟨1001, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1035, of_decide_eq_true rfl⟩)
(.accept ⟨1051, of_decide_eq_true rfl⟩)))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨986, of_decide_eq_true rfl⟩)
(.accept ⟨1002, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1036, of_decide_eq_true rfl⟩)
(.accept ⟨1052, of_decide_eq_true rfl⟩))))
(.reject ⟨387, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.reject ⟨150, of_decide_eq_true rfl⟩))
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨987, of_decide_eq_true rfl⟩)
(.accept ⟨1003, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1037, of_decide_eq_true rfl⟩)
(.accept ⟨1053, of_decide_eq_true rfl⟩)))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨149, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨988, of_decide_eq_true rfl⟩)
(.accept ⟨1004, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1038, of_decide_eq_true rfl⟩)
(.accept ⟨1054, of_decide_eq_true rfl⟩)))))))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨108, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨252, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1005, of_decide_eq_true rfl⟩)
(.accept ⟨1009, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1055, of_decide_eq_true rfl⟩)
(.accept ⟨1059, of_decide_eq_true rfl⟩)))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1007, of_decide_eq_true rfl⟩)
(.accept ⟨1011, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1057, of_decide_eq_true rfl⟩)
(.accept ⟨1061, of_decide_eq_true rfl⟩)))))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1006, of_decide_eq_true rfl⟩)
(.accept ⟨1010, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1056, of_decide_eq_true rfl⟩)
(.accept ⟨1060, of_decide_eq_true rfl⟩)))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1008, of_decide_eq_true rfl⟩)
(.accept ⟨1012, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1058, of_decide_eq_true rfl⟩)
(.accept ⟨1062, of_decide_eq_true rfl⟩))))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨1013, of_decide_eq_true rfl⟩)
(.accept ⟨1063, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨1015, of_decide_eq_true rfl⟩)
(.accept ⟨1065, of_decide_eq_true rfl⟩))))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨1014, of_decide_eq_true rfl⟩)
(.accept ⟨1064, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨1016, of_decide_eq_true rfl⟩)
(.accept ⟨1066, of_decide_eq_true rfl⟩))))))))
(.reject ⟨387, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.reject ⟨529, of_decide_eq_true rfl⟩))
(.reject ⟨134, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))))
(.reject ⟨497, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨248, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1135, of_decide_eq_true rfl⟩)
(.accept ⟨1143, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1137, of_decide_eq_true rfl⟩)
(.accept ⟨1145, of_decide_eq_true rfl⟩)))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1136, of_decide_eq_true rfl⟩)
(.accept ⟨1144, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1138, of_decide_eq_true rfl⟩)
(.accept ⟨1146, of_decide_eq_true rfl⟩))))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨108, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨252, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1147, of_decide_eq_true rfl⟩)
(.accept ⟨1149, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1148, of_decide_eq_true rfl⟩)
(.accept ⟨1150, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨1151, of_decide_eq_true rfl⟩)
(.accept ⟨1152, of_decide_eq_true rfl⟩))))))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.reject ⟨529, of_decide_eq_true rfl⟩))))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.reject ⟨492, of_decide_eq_true rfl⟩))
(.reject ⟨383, of_decide_eq_true rfl⟩))))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨117, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨989, of_decide_eq_true rfl⟩)
(.accept ⟨1039, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨990, of_decide_eq_true rfl⟩)
(.accept ⟨1040, of_decide_eq_true rfl⟩)))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨991, of_decide_eq_true rfl⟩)
(.accept ⟨1041, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨149, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨992, of_decide_eq_true rfl⟩)
(.accept ⟨1042, of_decide_eq_true rfl⟩)))))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨993, of_decide_eq_true rfl⟩)
(.accept ⟨1043, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨994, of_decide_eq_true rfl⟩)
(.accept ⟨1044, of_decide_eq_true rfl⟩)))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨995, of_decide_eq_true rfl⟩)
(.accept ⟨1045, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨149, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨996, of_decide_eq_true rfl⟩)
(.accept ⟨1046, of_decide_eq_true rfl⟩)))))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨36, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩))))
(.reject ⟨497, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨248, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨1139, of_decide_eq_true rfl⟩)
(.accept ⟨1140, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨1141, of_decide_eq_true rfl⟩)
(.accept ⟨1142, of_decide_eq_true rfl⟩))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨36, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩))))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨98, of_decide_eq_true rfl⟩))
(.reject ⟨492, of_decide_eq_true rfl⟩))
(.reject ⟨383, of_decide_eq_true rfl⟩))))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨252, of_decide_eq_true rfl⟩))
(.reject ⟨251, of_decide_eq_true rfl⟩)))
(.reject ⟨34, of_decide_eq_true rfl⟩))))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨22, of_decide_eq_true rfl⟩)))
(.reject ⟨532, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨118, of_decide_eq_true rfl⟩))
(.reject ⟨116, of_decide_eq_true rfl⟩))
(.reject ⟨103, of_decide_eq_true rfl⟩)))
(.reject ⟨552, of_decide_eq_true rfl⟩))
(.reject ⟨489, of_decide_eq_true rfl⟩))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨412, of_decide_eq_true rfl⟩))
(.reject ⟨402, of_decide_eq_true rfl⟩))
(.reject ⟨396, of_decide_eq_true rfl⟩))
(.reject ⟨319, of_decide_eq_true rfl⟩))
(.reject ⟨265, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.reject ⟨367, of_decide_eq_true rfl⟩))
(.reject ⟨87, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked198 : Certificate.checkMask projection candidates clauses 7831228496164407671505062606143488 20440890107197028242286144675846 cert198 = true := by
  decide +kernel
/-- The coverage subtree at node 200; `checked200` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert200 : Certificate 113 1467 753 := (.reject ⟨417, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked200 : Certificate.checkMask projection candidates clauses 7831228501000110949963579304968192 20441040013998660456303808241670 cert200 = true := by
  decide +kernel
/-- The coverage subtree at node 202; `checked202` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert202 : Certificate 113 1467 753 := (.reject ⟨507, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked202 : Certificate.checkMask projection candidates clauses 7831228655742615860636113667358720 101570523686100431479558450995206 cert202 = true := by
  decide +kernel
/-- The coverage subtree at node 212; `checked212` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert212 : Certificate 113 1467 753 := (.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨1067, of_decide_eq_true rfl⟩)
(.accept ⟨1153, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨1068, of_decide_eq_true rfl⟩)
(.accept ⟨1154, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨1075, of_decide_eq_true rfl⟩)
(.accept ⟨1165, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨1076, of_decide_eq_true rfl⟩)
(.accept ⟨1166, of_decide_eq_true rfl⟩)))
(.reject ⟨251, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨324, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨1079, of_decide_eq_true rfl⟩)
(.accept ⟨1169, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨1080, of_decide_eq_true rfl⟩)
(.accept ⟨1170, of_decide_eq_true rfl⟩)))
(.reject ⟨325, of_decide_eq_true rfl⟩))))
(.reject ⟨331, of_decide_eq_true rfl⟩))))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1069, of_decide_eq_true rfl⟩)
(.accept ⟨1077, of_decide_eq_true rfl⟩))
(.reject ⟨497, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1155, of_decide_eq_true rfl⟩)
(.accept ⟨1167, of_decide_eq_true rfl⟩)))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1070, of_decide_eq_true rfl⟩)
(.accept ⟨1078, of_decide_eq_true rfl⟩))
(.reject ⟨497, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1156, of_decide_eq_true rfl⟩)
(.accept ⟨1168, of_decide_eq_true rfl⟩))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨214, of_decide_eq_true rfl⟩)))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨428, of_decide_eq_true rfl⟩))
(.reject ⟨412, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨1189, of_decide_eq_true rfl⟩)
(.accept ⟨1190, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨1205, of_decide_eq_true rfl⟩)
(.accept ⟨1206, of_decide_eq_true rfl⟩))
(.reject ⟨251, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨324, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨1209, of_decide_eq_true rfl⟩)
(.accept ⟨1210, of_decide_eq_true rfl⟩))
(.reject ⟨325, of_decide_eq_true rfl⟩)))))
(.reject ⟨222, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1191, of_decide_eq_true rfl⟩)
(.accept ⟨1207, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1192, of_decide_eq_true rfl⟩)
(.accept ⟨1208, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨214, of_decide_eq_true rfl⟩)))))
(.reject ⟨532, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨522, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨524, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨1071, of_decide_eq_true rfl⟩)
(.accept ⟨1072, of_decide_eq_true rfl⟩))
(.reject ⟨530, of_decide_eq_true rfl⟩))
(.reject ⟨497, of_decide_eq_true rfl⟩))
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1157, of_decide_eq_true rfl⟩)
(.accept ⟨1161, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1158, of_decide_eq_true rfl⟩)
(.accept ⟨1162, of_decide_eq_true rfl⟩))))
(.reject ⟨412, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1193, of_decide_eq_true rfl⟩)
(.accept ⟨1197, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1194, of_decide_eq_true rfl⟩)
(.accept ⟨1198, of_decide_eq_true rfl⟩))))))
(.reject ⟨213, of_decide_eq_true rfl⟩))))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨520, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.reject ⟨332, of_decide_eq_true rfl⟩)))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨426, of_decide_eq_true rfl⟩))
(.reject ⟨424, of_decide_eq_true rfl⟩))
(.reject ⟨418, of_decide_eq_true rfl⟩))
(.reject ⟨402, of_decide_eq_true rfl⟩))
(.reject ⟨394, of_decide_eq_true rfl⟩))
(.reject ⟨87, of_decide_eq_true rfl⟩))
(.reject ⟨343, of_decide_eq_true rfl⟩))
(.reject ⟨319, of_decide_eq_true rfl⟩))
(.reject ⟨144, of_decide_eq_true rfl⟩))
(.reject ⟨261, of_decide_eq_true rfl⟩))
(.reject ⟨265, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨367, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1229, of_decide_eq_true rfl⟩)
(.accept ⟨1301, of_decide_eq_true rfl⟩))
(.reject ⟨366, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1230, of_decide_eq_true rfl⟩)
(.accept ⟨1302, of_decide_eq_true rfl⟩))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1255, of_decide_eq_true rfl⟩)
(.accept ⟨1327, of_decide_eq_true rfl⟩))
(.reject ⟨366, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1256, of_decide_eq_true rfl⟩)
(.accept ⟨1328, of_decide_eq_true rfl⟩))))
(.reject ⟨251, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨324, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1263, of_decide_eq_true rfl⟩)
(.accept ⟨1335, of_decide_eq_true rfl⟩))
(.reject ⟨366, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1264, of_decide_eq_true rfl⟩)
(.accept ⟨1336, of_decide_eq_true rfl⟩))))
(.reject ⟨325, of_decide_eq_true rfl⟩)))))
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨1373, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨1405, of_decide_eq_true rfl⟩)
(.reject ⟨251, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨324, of_decide_eq_true rfl⟩)
(.accept ⟨1413, of_decide_eq_true rfl⟩))))))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨222, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1233, of_decide_eq_true rfl⟩)
(.accept ⟨1259, of_decide_eq_true rfl⟩))
(.reject ⟨319, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1305, of_decide_eq_true rfl⟩)
(.accept ⟨1331, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨366, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1234, of_decide_eq_true rfl⟩)
(.accept ⟨1260, of_decide_eq_true rfl⟩))
(.reject ⟨319, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1306, of_decide_eq_true rfl⟩)
(.accept ⟨1332, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))))
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1379, of_decide_eq_true rfl⟩)
(.accept ⟨1409, of_decide_eq_true rfl⟩))))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨214, of_decide_eq_true rfl⟩)))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨419, of_decide_eq_true rfl⟩))
(.reject ⟨261, of_decide_eq_true rfl⟩))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨245, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1231, of_decide_eq_true rfl⟩)
(.accept ⟨1303, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨1257, of_decide_eq_true rfl⟩)
(.reject ⟨251, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨324, of_decide_eq_true rfl⟩)
(.accept ⟨1265, of_decide_eq_true rfl⟩)))
(.reject ⟨319, of_decide_eq_true rfl⟩))
(.reject ⟨265, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨1329, of_decide_eq_true rfl⟩)
(.reject ⟨251, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨324, of_decide_eq_true rfl⟩)
(.accept ⟨1337, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨222, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1235, of_decide_eq_true rfl⟩)
(.accept ⟨1261, of_decide_eq_true rfl⟩))
(.reject ⟨319, of_decide_eq_true rfl⟩))
(.reject ⟨265, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1307, of_decide_eq_true rfl⟩)
(.accept ⟨1333, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨214, of_decide_eq_true rfl⟩)))
(.reject ⟨415, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨1374, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨1406, of_decide_eq_true rfl⟩)
(.reject ⟨251, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨324, of_decide_eq_true rfl⟩)
(.accept ⟨1414, of_decide_eq_true rfl⟩))))
(.reject ⟨222, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1380, of_decide_eq_true rfl⟩)
(.accept ⟨1410, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨214, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨407, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩)))))
(.reject ⟨153, of_decide_eq_true rfl⟩))))
(.reject ⟨426, of_decide_eq_true rfl⟩))
(.reject ⟨425, of_decide_eq_true rfl⟩))
(.reject ⟨87, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨342, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨343, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨264, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨265, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨345, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨347, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨348, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨245, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨468, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.accept ⟨1376, of_decide_eq_true rfl⟩)
(.accept ⟨1377, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.accept ⟨1382, of_decide_eq_true rfl⟩)
(.accept ⟨1383, of_decide_eq_true rfl⟩))
(.reject ⟨214, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.accept ⟨1408, of_decide_eq_true rfl⟩)
(.reject ⟨251, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨324, of_decide_eq_true rfl⟩)
(.accept ⟨1416, of_decide_eq_true rfl⟩)))
(.reject ⟨489, of_decide_eq_true rfl⟩))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨331, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨351, of_decide_eq_true rfl⟩))
(.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨86, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨20, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨88, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.accept ⟨1417, of_decide_eq_true rfl⟩))))))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨1412, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨489, of_decide_eq_true rfl⟩))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨351, of_decide_eq_true rfl⟩))
(.reject ⟨329, of_decide_eq_true rfl⟩))
(.reject ⟨214, of_decide_eq_true rfl⟩))))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨222, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨469, of_decide_eq_true rfl⟩)))
(.reject ⟨407, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩)))))
(.reject ⟨153, of_decide_eq_true rfl⟩)))
(.reject ⟨350, of_decide_eq_true rfl⟩)))))
(.reject ⟨122, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨532, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨522, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨524, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1237, of_decide_eq_true rfl⟩)
(.accept ⟨1242, of_decide_eq_true rfl⟩))
(.reject ⟨366, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1238, of_decide_eq_true rfl⟩)
(.accept ⟨1243, of_decide_eq_true rfl⟩))))
(.reject ⟨402, of_decide_eq_true rfl⟩))
(.reject ⟨319, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1309, of_decide_eq_true rfl⟩)
(.accept ⟨1314, of_decide_eq_true rfl⟩))
(.reject ⟨366, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨403, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1310, of_decide_eq_true rfl⟩)
(.accept ⟨1315, of_decide_eq_true rfl⟩))
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1385, of_decide_eq_true rfl⟩)
(.accept ⟨1390, of_decide_eq_true rfl⟩)))))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨419, of_decide_eq_true rfl⟩))
(.reject ⟨261, of_decide_eq_true rfl⟩))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨245, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1239, of_decide_eq_true rfl⟩)
(.accept ⟨1244, of_decide_eq_true rfl⟩))
(.reject ⟨402, of_decide_eq_true rfl⟩))
(.reject ⟨319, of_decide_eq_true rfl⟩))
(.reject ⟨261, of_decide_eq_true rfl⟩))
(.reject ⟨265, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1311, of_decide_eq_true rfl⟩)
(.accept ⟨1316, of_decide_eq_true rfl⟩))
(.reject ⟨415, of_decide_eq_true rfl⟩))
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1386, of_decide_eq_true rfl⟩)
(.accept ⟨1391, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨407, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩)))))
(.reject ⟨153, of_decide_eq_true rfl⟩))))
(.reject ⟨426, of_decide_eq_true rfl⟩))
(.reject ⟨425, of_decide_eq_true rfl⟩))
(.reject ⟨87, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨342, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨343, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨264, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨265, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨345, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨347, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨348, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨245, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨468, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1387, of_decide_eq_true rfl⟩)
(.accept ⟨1392, of_decide_eq_true rfl⟩))
(.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨86, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨20, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1388, of_decide_eq_true rfl⟩)
(.accept ⟨1393, of_decide_eq_true rfl⟩)))))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨222, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨469, of_decide_eq_true rfl⟩)))
(.reject ⟨407, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩)))))
(.reject ⟨153, of_decide_eq_true rfl⟩)))
(.reject ⟨350, of_decide_eq_true rfl⟩)))))
(.reject ⟨122, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨213, of_decide_eq_true rfl⟩))))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨520, of_decide_eq_true rfl⟩))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.reject ⟨332, of_decide_eq_true rfl⟩)))
(.reject ⟨137, of_decide_eq_true rfl⟩)))))
(.reject ⟨386, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked212 : Certificate.checkMask projection candidates clauses 7912358294157222542331902672502784 1318554714024236721515495463084118 cert212 = true := by
  decide +kernel
/-- The coverage subtree at node 213; `checked213` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert213 : Certificate 113 1467 753 := (.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨552, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨553, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨557, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨532, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨522, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨524, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨1201, of_decide_eq_true rfl⟩)
(.accept ⟨1202, of_decide_eq_true rfl⟩))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨426, of_decide_eq_true rfl⟩))
(.reject ⟨424, of_decide_eq_true rfl⟩))
(.reject ⟨418, of_decide_eq_true rfl⟩))
(.reject ⟨402, of_decide_eq_true rfl⟩))
(.reject ⟨394, of_decide_eq_true rfl⟩))
(.reject ⟨87, of_decide_eq_true rfl⟩))
(.reject ⟨343, of_decide_eq_true rfl⟩))
(.reject ⟨319, of_decide_eq_true rfl⟩))
(.reject ⟨144, of_decide_eq_true rfl⟩))
(.reject ⟨261, of_decide_eq_true rfl⟩))
(.reject ⟨265, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1247, of_decide_eq_true rfl⟩)
(.accept ⟨1319, of_decide_eq_true rfl⟩))
(.reject ⟨366, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1248, of_decide_eq_true rfl⟩)
(.accept ⟨1320, of_decide_eq_true rfl⟩))))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨419, of_decide_eq_true rfl⟩))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨245, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1249, of_decide_eq_true rfl⟩)
(.accept ⟨1321, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨407, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩)))))
(.reject ⟨153, of_decide_eq_true rfl⟩))))
(.reject ⟨415, of_decide_eq_true rfl⟩))
(.reject ⟨151, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.accept ⟨1395, of_decide_eq_true rfl⟩)
(.accept ⟨1396, of_decide_eq_true rfl⟩))))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨426, of_decide_eq_true rfl⟩))
(.reject ⟨425, of_decide_eq_true rfl⟩))
(.reject ⟨87, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨342, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨343, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨264, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨265, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨345, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨347, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨348, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨245, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨468, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.accept ⟨1398, of_decide_eq_true rfl⟩)
(.accept ⟨1399, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨222, of_decide_eq_true rfl⟩)))
(.reject ⟨219, of_decide_eq_true rfl⟩))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨469, of_decide_eq_true rfl⟩)))
(.reject ⟨407, of_decide_eq_true rfl⟩)))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩)))))
(.reject ⟨153, of_decide_eq_true rfl⟩)))
(.reject ⟨350, of_decide_eq_true rfl⟩)))))
(.reject ⟨122, of_decide_eq_true rfl⟩)))))))))))))))))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked213 : Certificate.checkMask projection candidates clauses 9210432508790929449464526754807808 20480499390529814382871380779094 cert213 = true := by
  decide +kernel
/-- The coverage subtree at node 211; `checked211` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert211 : Certificate 113 1467 753 := .split ⟨110, of_decide_eq_true rfl⟩ cert212 cert213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked211 : Certificate.checkMask projection candidates clauses 7912358294157222542331902672502784 20480499390529814382871380779094 cert211 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7912358294157222542331902672502784 20480499390529814382871380779094 9210432508790929449464526754807808 1318554714024236721515495463084118 ⟨110, of_decide_eq_true rfl⟩ cert212 cert213 (by decide +kernel) checked212 checked213
/-- The coverage subtree at node 214; `checked214` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert214 : Certificate 113 1467 753 := (.reject ⟨493, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked214 : Certificate.checkMask projection candidates clauses 7912397908238479674500699444477952 20440885309272682214074608803926 cert214 = true := by
  decide +kernel
/-- The coverage subtree at node 210; `checked210` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert210 : Certificate 113 1467 753 := .split ⟨95, of_decide_eq_true rfl⟩ cert211 cert214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked210 : Certificate.checkMask projection candidates clauses 7912358294157222542331902672502784 20440885309272682214074608803926 cert210 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7912358294157222542331902672502784 20440885309272682214074608803926 7912397908238479674500699444477952 20480499390529814382871380779094 ⟨95, of_decide_eq_true rfl⟩ cert211 cert214 (by decide +kernel) checked211 checked214
/-- The coverage subtree at node 215; `checked215` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert215 : Certificate 113 1467 753 := (.reject ⟨125, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked215 : Certificate.checkMask projection candidates clauses 7912358294157222542331902673551360 20440885309272682214074607755350 cert215 = true := by
  decide +kernel
/-- The coverage subtree at node 209; `checked209` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert209 : Certificate 113 1467 753 := .split ⟨20, of_decide_eq_true rfl⟩ cert210 cert215
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked209 : Certificate.checkMask projection candidates clauses 7912358294157222542331902672502784 20440885309272682214074607755350 cert209 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7912358294157222542331902672502784 20440885309272682214074607755350 7912358294157222542331902673551360 20440885309272682214074608803926 ⟨20, of_decide_eq_true rfl⟩ cert210 cert215 (by decide +kernel) checked210 checked215
/-- The coverage subtree at node 216; `checked216` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert216 : Certificate 113 1467 753 := (.reject ⟨16, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked216 : Certificate.checkMask projection candidates clauses 7912358294157222542331902672502800 20440885309272682214074607755334 cert216 = true := by
  decide +kernel
/-- The coverage subtree at node 208; `checked208` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert208 : Certificate 113 1467 753 := .split ⟨4, of_decide_eq_true rfl⟩ cert209 cert216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked208 : Certificate.checkMask projection candidates clauses 7912358294157222542331902672502784 20440885309272682214074607755334 cert208 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7912358294157222542331902672502784 20440885309272682214074607755334 7912358294157222542331902672502800 20440885309272682214074607755350 ⟨4, of_decide_eq_true rfl⟩ cert209 cert216 (by decide +kernel) checked209 checked216
/-- The coverage subtree at node 217; `checked217` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert217 : Certificate 113 1467 753 := (.reject ⟨398, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked217 : Certificate.checkMask projection candidates clauses 7912358294195001474194859834212352 20440885271493750351117446045766 cert217 = true := by
  decide +kernel
/-- The coverage subtree at node 207; `checked207` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert207 : Certificate 113 1467 753 := .split ⟨75, of_decide_eq_true rfl⟩ cert208 cert217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked207 : Certificate.checkMask projection candidates clauses 7912358294157222542331902672502784 20440885271493750351117446045766 cert207 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7912358294157222542331902672502784 20440885271493750351117446045766 7912358294195001474194859834212352 20440885309272682214074607755334 ⟨75, of_decide_eq_true rfl⟩ cert208 cert217 (by decide +kernel) checked208 checked217
/-- The coverage subtree at node 218; `checked218` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert218 : Certificate 113 1467 753 := (.reject ⟨240, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked218 : Certificate.checkMask projection candidates clauses 7912358294157222542336300719013888 20440885271493750346719399534662 cert218 = true := by
  decide +kernel
/-- The coverage subtree at node 206; `checked206` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert206 : Certificate 113 1467 753 := .split ⟨42, of_decide_eq_true rfl⟩ cert207 cert218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked206 : Certificate.checkMask projection candidates clauses 7912358294157222542331902672502784 20440885271493750346719399534662 cert206 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7912358294157222542331902672502784 20440885271493750346719399534662 7912358294157222542336300719013888 20440885271493750351117446045766 ⟨42, of_decide_eq_true rfl⟩ cert207 cert218 (by decide +kernel) checked207 checked218
/-- The coverage subtree at node 219; `checked219` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert219 : Certificate 113 1467 753 := (.reject ⟨183, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked219 : Certificate.checkMask projection candidates clauses 7912358294157222542894852625924096 20440885271493749783769446113350 cert219 = true := by
  decide +kernel
/-- The coverage subtree at node 205; `checked205` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert205 : Certificate 113 1467 753 := .split ⟨49, of_decide_eq_true rfl⟩ cert206 cert219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked205 : Certificate.checkMask projection candidates clauses 7912358294157222542331902672502784 20440885271493749783769446113350 cert205 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7912358294157222542331902672502784 20440885271493749783769446113350 7912358294157222542894852625924096 20440885271493750346719399534662 ⟨49, of_decide_eq_true rfl⟩ cert206 cert219 (by decide +kernel) checked206 checked219
/-- The coverage subtree at node 220; `checked220` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert220 : Certificate 113 1467 753 := (.reject ⟨23, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked220 : Certificate.checkMask projection candidates clauses 7912358294157222542331902672502848 20440885271493749783769446113286 cert220 = true := by
  decide +kernel
/-- The coverage subtree at node 204; `checked204` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert204 : Certificate 113 1467 753 := .split ⟨6, of_decide_eq_true rfl⟩ cert205 cert220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked204 : Certificate.checkMask projection candidates clauses 7912358294157222542331902672502784 20440885271493749783769446113286 cert204 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7912358294157222542331902672502784 20440885271493749783769446113286 7912358294157222542331902672502848 20440885271493749783769446113350 ⟨6, of_decide_eq_true rfl⟩ cert205 cert220 (by decide +kernel) checked205 checked220
/-- The coverage subtree at node 228; `checked228` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert228 : Certificate 113 1467 753 := (.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1081, of_decide_eq_true rfl⟩)
(.accept ⟨1097, of_decide_eq_true rfl⟩))
(.reject ⟨497, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1171, of_decide_eq_true rfl⟩)
(.accept ⟨1179, of_decide_eq_true rfl⟩)))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1082, of_decide_eq_true rfl⟩)
(.accept ⟨1098, of_decide_eq_true rfl⟩))
(.reject ⟨497, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1172, of_decide_eq_true rfl⟩)
(.accept ⟨1180, of_decide_eq_true rfl⟩)))))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1083, of_decide_eq_true rfl⟩)
(.accept ⟨1099, of_decide_eq_true rfl⟩))
(.reject ⟨497, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1173, of_decide_eq_true rfl⟩)
(.accept ⟨1181, of_decide_eq_true rfl⟩)))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1084, of_decide_eq_true rfl⟩)
(.accept ⟨1100, of_decide_eq_true rfl⟩))
(.reject ⟨497, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1174, of_decide_eq_true rfl⟩)
(.accept ⟨1182, of_decide_eq_true rfl⟩)))))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1085, of_decide_eq_true rfl⟩)
(.accept ⟨1101, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1086, of_decide_eq_true rfl⟩)
(.accept ⟨1102, of_decide_eq_true rfl⟩))))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1087, of_decide_eq_true rfl⟩)
(.accept ⟨1103, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1088, of_decide_eq_true rfl⟩)
(.accept ⟨1104, of_decide_eq_true rfl⟩))))
(.reject ⟨497, of_decide_eq_true rfl⟩)))
(.reject ⟨492, of_decide_eq_true rfl⟩)))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨108, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨252, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1105, of_decide_eq_true rfl⟩)
(.accept ⟨1109, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1107, of_decide_eq_true rfl⟩)
(.accept ⟨1111, of_decide_eq_true rfl⟩))))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1106, of_decide_eq_true rfl⟩)
(.accept ⟨1110, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1108, of_decide_eq_true rfl⟩)
(.accept ⟨1112, of_decide_eq_true rfl⟩)))))
(.reject ⟨497, of_decide_eq_true rfl⟩))
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1183, of_decide_eq_true rfl⟩)
(.accept ⟨1185, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1184, of_decide_eq_true rfl⟩)
(.accept ⟨1186, of_decide_eq_true rfl⟩)))
(.reject ⟨492, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.accept ⟨1113, of_decide_eq_true rfl⟩)
(.accept ⟨1115, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨95, of_decide_eq_true rfl⟩
(.accept ⟨1114, of_decide_eq_true rfl⟩)
(.accept ⟨1116, of_decide_eq_true rfl⟩)))
(.reject ⟨497, of_decide_eq_true rfl⟩))
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨1187, of_decide_eq_true rfl⟩)
(.accept ⟨1188, of_decide_eq_true rfl⟩))
(.reject ⟨492, of_decide_eq_true rfl⟩)))))))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.reject ⟨529, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨428, of_decide_eq_true rfl⟩))
(.reject ⟨412, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1211, of_decide_eq_true rfl⟩)
(.accept ⟨1219, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1212, of_decide_eq_true rfl⟩)
(.accept ⟨1220, of_decide_eq_true rfl⟩)))
(.reject ⟨222, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1213, of_decide_eq_true rfl⟩)
(.accept ⟨1221, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1214, of_decide_eq_true rfl⟩)
(.accept ⟨1222, of_decide_eq_true rfl⟩))))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨108, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨252, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1223, of_decide_eq_true rfl⟩)
(.accept ⟨1225, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1224, of_decide_eq_true rfl⟩)
(.accept ⟨1226, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨1227, of_decide_eq_true rfl⟩)
(.accept ⟨1228, of_decide_eq_true rfl⟩)))))
(.reject ⟨222, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.reject ⟨529, of_decide_eq_true rfl⟩))))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨491, of_decide_eq_true rfl⟩))))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨117, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨1089, of_decide_eq_true rfl⟩)
(.accept ⟨1175, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨1090, of_decide_eq_true rfl⟩)
(.accept ⟨1176, of_decide_eq_true rfl⟩)))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨1091, of_decide_eq_true rfl⟩)
(.accept ⟨1092, of_decide_eq_true rfl⟩))
(.reject ⟨497, of_decide_eq_true rfl⟩)))
(.reject ⟨492, of_decide_eq_true rfl⟩)))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨1093, of_decide_eq_true rfl⟩)
(.accept ⟨1177, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨1094, of_decide_eq_true rfl⟩)
(.accept ⟨1178, of_decide_eq_true rfl⟩)))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨494, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨1095, of_decide_eq_true rfl⟩)
(.accept ⟨1096, of_decide_eq_true rfl⟩))
(.reject ⟨497, of_decide_eq_true rfl⟩)))
(.reject ⟨492, of_decide_eq_true rfl⟩)))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨36, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩))))
(.reject ⟨412, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨1215, of_decide_eq_true rfl⟩)
(.accept ⟨1216, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨1217, of_decide_eq_true rfl⟩)
(.accept ⟨1218, of_decide_eq_true rfl⟩))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨36, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩))))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨491, of_decide_eq_true rfl⟩))))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨328, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨252, of_decide_eq_true rfl⟩))
(.reject ⟨251, of_decide_eq_true rfl⟩)))
(.reject ⟨34, of_decide_eq_true rfl⟩))))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨22, of_decide_eq_true rfl⟩)))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨426, of_decide_eq_true rfl⟩))
(.reject ⟨424, of_decide_eq_true rfl⟩))
(.reject ⟨418, of_decide_eq_true rfl⟩))
(.reject ⟨402, of_decide_eq_true rfl⟩))
(.reject ⟨394, of_decide_eq_true rfl⟩))
(.reject ⟨87, of_decide_eq_true rfl⟩))
(.reject ⟨343, of_decide_eq_true rfl⟩))
(.reject ⟨103, of_decide_eq_true rfl⟩))
(.reject ⟨319, of_decide_eq_true rfl⟩))
(.reject ⟨144, of_decide_eq_true rfl⟩))
(.reject ⟨261, of_decide_eq_true rfl⟩))
(.reject ⟨265, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked228 : Certificate.checkMask projection candidates clauses 7912358294157222542331902672764928 1331191605918108276643785888260102 cert228 = true := by
  decide +kernel
/-- The coverage subtree at node 229; `checked229` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert229 : Certificate 113 1467 753 := (.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨367, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1267, of_decide_eq_true rfl⟩)
(.accept ⟨1339, of_decide_eq_true rfl⟩))
(.reject ⟨222, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1271, of_decide_eq_true rfl⟩)
(.accept ⟨1343, of_decide_eq_true rfl⟩)))
(.reject ⟨366, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1268, of_decide_eq_true rfl⟩)
(.accept ⟨1340, of_decide_eq_true rfl⟩))
(.reject ⟨222, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1272, of_decide_eq_true rfl⟩)
(.accept ⟨1344, of_decide_eq_true rfl⟩)))))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨252, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1289, of_decide_eq_true rfl⟩)
(.accept ⟨1361, of_decide_eq_true rfl⟩))
(.reject ⟨366, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1290, of_decide_eq_true rfl⟩)
(.accept ⟨1362, of_decide_eq_true rfl⟩))))
(.reject ⟨222, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.reject ⟨529, of_decide_eq_true rfl⟩))))
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1421, of_decide_eq_true rfl⟩)
(.accept ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨252, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1449, of_decide_eq_true rfl⟩)
(.reject ⟨529, of_decide_eq_true rfl⟩))))))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨419, of_decide_eq_true rfl⟩))
(.reject ⟨261, of_decide_eq_true rfl⟩))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨245, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1269, of_decide_eq_true rfl⟩)
(.accept ⟨1273, of_decide_eq_true rfl⟩))
(.reject ⟨265, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1341, of_decide_eq_true rfl⟩)
(.accept ⟨1345, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨252, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1291, of_decide_eq_true rfl⟩)
(.accept ⟨1363, of_decide_eq_true rfl⟩))
(.reject ⟨222, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.reject ⟨529, of_decide_eq_true rfl⟩))))
(.reject ⟨415, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1422, of_decide_eq_true rfl⟩)
(.accept ⟨1428, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨252, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1450, of_decide_eq_true rfl⟩)
(.reject ⟨529, of_decide_eq_true rfl⟩))))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨407, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩)))))
(.reject ⟨153, of_decide_eq_true rfl⟩))))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨117, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1275, of_decide_eq_true rfl⟩)
(.accept ⟨1347, of_decide_eq_true rfl⟩))
(.reject ⟨366, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1276, of_decide_eq_true rfl⟩)
(.accept ⟨1348, of_decide_eq_true rfl⟩))))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1278, of_decide_eq_true rfl⟩)
(.accept ⟨1350, of_decide_eq_true rfl⟩))
(.reject ⟨366, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1279, of_decide_eq_true rfl⟩)
(.accept ⟨1351, of_decide_eq_true rfl⟩))))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨36, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩))))
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨1433, of_decide_eq_true rfl⟩)
(.accept ⟨1437, of_decide_eq_true rfl⟩))))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨419, of_decide_eq_true rfl⟩))
(.reject ⟨261, of_decide_eq_true rfl⟩))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨245, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1277, of_decide_eq_true rfl⟩)
(.accept ⟨1349, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1280, of_decide_eq_true rfl⟩)
(.accept ⟨1352, of_decide_eq_true rfl⟩))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨36, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩))))
(.reject ⟨415, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨1434, of_decide_eq_true rfl⟩)
(.accept ⟨1438, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨407, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩)))))
(.reject ⟨153, of_decide_eq_true rfl⟩))))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨478, of_decide_eq_true rfl⟩))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨328, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩)))))
(.reject ⟨30, of_decide_eq_true rfl⟩))
(.reject ⟨22, of_decide_eq_true rfl⟩)))
(.reject ⟨426, of_decide_eq_true rfl⟩))
(.reject ⟨425, of_decide_eq_true rfl⟩))
(.reject ⟨87, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨342, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨343, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨264, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨265, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨345, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨347, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨348, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨245, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨468, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1424, of_decide_eq_true rfl⟩)
(.accept ⟨1430, of_decide_eq_true rfl⟩))
(.reject ⟨489, of_decide_eq_true rfl⟩))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨351, of_decide_eq_true rfl⟩))
(.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨86, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨20, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1425, of_decide_eq_true rfl⟩)
(.accept ⟨1431, of_decide_eq_true rfl⟩)))))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨252, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.accept ⟨1452, of_decide_eq_true rfl⟩)
(.accept ⟨1453, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.reject ⟨529, of_decide_eq_true rfl⟩))))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨117, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.accept ⟨1435, of_decide_eq_true rfl⟩)
(.accept ⟨1436, of_decide_eq_true rfl⟩))
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨184, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.accept ⟨1439, of_decide_eq_true rfl⟩)
(.accept ⟨1440, of_decide_eq_true rfl⟩))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨36, of_decide_eq_true rfl⟩))
(.reject ⟨268, of_decide_eq_true rfl⟩))))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨478, of_decide_eq_true rfl⟩))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨328, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩)))))
(.reject ⟨30, of_decide_eq_true rfl⟩))
(.reject ⟨22, of_decide_eq_true rfl⟩)))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨222, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨469, of_decide_eq_true rfl⟩)))
(.reject ⟨407, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩)))))
(.reject ⟨153, of_decide_eq_true rfl⟩)))
(.reject ⟨350, of_decide_eq_true rfl⟩)))))
(.reject ⟨122, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.reject ⟨315, of_decide_eq_true rfl⟩))
(.reject ⟨105, of_decide_eq_true rfl⟩))
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1281, of_decide_eq_true rfl⟩)
(.accept ⟨1285, of_decide_eq_true rfl⟩))
(.reject ⟨319, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1353, of_decide_eq_true rfl⟩)
(.accept ⟨1357, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨366, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1282, of_decide_eq_true rfl⟩)
(.accept ⟨1286, of_decide_eq_true rfl⟩))
(.reject ⟨319, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1354, of_decide_eq_true rfl⟩)
(.accept ⟨1358, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))))
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1441, of_decide_eq_true rfl⟩)
(.accept ⟨1445, of_decide_eq_true rfl⟩))))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨113, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨108, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨252, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1293, of_decide_eq_true rfl⟩)
(.accept ⟨1365, of_decide_eq_true rfl⟩))
(.reject ⟨366, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1294, of_decide_eq_true rfl⟩)
(.accept ⟨1366, of_decide_eq_true rfl⟩))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨103, of_decide_eq_true rfl⟩))
(.reject ⟨322, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1297, of_decide_eq_true rfl⟩)
(.accept ⟨1369, of_decide_eq_true rfl⟩))
(.reject ⟨366, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1298, of_decide_eq_true rfl⟩)
(.accept ⟨1370, of_decide_eq_true rfl⟩))))))
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨1455, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨103, of_decide_eq_true rfl⟩))
(.reject ⟨322, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.accept ⟨1459, of_decide_eq_true rfl⟩)))))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨222, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.reject ⟨529, of_decide_eq_true rfl⟩))))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨419, of_decide_eq_true rfl⟩))
(.reject ⟨261, of_decide_eq_true rfl⟩))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨245, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1283, of_decide_eq_true rfl⟩)
(.accept ⟨1287, of_decide_eq_true rfl⟩))
(.reject ⟨319, of_decide_eq_true rfl⟩))
(.reject ⟨265, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1355, of_decide_eq_true rfl⟩)
(.accept ⟨1359, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨415, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1442, of_decide_eq_true rfl⟩)
(.accept ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨113, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨108, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨252, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨1295, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.accept ⟨1299, of_decide_eq_true rfl⟩)))
(.reject ⟨103, of_decide_eq_true rfl⟩))
(.reject ⟨319, of_decide_eq_true rfl⟩))
(.reject ⟨265, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨1367, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨103, of_decide_eq_true rfl⟩))
(.reject ⟨322, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.accept ⟨1371, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨415, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨1456, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨103, of_decide_eq_true rfl⟩))
(.reject ⟨322, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.accept ⟨1460, of_decide_eq_true rfl⟩)))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨222, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.reject ⟨529, of_decide_eq_true rfl⟩))))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨407, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩)))))
(.reject ⟨153, of_decide_eq_true rfl⟩))))
(.reject ⟨426, of_decide_eq_true rfl⟩))
(.reject ⟨425, of_decide_eq_true rfl⟩))
(.reject ⟨87, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨342, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨343, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨264, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨265, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨345, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨347, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨348, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨245, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨468, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1444, of_decide_eq_true rfl⟩)
(.accept ⟨1448, of_decide_eq_true rfl⟩))
(.reject ⟨489, of_decide_eq_true rfl⟩))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨351, of_decide_eq_true rfl⟩))
(.reject ⟨113, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨88, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨108, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨252, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨1458, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨322, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.accept ⟨1462, of_decide_eq_true rfl⟩)))
(.reject ⟨489, of_decide_eq_true rfl⟩))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨351, of_decide_eq_true rfl⟩))
(.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨86, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨20, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨88, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.accept ⟨1463, of_decide_eq_true rfl⟩))))))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.reject ⟨529, of_decide_eq_true rfl⟩))))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨222, of_decide_eq_true rfl⟩)))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨469, of_decide_eq_true rfl⟩)))
(.reject ⟨407, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩)))))
(.reject ⟨153, of_decide_eq_true rfl⟩)))
(.reject ⟨350, of_decide_eq_true rfl⟩)))))
(.reject ⟨122, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨25, of_decide_eq_true rfl⟩)))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.reject ⟨137, of_decide_eq_true rfl⟩))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked229 : Certificate.checkMask projection candidates clauses 7912358294158403133952620084068352 1331191605916927685023068476956678 cert229 = true := by
  decide +kernel
/-- The coverage subtree at node 227; `checked227` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert227 : Certificate 113 1467 753 := .split ⟨70, of_decide_eq_true rfl⟩ cert228 cert229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked227 : Certificate.checkMask projection candidates clauses 7912358294157222542331902672764928 1331191605916927685023068476956678 cert227 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7912358294157222542331902672764928 1331191605916927685023068476956678 7912358294158403133952620084068352 1331191605918108276643785888260102 ⟨70, of_decide_eq_true rfl⟩ cert228 cert229 (by decide +kernel) checked228 checked229
/-- The coverage subtree at node 230; `checked230` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert230 : Certificate 113 1467 753 := (.reject ⟨532, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked230 : Certificate.checkMask projection candidates clauses 7922499498959048377543876298407936 1321050401115101849811094851313670 cert230 = true := by
  decide +kernel
/-- The coverage subtree at node 226; `checked226` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert226 : Certificate 113 1467 753 := .split ⟨103, of_decide_eq_true rfl⟩ cert227 cert230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked226 : Certificate.checkMask projection candidates clauses 7912358294157222542331902672764928 1321050401115101849811094851313670 cert226 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7912358294157222542331902672764928 1321050401115101849811094851313670 7922499498959048377543876298407936 1331191605916927685023068476956678 ⟨103, of_decide_eq_true rfl⟩ cert227 cert230 (by decide +kernel) checked227 checked230
/-- The coverage subtree at node 231; `checked231` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert231 : Certificate 113 1467 753 := (.reject ⟨386, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked231 : Certificate.checkMask projection candidates clauses 7912358294166667275297641963192320 1321050401105657116845355560886278 cert231 = true := by
  decide +kernel
/-- The coverage subtree at node 225; `checked225` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert225 : Certificate 113 1467 753 := .split ⟨73, of_decide_eq_true rfl⟩ cert226 cert231
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked225 : Certificate.checkMask projection candidates clauses 7912358294157222542331902672764928 1321050401105657116845355560886278 cert225 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7912358294157222542331902672764928 1321050401105657116845355560886278 7912358294166667275297641963192320 1321050401115101849811094851313670 ⟨73, of_decide_eq_true rfl⟩ cert226 cert231 (by decide +kernel) checked226 checked231
/-- The coverage subtree at node 232; `checked232` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert232 : Certificate 113 1467 753 := (.reject ⟨216, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked232 : Certificate.checkMask projection candidates clauses 7912358294157222542331971392241664 1321050401105657116845286841409542 cert232 = true := by
  decide +kernel
/-- The coverage subtree at node 224; `checked224` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert224 : Certificate 113 1467 753 := .split ⟨36, of_decide_eq_true rfl⟩ cert225 cert232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked224 : Certificate.checkMask projection candidates clauses 7912358294157222542331902672764928 1321050401105657116845286841409542 cert224 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7912358294157222542331902672764928 1321050401105657116845286841409542 7912358294157222542331971392241664 1321050401105657116845355560886278 ⟨36, of_decide_eq_true rfl⟩ cert225 cert232 (by decide +kernel) checked225 checked232
/-- The coverage subtree at node 233; `checked233` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert233 : Certificate 113 1467 753 := (.reject ⟨120, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked233 : Certificate.checkMask projection candidates clauses 9210432508790929449464526755069952 22976186471950209712662759104518 cert233 = true := by
  decide +kernel
/-- The coverage subtree at node 223; `checked223` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert223 : Certificate 113 1467 753 := .split ⟨110, of_decide_eq_true rfl⟩ cert224 cert233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked223 : Certificate.checkMask projection candidates clauses 7912358294157222542331902672764928 22976186471950209712662759104518 cert223 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7912358294157222542331902672764928 22976186471950209712662759104518 9210432508790929449464526755069952 1321050401105657116845286841409542 ⟨110, of_decide_eq_true rfl⟩ cert224 cert233 (by decide +kernel) checked224 checked233
/-- The coverage subtree at node 234; `checked234` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert234 : Certificate 113 1467 753 := (.reject ⟨118, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked234 : Certificate.checkMask projection candidates clauses 7914893595357679001134896079175680 20440885271493750909669352693766 cert234 = true := by
  decide +kernel
/-- The coverage subtree at node 222; `checked222` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert222 : Certificate 113 1467 753 := .split ⟨101, of_decide_eq_true rfl⟩ cert223 cert234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked222 : Certificate.checkMask projection candidates clauses 7912358294157222542331902672764928 20440885271493750909669352693766 cert222 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7912358294157222542331902672764928 20440885271493750909669352693766 7914893595357679001134896079175680 22976186471950209712662759104518 ⟨101, of_decide_eq_true rfl⟩ cert223 cert234 (by decide +kernel) checked223 checked234
/-- The coverage subtree at node 235; `checked235` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert235 : Certificate 113 1467 753 := (.reject ⟨116, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked235 : Certificate.checkMask projection candidates clauses 7912358294157222543457802579607552 20440885271493749783769445851142 cert235 = true := by
  decide +kernel
/-- The coverage subtree at node 221; `checked221` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert221 : Certificate 113 1467 753 := .split ⟨50, of_decide_eq_true rfl⟩ cert222 cert235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked221 : Certificate.checkMask projection candidates clauses 7912358294157222542331902672764928 20440885271493749783769445851142 cert221 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7912358294157222542331902672764928 20440885271493749783769445851142 7912358294157222543457802579607552 20440885271493750909669352693766 ⟨50, of_decide_eq_true rfl⟩ cert222 cert235 (by decide +kernel) checked222 checked235
/-- The coverage subtree at node 203; `checked203` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert203 : Certificate 113 1467 753 := .split ⟨18, of_decide_eq_true rfl⟩ cert204 cert221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked203 : Certificate.checkMask projection candidates clauses 7912358294157222542331902672502784 20440885271493749783769445851142 cert203 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7912358294157222542331902672502784 20440885271493749783769445851142 7912358294157222542331902672764928 20440885271493749783769446113286 ⟨18, of_decide_eq_true rfl⟩ cert204 cert221 (by decide +kernel) checked204 checked221
/-- The coverage subtree at node 201; `checked201` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert201 : Certificate 113 1467 753 := .split ⟨106, of_decide_eq_true rfl⟩ cert202 cert203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked201 : Certificate.checkMask projection candidates clauses 7831228655742615860636113667358720 20440885271493749783769445851142 cert201 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7831228655742615860636113667358720 20440885271493749783769445851142 7912358294157222542331902672502784 101570523686100431479558450995206 ⟨106, of_decide_eq_true rfl⟩ cert202 cert203 (by decide +kernel) checked202 checked203
/-- The coverage subtree at node 199; `checked199` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert199 : Certificate 113 1467 753 := .split ⟨87, of_decide_eq_true rfl⟩ cert200 cert201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked199 : Certificate.checkMask projection candidates clauses 7831228501000110949963579304968192 20440885271493749783769445851142 cert199 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7831228501000110949963579304968192 20440885271493749783769445851142 7831228655742615860636113667358720 20441040013998660456303808241670 ⟨87, of_decide_eq_true rfl⟩ cert200 cert201 (by decide +kernel) checked200 checked201
/-- The coverage subtree at node 197; `checked197` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert197 : Certificate 113 1467 753 := .split ⟨82, of_decide_eq_true rfl⟩ cert198 cert199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked197 : Certificate.checkMask projection candidates clauses 7831228496164407671505062606143488 20440885271493749783769445851142 cert197 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7831228496164407671505062606143488 20440885271493749783769445851142 7831228501000110949963579304968192 20440890107197028242286144675846 ⟨82, of_decide_eq_true rfl⟩ cert198 cert199 (by decide +kernel) checked198 checked199
/-- The coverage subtree at node 236; `checked236` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert236 : Certificate 113 1467 753 := (.reject ⟨223, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked236 : Certificate.checkMask projection candidates clauses 7831228496164407671505337484050432 20440885271493749783494567944198 cert236 = true := by
  decide +kernel
/-- The coverage subtree at node 196; `checked196` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert196 : Certificate 113 1467 753 := .split ⟨38, of_decide_eq_true rfl⟩ cert197 cert236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked196 : Certificate.checkMask projection candidates clauses 7831228496164407671505062606143488 20440885271493749783494567944198 cert196 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7831228496164407671505062606143488 20440885271493749783494567944198 7831228496164407671505337484050432 20440885271493749783769445851142 ⟨38, of_decide_eq_true rfl⟩ cert197 cert236 (by decide +kernel) checked197 checked236
/-- The coverage subtree at node 237; `checked237` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert237 : Certificate 113 1467 753 := (.reject ⟨9, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked237 : Certificate.checkMask projection candidates clauses 7831228496164407671505062606143492 20440885271493749783494567944194 cert237 = true := by
  decide +kernel
/-- The coverage subtree at node 195; `checked195` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert195 : Certificate 113 1467 753 := .split ⟨2, of_decide_eq_true rfl⟩ cert196 cert237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked195 : Certificate.checkMask projection candidates clauses 7831228496164407671505062606143488 20440885271493749783494567944194 cert195 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7831228496164407671505062606143488 20440885271493749783494567944194 7831228496164407671505062606143492 20440885271493749783494567944198 ⟨2, of_decide_eq_true rfl⟩ cert196 cert237 (by decide +kernel) checked196 checked237
/-- The coverage subtree at node 238; `checked238` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert238 : Certificate 113 1467 753 := (.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨432, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨20, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.reject ⟨441, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨522, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨524, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨973, of_decide_eq_true rfl⟩)
(.accept ⟨1023, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨443, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨262, of_decide_eq_true rfl⟩))
(.reject ⟨149, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨974, of_decide_eq_true rfl⟩)
(.accept ⟨1024, of_decide_eq_true rfl⟩)))
(.reject ⟨220, of_decide_eq_true rfl⟩))
(.reject ⟨530, of_decide_eq_true rfl⟩))
(.reject ⟨497, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨248, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1123, of_decide_eq_true rfl⟩)
(.accept ⟨1127, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨443, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨262, of_decide_eq_true rfl⟩))
(.reject ⟨149, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1124, of_decide_eq_true rfl⟩)
(.accept ⟨1128, of_decide_eq_true rfl⟩)))))
(.reject ⟨213, of_decide_eq_true rfl⟩))
(.reject ⟨552, of_decide_eq_true rfl⟩))
(.reject ⟨489, of_decide_eq_true rfl⟩))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨412, of_decide_eq_true rfl⟩))
(.reject ⟨402, of_decide_eq_true rfl⟩))
(.reject ⟨396, of_decide_eq_true rfl⟩))
(.reject ⟨319, of_decide_eq_true rfl⟩))
(.reject ⟨265, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.reject ⟨367, of_decide_eq_true rfl⟩))
(.reject ⟨87, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨507, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨1073, of_decide_eq_true rfl⟩)
(.accept ⟨1074, of_decide_eq_true rfl⟩))
(.reject ⟨530, of_decide_eq_true rfl⟩))
(.reject ⟨497, of_decide_eq_true rfl⟩))
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1159, of_decide_eq_true rfl⟩)
(.accept ⟨1163, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1160, of_decide_eq_true rfl⟩)
(.accept ⟨1164, of_decide_eq_true rfl⟩))))
(.reject ⟨386, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))
(.reject ⟨213, of_decide_eq_true rfl⟩))
(.reject ⟨552, of_decide_eq_true rfl⟩))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨428, of_decide_eq_true rfl⟩))
(.reject ⟨412, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1195, of_decide_eq_true rfl⟩)
(.accept ⟨1199, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1196, of_decide_eq_true rfl⟩)
(.accept ⟨1200, of_decide_eq_true rfl⟩)))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨520, of_decide_eq_true rfl⟩))
(.reject ⟨386, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))
(.reject ⟨213, of_decide_eq_true rfl⟩))
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨553, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨557, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨1203, of_decide_eq_true rfl⟩)
(.accept ⟨1204, of_decide_eq_true rfl⟩)))))))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨426, of_decide_eq_true rfl⟩))
(.reject ⟨424, of_decide_eq_true rfl⟩))
(.reject ⟨418, of_decide_eq_true rfl⟩))
(.reject ⟨402, of_decide_eq_true rfl⟩))
(.reject ⟨394, of_decide_eq_true rfl⟩))
(.reject ⟨87, of_decide_eq_true rfl⟩))
(.reject ⟨343, of_decide_eq_true rfl⟩))
(.reject ⟨319, of_decide_eq_true rfl⟩))
(.reject ⟨144, of_decide_eq_true rfl⟩))
(.reject ⟨261, of_decide_eq_true rfl⟩))
(.reject ⟨265, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨367, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1240, of_decide_eq_true rfl⟩)
(.accept ⟨1245, of_decide_eq_true rfl⟩))
(.reject ⟨366, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1241, of_decide_eq_true rfl⟩)
(.accept ⟨1246, of_decide_eq_true rfl⟩))))
(.reject ⟨402, of_decide_eq_true rfl⟩))
(.reject ⟨319, of_decide_eq_true rfl⟩))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1312, of_decide_eq_true rfl⟩)
(.accept ⟨1317, of_decide_eq_true rfl⟩))
(.reject ⟨366, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨403, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1313, of_decide_eq_true rfl⟩)
(.accept ⟨1318, of_decide_eq_true rfl⟩))
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨1389, of_decide_eq_true rfl⟩)
(.accept ⟨1394, of_decide_eq_true rfl⟩)))))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨520, of_decide_eq_true rfl⟩))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨426, of_decide_eq_true rfl⟩))
(.reject ⟨425, of_decide_eq_true rfl⟩))
(.reject ⟨420, of_decide_eq_true rfl⟩))
(.reject ⟨419, of_decide_eq_true rfl⟩))
(.reject ⟨87, of_decide_eq_true rfl⟩))
(.reject ⟨343, of_decide_eq_true rfl⟩))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.reject ⟨397, of_decide_eq_true rfl⟩))
(.reject ⟨386, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨262, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))
(.reject ⟨213, of_decide_eq_true rfl⟩))
(.reject ⟨137, of_decide_eq_true rfl⟩))
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨553, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨557, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨1251, of_decide_eq_true rfl⟩)
(.accept ⟨1252, of_decide_eq_true rfl⟩))
(.reject ⟨319, of_decide_eq_true rfl⟩))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.accept ⟨1323, of_decide_eq_true rfl⟩)
(.accept ⟨1324, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨419, of_decide_eq_true rfl⟩))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨245, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1253, of_decide_eq_true rfl⟩)
(.accept ⟨1325, of_decide_eq_true rfl⟩))
(.reject ⟨513, of_decide_eq_true rfl⟩))
(.reject ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨407, of_decide_eq_true rfl⟩)))
(.reject ⟨377, of_decide_eq_true rfl⟩)))))
(.reject ⟨153, of_decide_eq_true rfl⟩))))
(.reject ⟨262, of_decide_eq_true rfl⟩))
(.reject ⟨151, of_decide_eq_true rfl⟩))
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.accept ⟨1401, of_decide_eq_true rfl⟩)
(.accept ⟨1402, of_decide_eq_true rfl⟩))))
(.reject ⟨122, of_decide_eq_true rfl⟩))))
(.reject ⟨426, of_decide_eq_true rfl⟩))
(.reject ⟨425, of_decide_eq_true rfl⟩))
(.reject ⟨87, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨342, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨343, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨264, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨265, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨345, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨347, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨348, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨245, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.accept ⟨1403, of_decide_eq_true rfl⟩))
(.reject ⟨407, of_decide_eq_true rfl⟩)))
(.reject ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩)))))
(.reject ⟨153, of_decide_eq_true rfl⟩)))
(.reject ⟨350, of_decide_eq_true rfl⟩)))))
(.reject ⟨122, of_decide_eq_true rfl⟩))))))))))))))))))))))
(.reject ⟨493, of_decide_eq_true rfl⟩))
(.reject ⟨446, of_decide_eq_true rfl⟩))
(.reject ⟨332, of_decide_eq_true rfl⟩)))
(.reject ⟨250, of_decide_eq_true rfl⟩))
(.reject ⟨240, of_decide_eq_true rfl⟩))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨23, of_decide_eq_true rfl⟩))
(.reject ⟨116, of_decide_eq_true rfl⟩)))))
(.reject ⟨251, of_decide_eq_true rfl⟩))
(.reject ⟨326, of_decide_eq_true rfl⟩))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨36, of_decide_eq_true rfl⟩))
(.reject ⟨271, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨252, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked238 : Certificate.checkMask projection candidates clauses 7831228515507220785339129401442304 20440865928680635949427772645378 cert238 = true := by
  decide +kernel
/-- The coverage subtree at node 194; `checked194` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert194 : Certificate 113 1467 753 := .split ⟨84, of_decide_eq_true rfl⟩ cert195 cert238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked194 : Certificate.checkMask projection candidates clauses 7831228496164407671505062606143488 20440865928680635949427772645378 cert194 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7831228496164407671505062606143488 20440865928680635949427772645378 7831228515507220785339129401442304 20440885271493749783494567944194 ⟨84, of_decide_eq_true rfl⟩ cert195 cert238 (by decide +kernel) checked195 checked238
/-- The coverage subtree at node 239; `checked239` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert239 : Certificate 113 1467 753 := (.reject ⟨5, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked239 : Certificate.checkMask projection candidates clauses 7831228496164407671505062606143490 20440865928680635949427772645376 cert239 = true := by
  decide +kernel
/-- The coverage subtree at node 193; `checked193` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert193 : Certificate 113 1467 753 := .split ⟨1, of_decide_eq_true rfl⟩ cert194 cert239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked193 : Certificate.checkMask projection candidates clauses 7831228496164407671505062606143488 20440865928680635949427772645376 cert193 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7831228496164407671505062606143488 20440865928680635949427772645376 7831228496164407671505062606143490 20440865928680635949427772645378 ⟨1, of_decide_eq_true rfl⟩ cert194 cert239 (by decide +kernel) checked194 checked239
/-- The coverage subtree at node 240; `checked240` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert240 : Certificate 113 1467 753 := (.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨169, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨86, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨20, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨87, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨170, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.reject ⟨171, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨173, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨174, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨175, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨88, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨177, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨178, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨180, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨181, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨217, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨219, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨220, of_decide_eq_true rfl⟩)
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨245, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨246, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨333, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨2, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨335, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨336, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨343, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨265, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨348, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨367, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨248, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.reject ⟨388, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨430, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.reject ⟨441, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨468, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨474, of_decide_eq_true rfl⟩)
(.accept ⟨1419, of_decide_eq_true rfl⟩)))
(.reject ⟨447, of_decide_eq_true rfl⟩)))
(.reject ⟨250, of_decide_eq_true rfl⟩)))))
(.reject ⟨407, of_decide_eq_true rfl⟩))))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨368, of_decide_eq_true rfl⟩)))
(.reject ⟨222, of_decide_eq_true rfl⟩))))
(.reject ⟨350, of_decide_eq_true rfl⟩))))
(.reject ⟨122, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨252, of_decide_eq_true rfl⟩))))))
(.reject ⟨240, of_decide_eq_true rfl⟩)))))
(.reject ⟨183, of_decide_eq_true rfl⟩)))))
(.reject ⟨18, of_decide_eq_true rfl⟩)))))))
(.reject ⟨153, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨23, of_decide_eq_true rfl⟩))
(.reject ⟨165, of_decide_eq_true rfl⟩))
(.reject ⟨8, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked240 : Certificate.checkMask projection candidates clauses 7831228496164407671505066901110784 20440865928680635949423477678080 cert240 = true := by
  decide +kernel
/-- The coverage subtree at node 192; `checked192` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert192 : Certificate 113 1467 753 := .split ⟨32, of_decide_eq_true rfl⟩ cert193 cert240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked192 : Certificate.checkMask projection candidates clauses 7831228496164407671505062606143488 20440865928680635949423477678080 cert192 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7831228496164407671505062606143488 20440865928680635949423477678080 7831228496164407671505066901110784 20440865928680635949427772645376 ⟨32, of_decide_eq_true rfl⟩ cert193 cert240 (by decide +kernel) checked193 checked240
/-- The coverage subtree at node 190; `checked190` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert190 : Certificate 113 1467 753 := .split ⟨112, of_decide_eq_true rfl⟩ cert191 cert192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked190 : Certificate.checkMask projection candidates clauses 2638931637629580042974566276923392 20440865928680635949423477678080 cert190 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2638931637629580042974566276923392 20440865928680635949423477678080 7831228496164407671505062606143488 5212737724463508264479919806898176 ⟨112, of_decide_eq_true rfl⟩ cert191 cert192 (by decide +kernel) checked191 checked192
/-- The coverage subtree at node 188; `checked188` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert188 : Certificate 113 1467 753 := .split ⟨47, of_decide_eq_true rfl⟩ cert189 cert190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked188 : Certificate.checkMask projection candidates clauses 2638931637629580042833828788568064 20440865928680635949423477678080 cert188 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2638931637629580042833828788568064 20440865928680635949423477678080 2638931637629580042974566276923392 20440865928680636090160966033408 ⟨47, of_decide_eq_true rfl⟩ cert189 cert190 (by decide +kernel) checked189 checked190
/-- The coverage subtree at node 186; `checked186` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert186 : Certificate 113 1467 753 := .split ⟨111, of_decide_eq_true rfl⟩ cert187 cert188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked186 : Certificate.checkMask projection candidates clauses 42783208362166228568580623958016 20440865928680635949423477678080 cert186 = true := by
  exact Certificate.checkMask_split projection candidates clauses 42783208362166228568580623958016 20440865928680635949423477678080 2638931637629580042833828788568064 2616589295196094450214671642288128 ⟨111, of_decide_eq_true rfl⟩ cert187 cert188 (by decide +kernel) checked187 checked188
/-- The coverage subtree at node 241; `checked241` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert241 : Certificate 113 1467 753 := (.reject ⟨545, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked241 : Certificate.checkMask projection candidates clauses 63065617965817898992527875244032 158456325028965525476226392064 cert241 = true := by
  decide +kernel
/-- The coverage subtree at node 185; `checked185` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert185 : Certificate 113 1467 753 := .split ⟨104, of_decide_eq_true rfl⟩ cert186 cert241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked185 : Certificate.checkMask projection candidates clauses 42783208362166228568580623958016 158456325028965525476226392064 cert185 = true := by
  exact Certificate.checkMask_split projection candidates clauses 42783208362166228568580623958016 158456325028965525476226392064 63065617965817898992527875244032 20440865928680635949423477678080 ⟨104, of_decide_eq_true rfl⟩ cert186 cert241 (by decide +kernel) checked186 checked241
/-- The coverage subtree at node 242; `checked242` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert242 : Certificate 113 1467 753 := (.reject ⟨256, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked242 : Certificate.checkMask projection candidates clauses 42783208362166233072180251328512 158456325028961021876599021568 cert242 = true := by
  decide +kernel
/-- The coverage subtree at node 184; `checked184` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert184 : Certificate 113 1467 753 := .split ⟨52, of_decide_eq_true rfl⟩ cert185 cert242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked184 : Certificate.checkMask projection candidates clauses 42783208362166228568580623958016 158456325028961021876599021568 cert184 = true := by
  exact Certificate.checkMask_split projection candidates clauses 42783208362166228568580623958016 158456325028961021876599021568 42783208362166233072180251328512 158456325028965525476226392064 ⟨52, of_decide_eq_true rfl⟩ cert185 cert242 (by decide +kernel) checked185 checked242
/-- The coverage subtree at node 243; `checked243` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert243 : Certificate 113 1467 753 := (.reject ⟨284, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked243 : Certificate.checkMask projection candidates clauses 42783208362166372683768699813888 158456325028816906688523165696 cert243 = true := by
  decide +kernel
/-- The coverage subtree at node 183; `checked183` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert183 : Certificate 113 1467 753 := .split ⟨57, of_decide_eq_true rfl⟩ cert184 cert243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked183 : Certificate.checkMask projection candidates clauses 42783208362166228568580623958016 158456325028816906688523165696 cert183 = true := by
  exact Certificate.checkMask_split projection candidates clauses 42783208362166228568580623958016 158456325028816906688523165696 42783208362166372683768699813888 158456325028961021876599021568 ⟨57, of_decide_eq_true rfl⟩ cert184 cert243 (by decide +kernel) checked184 checked243
/-- The coverage subtree at node 244; `checked244` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert244 : Certificate 113 1467 753 := (.reject ⟨501, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked244 : Certificate.checkMask projection candidates clauses 42941664687194757243767711858688 288231501435265024 cert244 = true := by
  decide +kernel
/-- The coverage subtree at node 182; `checked182` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert182 : Certificate 113 1467 753 := .split ⟨97, of_decide_eq_true rfl⟩ cert183 cert244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked182 : Certificate.checkMask projection candidates clauses 42783208362166228568580623958016 288231501435265024 cert182 = true := by
  exact Certificate.checkMask_split projection candidates clauses 42783208362166228568580623958016 288231501435265024 42941664687194757243767711858688 158456325028816906688523165696 ⟨97, of_decide_eq_true rfl⟩ cert183 cert244 (by decide +kernel) checked183 checked244
/-- The coverage subtree at node 245; `checked245` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert245 : Certificate 113 1467 753 := (.reject ⟨287, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked245 : Certificate.checkMask projection candidates clauses 42783208362166516798956775669760 1125283553280 cert245 = true := by
  decide +kernel
/-- The coverage subtree at node 181; `checked181` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert181 : Certificate 113 1467 753 := .split ⟨58, of_decide_eq_true rfl⟩ cert182 cert245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked181 : Certificate.checkMask projection candidates clauses 42783208362166228568580623958016 1125283553280 cert181 = true := by
  exact Certificate.checkMask_split projection candidates clauses 42783208362166228568580623958016 1125283553280 42783208362166516798956775669760 288231501435265024 ⟨58, of_decide_eq_true rfl⟩ cert182 cert245 (by decide +kernel) checked182 checked245
/-- The coverage subtree at node 246; `checked246` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert246 : Certificate 113 1467 753 := (.reject ⟨226, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked246 : Certificate.checkMask projection candidates clauses 42783208362166228569680135585792 25771925504 cert246 = true := by
  decide +kernel
/-- The coverage subtree at node 180; `checked180` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert180 : Certificate 113 1467 753 := .split ⟨40, of_decide_eq_true rfl⟩ cert181 cert246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked180 : Certificate.checkMask projection candidates clauses 42783208362166228568580623958016 25771925504 cert180 = true := by
  exact Certificate.checkMask_split projection candidates clauses 42783208362166228568580623958016 25771925504 42783208362166228569680135585792 1125283553280 ⟨40, of_decide_eq_true rfl⟩ cert181 cert246 (by decide +kernel) checked181 checked246
/-- The coverage subtree at node 247; `checked247` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert247 : Certificate 113 1467 753 := (.reject ⟨201, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked247 : Certificate.checkMask projection candidates clauses 42783208362166228568597803827200 8592056320 cert247 = true := by
  decide +kernel
/-- The coverage subtree at node 179; `checked179` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert179 : Certificate 113 1467 753 := .split ⟨34, of_decide_eq_true rfl⟩ cert180 cert247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked179 : Certificate.checkMask projection candidates clauses 42783208362166228568580623958016 8592056320 cert179 = true := by
  exact Certificate.checkMask_split projection candidates clauses 42783208362166228568580623958016 8592056320 42783208362166228568597803827200 25771925504 ⟨34, of_decide_eq_true rfl⟩ cert180 cert247 (by decide +kernel) checked180 checked247
/-- The coverage subtree at node 248; `checked248` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert248 : Certificate 113 1467 753 := (.reject ⟨193, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked248 : Certificate.checkMask projection candidates clauses 42783208362166228568589213892608 2121728 cert248 = true := by
  decide +kernel
/-- The coverage subtree at node 178; `checked178` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert178 : Certificate 113 1467 753 := .split ⟨33, of_decide_eq_true rfl⟩ cert179 cert248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked178 : Certificate.checkMask projection candidates clauses 42783208362166228568580623958016 2121728 cert178 = true := by
  exact Certificate.checkMask_split projection candidates clauses 42783208362166228568580623958016 2121728 42783208362166228568589213892608 8592056320 ⟨33, of_decide_eq_true rfl⟩ cert179 cert248 (by decide +kernel) checked179 checked248
/-- The coverage subtree at node 249; `checked249` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert249 : Certificate 113 1467 753 := (.reject ⟨127, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked249 : Certificate.checkMask projection candidates clauses 42783208362166228568580626055168 24576 cert249 = true := by
  decide +kernel
/-- The coverage subtree at node 177; `checked177` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert177 : Certificate 113 1467 753 := .split ⟨21, of_decide_eq_true rfl⟩ cert178 cert249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked177 : Certificate.checkMask projection candidates clauses 42783208362166228568580623958016 24576 cert177 = true := by
  exact Certificate.checkMask_split projection candidates clauses 42783208362166228568580623958016 24576 42783208362166228568580626055168 2121728 ⟨21, of_decide_eq_true rfl⟩ cert178 cert249 (by decide +kernel) checked178 checked249
/-- The coverage subtree at node 250; `checked250` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert250 : Certificate 113 1467 753 := (.reject ⟨83, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked250 : Certificate.checkMask projection candidates clauses 42783208362166228568580623974400 8192 cert250 = true := by
  decide +kernel
/-- The coverage subtree at node 176; `checked176` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert176 : Certificate 113 1467 753 := .split ⟨14, of_decide_eq_true rfl⟩ cert177 cert250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked176 : Certificate.checkMask projection candidates clauses 42783208362166228568580623958016 8192 cert176 = true := by
  exact Certificate.checkMask_split projection candidates clauses 42783208362166228568580623958016 8192 42783208362166228568580623974400 24576 ⟨14, of_decide_eq_true rfl⟩ cert177 cert250 (by decide +kernel) checked177 checked250
/-- The coverage subtree at node 252; `checked252` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert252 : Certificate 113 1467 753 := (.reject ⟨50, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked252 : Certificate.checkMask projection candidates clauses 42783208362166228568580623966208 2417851639229258349412352 cert252 = true := by
  decide +kernel
/-- The coverage subtree at node 253; `checked253` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert253 : Certificate 113 1467 753 := (.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨51, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨52, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨54, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨55, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨72, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨155, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨156, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨161, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨305, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨367, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.reject ⟨93, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨158, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨248, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨487, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨21, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨686, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1232, of_decide_eq_true rfl⟩)
(.accept ⟨1258, of_decide_eq_true rfl⟩))
(.reject ⟨222, of_decide_eq_true rfl⟩)))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1236, of_decide_eq_true rfl⟩)
(.accept ⟨1262, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1266, of_decide_eq_true rfl⟩)
(.reject ⟨528, of_decide_eq_true rfl⟩)))
(.reject ⟨325, of_decide_eq_true rfl⟩))))
(.reject ⟨84, of_decide_eq_true rfl⟩))
(.reject ⟨49, of_decide_eq_true rfl⟩))
(.reject ⟨319, of_decide_eq_true rfl⟩))
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.reject ⟨261, of_decide_eq_true rfl⟩))
(.reject ⟨265, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1304, of_decide_eq_true rfl⟩)
(.accept ⟨1330, of_decide_eq_true rfl⟩)))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1308, of_decide_eq_true rfl⟩)
(.accept ⟨1334, of_decide_eq_true rfl⟩))
(.reject ⟨214, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1338, of_decide_eq_true rfl⟩)
(.reject ⟨528, of_decide_eq_true rfl⟩)))
(.reject ⟨325, of_decide_eq_true rfl⟩))))
(.reject ⟨415, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨157, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨19, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨64, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨311, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨259, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨261, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨410, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨468, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1375, of_decide_eq_true rfl⟩)
(.accept ⟨1381, of_decide_eq_true rfl⟩))
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1407, of_decide_eq_true rfl⟩)
(.accept ⟨1411, of_decide_eq_true rfl⟩)))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1415, of_decide_eq_true rfl⟩)
(.reject ⟨528, of_decide_eq_true rfl⟩))))
(.reject ⟨325, of_decide_eq_true rfl⟩)))))
(.reject ⟨469, of_decide_eq_true rfl⟩)))))
(.reject ⟨200, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨221, of_decide_eq_true rfl⟩))
(.reject ⟨189, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨557, of_decide_eq_true rfl⟩))
(.reject ⟨220, of_decide_eq_true rfl⟩))
(.reject ⟨532, of_decide_eq_true rfl⟩))
(.reject ⟨74, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨363, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨522, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨477, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.reject ⟨162, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨524, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨553, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨557, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨1250, of_decide_eq_true rfl⟩)
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.reject ⟨261, of_decide_eq_true rfl⟩))
(.reject ⟨265, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨1322, of_decide_eq_true rfl⟩)
(.accept ⟨1397, of_decide_eq_true rfl⟩))
(.reject ⟨217, of_decide_eq_true rfl⟩))
(.reject ⟨221, of_decide_eq_true rfl⟩))
(.reject ⟨189, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.reject ⟨332, of_decide_eq_true rfl⟩)))
(.reject ⟨496, of_decide_eq_true rfl⟩))
(.reject ⟨426, of_decide_eq_true rfl⟩))
(.reject ⟨425, of_decide_eq_true rfl⟩))
(.reject ⟨87, of_decide_eq_true rfl⟩))
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨192, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨195, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨201, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨128, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨69, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨64, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨199, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨342, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨343, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨263, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨265, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨311, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨347, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨136, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨348, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨351, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨410, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨451, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨266, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1378, of_decide_eq_true rfl⟩)
(.accept ⟨1384, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨88, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1418, of_decide_eq_true rfl⟩)
(.reject ⟨329, of_decide_eq_true rfl⟩)))
(.reject ⟨325, of_decide_eq_true rfl⟩)))))
(.reject ⟨532, of_decide_eq_true rfl⟩))
(.reject ⟨74, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨73, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨58, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨208, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨139, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨209, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.reject ⟨162, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨210, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨557, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨532, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨524, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.accept ⟨1400, of_decide_eq_true rfl⟩)))))
(.reject ⟨551, of_decide_eq_true rfl⟩))))))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩)))))
(.reject ⟨469, of_decide_eq_true rfl⟩))))))))))))))))
(.reject ⟨217, of_decide_eq_true rfl⟩))
(.reject ⟨221, of_decide_eq_true rfl⟩)))
(.reject ⟨121, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.reject ⟨398, of_decide_eq_true rfl⟩))
(.reject ⟨240, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1270, of_decide_eq_true rfl⟩)
(.accept ⟨1284, of_decide_eq_true rfl⟩))
(.reject ⟨222, of_decide_eq_true rfl⟩)))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1274, of_decide_eq_true rfl⟩)
(.accept ⟨1288, of_decide_eq_true rfl⟩)))
(.reject ⟨84, of_decide_eq_true rfl⟩))
(.reject ⟨319, of_decide_eq_true rfl⟩))
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.reject ⟨261, of_decide_eq_true rfl⟩))
(.reject ⟨265, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1342, of_decide_eq_true rfl⟩)
(.accept ⟨1346, of_decide_eq_true rfl⟩))
(.reject ⟨84, of_decide_eq_true rfl⟩))
(.reject ⟨315, of_decide_eq_true rfl⟩))
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1356, of_decide_eq_true rfl⟩)
(.accept ⟨1360, of_decide_eq_true rfl⟩)))
(.reject ⟨415, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨157, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨19, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨64, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨311, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨259, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨261, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨410, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨468, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1423, of_decide_eq_true rfl⟩)
(.accept ⟨1429, of_decide_eq_true rfl⟩))
(.reject ⟨84, of_decide_eq_true rfl⟩))
(.reject ⟨315, of_decide_eq_true rfl⟩))
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1443, of_decide_eq_true rfl⟩)
(.accept ⟨1447, of_decide_eq_true rfl⟩))))
(.reject ⟨469, of_decide_eq_true rfl⟩)))))
(.reject ⟨200, of_decide_eq_true rfl⟩)))))))))))))
(.reject ⟨221, of_decide_eq_true rfl⟩))
(.reject ⟨189, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨113, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨108, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨252, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.accept ⟨1292, of_decide_eq_true rfl⟩)
(.accept ⟨1296, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.accept ⟨1300, of_decide_eq_true rfl⟩))))
(.reject ⟨84, of_decide_eq_true rfl⟩))
(.reject ⟨49, of_decide_eq_true rfl⟩))
(.reject ⟨319, of_decide_eq_true rfl⟩))
(.reject ⟨311, of_decide_eq_true rfl⟩))
(.reject ⟨261, of_decide_eq_true rfl⟩))
(.reject ⟨265, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨1364, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.reject ⟨84, of_decide_eq_true rfl⟩))
(.reject ⟨315, of_decide_eq_true rfl⟩))
(.reject ⟨105, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨1368, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨84, of_decide_eq_true rfl⟩))
(.reject ⟨49, of_decide_eq_true rfl⟩))
(.reject ⟨322, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.accept ⟨1372, of_decide_eq_true rfl⟩))))
(.reject ⟨415, of_decide_eq_true rfl⟩))
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨157, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨19, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨64, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨311, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨259, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨261, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨410, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨468, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨1451, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.reject ⟨84, of_decide_eq_true rfl⟩))
(.reject ⟨315, of_decide_eq_true rfl⟩))
(.reject ⟨105, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨1457, of_decide_eq_true rfl⟩)
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨84, of_decide_eq_true rfl⟩))
(.reject ⟨49, of_decide_eq_true rfl⟩))
(.reject ⟨322, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.accept ⟨1461, of_decide_eq_true rfl⟩)))))))
(.reject ⟨200, of_decide_eq_true rfl⟩)))))))))))))
(.reject ⟨189, of_decide_eq_true rfl⟩))
(.reject ⟨122, of_decide_eq_true rfl⟩)))
(.reject ⟨222, of_decide_eq_true rfl⟩)))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨529, of_decide_eq_true rfl⟩))))
(.reject ⟨496, of_decide_eq_true rfl⟩))
(.reject ⟨426, of_decide_eq_true rfl⟩))
(.reject ⟨425, of_decide_eq_true rfl⟩))
(.reject ⟨87, of_decide_eq_true rfl⟩))
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨192, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨195, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨201, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨128, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨69, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨64, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨199, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨342, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨343, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨263, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨265, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨311, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨347, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨136, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨348, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨351, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨410, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨451, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨266, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1426, of_decide_eq_true rfl⟩)
(.accept ⟨1432, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨252, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1454, of_decide_eq_true rfl⟩)
(.reject ⟨529, of_decide_eq_true rfl⟩))))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))
(.reject ⟨84, of_decide_eq_true rfl⟩))
(.reject ⟨107, of_decide_eq_true rfl⟩))
(.reject ⟨105, of_decide_eq_true rfl⟩))
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨88, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨108, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨1464, of_decide_eq_true rfl⟩)
(.reject ⟨329, of_decide_eq_true rfl⟩)))))))
(.reject ⟨469, of_decide_eq_true rfl⟩)))))))))))))))))
(.reject ⟨121, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨92, of_decide_eq_true rfl⟩))))))
(.reject ⟨532, of_decide_eq_true rfl⟩))
(.reject ⟨216, of_decide_eq_true rfl⟩))
(.reject ⟨120, of_decide_eq_true rfl⟩))
(.reject ⟨118, of_decide_eq_true rfl⟩))
(.reject ⟨117, of_decide_eq_true rfl⟩))
(.reject ⟨116, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩)))
(.reject ⟨223, of_decide_eq_true rfl⟩))
(.reject ⟨67, of_decide_eq_true rfl⟩))
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨77, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨397, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.reject ⟨440, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨471, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨522, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨477, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.reject ⟨162, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨524, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨553, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨557, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.accept ⟨1254, of_decide_eq_true rfl⟩)
(.accept ⟨1326, of_decide_eq_true rfl⟩))
(.reject ⟨262, of_decide_eq_true rfl⟩))
(.reject ⟨198, of_decide_eq_true rfl⟩))
(.reject ⟨157, of_decide_eq_true rfl⟩))
(.reject ⟨76, of_decide_eq_true rfl⟩))
(.reject ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨496, of_decide_eq_true rfl⟩))
(.reject ⟨426, of_decide_eq_true rfl⟩))
(.reject ⟨425, of_decide_eq_true rfl⟩))
(.reject ⟨87, of_decide_eq_true rfl⟩))
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨73, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨58, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨192, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨65, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.reject ⟨198, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨141, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨142, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨144, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨145, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨147, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨151, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨157, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨56, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨140, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨201, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨265, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨139, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨266, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨347, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨351, of_decide_eq_true rfl⟩)
(.accept ⟨1404, of_decide_eq_true rfl⟩)))))))))))))))))))
(.reject ⟨41, of_decide_eq_true rfl⟩)))))))))))))))))))
(.reject ⟨473, of_decide_eq_true rfl⟩)))
(.reject ⟨446, of_decide_eq_true rfl⟩))))
(.reject ⟨333, of_decide_eq_true rfl⟩)))
(.reject ⟨251, of_decide_eq_true rfl⟩))
(.reject ⟨326, of_decide_eq_true rfl⟩))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨36, of_decide_eq_true rfl⟩))
(.reject ⟨271, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨252, of_decide_eq_true rfl⟩))
(.reject ⟨240, of_decide_eq_true rfl⟩))
(.reject ⟨217, of_decide_eq_true rfl⟩))
(.reject ⟨221, of_decide_eq_true rfl⟩))
(.reject ⟨124, of_decide_eq_true rfl⟩)))
(.reject ⟨45, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))))))
(.reject ⟨542, of_decide_eq_true rfl⟩))
(.reject ⟨491, of_decide_eq_true rfl⟩))
(.reject ⟨484, of_decide_eq_true rfl⟩))
(.reject ⟨288, of_decide_eq_true rfl⟩))
(.reject ⟨256, of_decide_eq_true rfl⟩))
(.reject ⟨284, of_decide_eq_true rfl⟩))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨63, of_decide_eq_true rfl⟩)))
(.reject ⟨500, of_decide_eq_true rfl⟩))
(.reject ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩))
(.reject ⟨15, of_decide_eq_true rfl⟩))
(.reject ⟨5, of_decide_eq_true rfl⟩))
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨164, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.reject ⟨166, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨46, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨137, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨141, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨142, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨43, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨64, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨143, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨144, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨145, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨147, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨150, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨151, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨157, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨140, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨167, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨56, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨169, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨87, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨170, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.reject ⟨171, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨174, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨175, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨88, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨177, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨192, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨201, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨217, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨219, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨220, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨225, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨265, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨266, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.reject ⟨388, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨456, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨208, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨139, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨209, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.reject ⟨162, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨524, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.accept ⟨1420, of_decide_eq_true rfl⟩)
(.reject ⟨491, of_decide_eq_true rfl⟩))
(.reject ⟨125, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.reject ⟨398, of_decide_eq_true rfl⟩))
(.reject ⟨256, of_decide_eq_true rfl⟩))
(.reject ⟨282, of_decide_eq_true rfl⟩))
(.reject ⟨286, of_decide_eq_true rfl⟩))
(.reject ⟨240, of_decide_eq_true rfl⟩))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨23, of_decide_eq_true rfl⟩))
(.split ⟨95, of_decide_eq_true rfl⟩
(.reject ⟨45, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨108, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨16, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.reject ⟨17, of_decide_eq_true rfl⟩)
(.split ⟨7, of_decide_eq_true rfl⟩
(.reject ⟨109, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨120, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨216, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨274, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨258, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨632, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.accept ⟨1465, of_decide_eq_true rfl⟩)
(.accept ⟨1466, of_decide_eq_true rfl⟩))))))))))))))))))))))))))))
(.reject ⟨222, of_decide_eq_true rfl⟩)))))))))))))))))))))))))))))))))
(.reject ⟨41, of_decide_eq_true rfl⟩)))))
(.reject ⟨124, of_decide_eq_true rfl⟩))))))
(.reject ⟨8, of_decide_eq_true rfl⟩)))))))))))))))
(.reject ⟨44, of_decide_eq_true rfl⟩)))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked253 : Certificate.checkMask projection candidates clauses 42783210780017867797838973378560 0 cert253 = true := by
  decide +kernel
/-- The coverage subtree at node 251; `checked251` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert251 : Certificate 113 1467 753 := .split ⟨81, of_decide_eq_true rfl⟩ cert252 cert253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked251 : Certificate.checkMask projection candidates clauses 42783208362166228568580623966208 0 cert251 = true := by
  exact Certificate.checkMask_split projection candidates clauses 42783208362166228568580623966208 0 42783210780017867797838973378560 2417851639229258349412352 ⟨81, of_decide_eq_true rfl⟩ cert252 cert253 (by decide +kernel) checked252 checked253
/-- The coverage subtree at node 175; `checked175` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert175 : Certificate 113 1467 753 := .split ⟨13, of_decide_eq_true rfl⟩ cert176 cert251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked175 : Certificate.checkMask projection candidates clauses 42783208362166228568580623958016 0 cert175 = true := by
  exact Certificate.checkMask_split projection candidates clauses 42783208362166228568580623958016 0 42783208362166228568580623966208 8192 ⟨13, of_decide_eq_true rfl⟩ cert176 cert251 (by decide +kernel) checked176 checked251
/-- The coverage subtree at node 173; `checked173` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert173 : Certificate 113 1467 753 := .split ⟨98, of_decide_eq_true rfl⟩ cert174 cert175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked173 : Certificate.checkMask projection candidates clauses 42466295712109171218206448156672 0 cert173 = true := by
  exact Certificate.checkMask_split projection candidates clauses 42466295712109171218206448156672 0 42783208362166228568580623958016 316912650057057350374175801344 ⟨98, of_decide_eq_true rfl⟩ cert174 cert175 (by decide +kernel) checked174 checked175
/-- The coverage subtree at node 171; `checked171` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert171 : Certificate 113 1467 753 := .split ⟨79, of_decide_eq_true rfl⟩ cert172 cert173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked171 : Certificate.checkMask projection candidates clauses 42466295107646261410891860803584 0 cert171 = true := by
  exact Certificate.checkMask_split projection candidates clauses 42466295107646261410891860803584 0 42466295712109171218206448156672 604462909807314587353088 ⟨79, of_decide_eq_true rfl⟩ cert172 cert173 (by decide +kernel) checked172 checked173
/-- The coverage subtree at node 169; `checked169` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert169 : Certificate 113 1467 753 := .split ⟨99, of_decide_eq_true rfl⟩ cert170 cert171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked169 : Certificate.checkMask projection candidates clauses 41832469807532146710143509200896 0 cert169 = true := by
  exact Certificate.checkMask_split projection candidates clauses 41832469807532146710143509200896 0 42466295107646261410891860803584 633825300114114700748351602688 ⟨99, of_decide_eq_true rfl⟩ cert170 cert171 (by decide +kernel) checked170 checked171
/-- The coverage subtree at node 167; `checked167` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert167 : Certificate 113 1467 753 := .split ⟨105, of_decide_eq_true rfl⟩ cert168 cert169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked167 : Certificate.checkMask projection candidates clauses 1267650600228805862249006628864 0 cert167 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1267650600228805862249006628864 0 41832469807532146710143509200896 40564819207303340847894502572032 ⟨105, of_decide_eq_true rfl⟩ cert168 cert169 (by decide +kernel) checked168 checked169
/-- The coverage subtree at node 165; `checked165` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert165 : Certificate 113 1467 753 := .split ⟨59, of_decide_eq_true rfl⟩ cert166 cert167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked165 : Certificate.checkMask projection candidates clauses 1267650600228229401496703205376 0 cert165 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1267650600228229401496703205376 0 1267650600228805862249006628864 576460752303423488 ⟨59, of_decide_eq_true rfl⟩ cert166 cert167 (by decide +kernel) checked166 checked167
/-- The coverage subtree at node 1; `checked1` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert1 : Certificate 113 1467 753 := .split ⟨100, of_decide_eq_true rfl⟩ cert2 cert165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked1 : Certificate.checkMask projection candidates clauses 0 0 cert1 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 0 1267650600228229401496703205376 1267650600228229401496703205376 ⟨100, of_decide_eq_true rfl⟩ cert2 cert165 (by decide +kernel) checked2 checked165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem coverage (r : Row 113) (h : ∀ i, Satisfies (clauses i) r) :
    ∃ j, (fun i ↦ r (projection i)) = candidates j :=
  Certificate.coversMask projection candidates clauses cert1 checked1 r h
universe u
open Set Filter Topology Cardinal
-- Coordinate 0: admits-topological-group-structure
-- Coordinate 1: alexandrov
-- Coordinate 2: almost-discrete
-- Coordinate 3: anticompact
-- Coordinate 4: arc-connected
-- Coordinate 5: baire
-- Coordinate 6: biconnected
-- Coordinate 7: bihomogeneous
-- Coordinate 8: cardinality-at-most-2-to-c
-- Coordinate 9: cardinality-at-most-c
-- Coordinate 10: cardinality-c
-- Coordinate 11: cardinality-less-than-c
-- Coordinate 12: closed-discrete-continuum
-- Coordinate 13: compact
-- Coordinate 14: complete-linearly-orderable
-- Coordinate 15: completely-metrizable
-- Coordinate 16: completely-normal
-- Coordinate 17: completely-regular
-- Coordinate 18: connected
-- Coordinate 19: contains-beta-nat
-- Coordinate 20: contractible
-- Coordinate 21: corson-compact
-- Coordinate 22: countable-chain-condition
-- Coordinate 23: countable-dense-homogeneous
-- Coordinate 24: countable-dimensional
-- Coordinate 25: countable-extent
-- Coordinate 26: countable-tightness
-- Coordinate 27: countable
-- Coordinate 28: countably-compact
-- Coordinate 29: countably-metacompact
-- Coordinate 30: countably-paracompact
-- Coordinate 31: dim-at-most-one
-- Coordinate 32: discrete
-- Coordinate 33: dyadic
-- Coordinate 34: eberlein-compact
-- Coordinate 35: embeddable-in-real-line
-- Coordinate 36: extremally-disconnected
-- Coordinate 37: f-space
-- Coordinate 38: finite-cantor-bendixson-rank
-- Coordinate 39: finite-dimensional
-- Coordinate 40: finite
-- Coordinate 41: first-countable
-- Coordinate 42: fixed-point-property
-- Coordinate 43: frechet-urysohn
-- Coordinate 44: fully-normal
-- Coordinate 45: fully-t4
-- Coordinate 46: functionally-hausdorff
-- Coordinate 47: has-closed-point
-- Coordinate 48: has-countable-dispersion-set
-- Coordinate 49: has-dispersion-point
-- Coordinate 50: has-isolated-point
-- Coordinate 51: has-nontrivial-convergent-sequence
-- Coordinate 52: hereditarily-connected
-- Coordinate 53: hereditarily-lindelof
-- Coordinate 54: hereditarily-paracompact
-- Coordinate 55: hereditarily-separable
-- Coordinate 56: homogeneous
-- Coordinate 57: hyperconnected
-- Coordinate 58: indiscrete
-- Coordinate 59: kc-space
-- Coordinate 60: limit-point-compact
-- Coordinate 61: lindelof
-- Coordinate 62: linearly-orderable
-- Coordinate 63: locally-arc-connected
-- Coordinate 64: locally-compact
-- Coordinate 65: locally-connected
-- Coordinate 66: locally-path-connected
-- Coordinate 67: locally-relatively-compact
-- Coordinate 68: metacompact
-- Coordinate 69: metrizable
-- Coordinate 70: normal
-- Coordinate 71: nowhere-locally-compact
-- Coordinate 72: omega-bounded
-- Coordinate 73: p-space
-- Coordinate 74: paracompact
-- Coordinate 75: path-connected
-- Coordinate 76: perfectly-normal
-- Coordinate 77: pseudocompact
-- Coordinate 78: punctiform
-- Coordinate 79: r0
-- Coordinate 80: radial
-- Coordinate 81: realcompact
-- Coordinate 82: regular
-- Coordinate 83: rigid
-- Coordinate 84: scattered
-- Coordinate 85: second-category
-- Coordinate 86: second-countable
-- Coordinate 87: semiregular
-- Coordinate 88: separable
-- Coordinate 89: sequential
-- Coordinate 90: sequentially-compact
-- Coordinate 91: sequentially-discrete
-- Coordinate 92: sigma-compact
-- Coordinate 93: sigma-locally-compact
-- Coordinate 94: sigma-locally-finite-base
-- Coordinate 95: strongly-connected
-- Coordinate 96: submetrizable
-- Coordinate 97: subsingleton
-- Coordinate 98: t0
-- Coordinate 99: t1
-- Coordinate 100: t2
-- Coordinate 101: totally-disconnected
-- Coordinate 102: totally-path-disconnected
-- Coordinate 103: totally-separated
-- Coordinate 104: ultraconnected
-- Coordinate 105: unique-sequential-limits
-- Coordinate 106: urysohn
-- Coordinate 107: weakly-infinite-dimensional
-- Coordinate 108: weakly-locally-compact
-- Coordinate 109: weight-at-most-c
-- Coordinate 110: zero-dimensional
-- Coordinate 111: ?nonempty
-- Coordinate 112: ?nontrivial
@[expose] section
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The topological proposition represented by each coordinate of the full Boolean theory. -/
def proposition (X : Type u) [TopologicalSpace X] (i : Fin 113) : Prop := TopologyByExample.Generated.StudyTheory.proposition X i
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The truth values of the full Boolean theory on a topological space. -/
noncomputable def topologyRow (X : Type u) [TopologicalSpace X] : Row 113 := TopologyByExample.Generated.StudyTheory.topologyRow X
end
private theorem topology_satisfies_chunk0 (X : Type u) [TopologicalSpace X] (i : Fin 753) (hlo : 0 ≤ i.val) (hhi : i.val < 128) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 64 then if h1 : i.val < 32 then if h2 : i.val < 16 then if h3 : i.val < 8 then if h4 : i.val < 4 then if h5 : i.val < 2 then if h6 : i.val < 1 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨0, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies0 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies1 X) else if h6 : i.val < 3 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies2 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨3, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies3 X) else if h5 : i.val < 6 then if h6 : i.val < 5 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨4, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies4 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨5, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies5 X) else if h6 : i.val < 7 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨6, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies6 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨7, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies7 X) else if h4 : i.val < 12 then if h5 : i.val < 10 then if h6 : i.val < 9 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨8, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies8 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨9, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies9 X) else if h6 : i.val < 11 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨10, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies10 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨11, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies11 X) else if h5 : i.val < 14 then if h6 : i.val < 13 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨12, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies12 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨13, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies13 X) else if h6 : i.val < 15 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨14, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies14 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨15, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies15 X) else if h3 : i.val < 24 then if h4 : i.val < 20 then if h5 : i.val < 18 then if h6 : i.val < 17 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨16, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies16 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨17, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies17 X) else if h6 : i.val < 19 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨18, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies18 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨19, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies19 X) else if h5 : i.val < 22 then if h6 : i.val < 21 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨20, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies20 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨21, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies21 X) else if h6 : i.val < 23 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨22, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies22 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨23, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies23 X) else if h4 : i.val < 28 then if h5 : i.val < 26 then if h6 : i.val < 25 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨24, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies24 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨25, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies25 X) else if h6 : i.val < 27 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨26, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies26 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨27, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies27 X) else if h5 : i.val < 30 then if h6 : i.val < 29 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨28, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies28 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨29, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies29 X) else if h6 : i.val < 31 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨30, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies30 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨31, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies31 X) else if h2 : i.val < 48 then if h3 : i.val < 40 then if h4 : i.val < 36 then if h5 : i.val < 34 then if h6 : i.val < 33 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨32, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies32 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨33, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies33 X) else if h6 : i.val < 35 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨34, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies34 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨35, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies35 X) else if h5 : i.val < 38 then if h6 : i.val < 37 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨36, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies36 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨37, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies37 X) else if h6 : i.val < 39 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨38, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies38 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨39, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies39 X) else if h4 : i.val < 44 then if h5 : i.val < 42 then if h6 : i.val < 41 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨40, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies40 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨41, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies41 X) else if h6 : i.val < 43 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨42, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies42 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨43, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies43 X) else if h5 : i.val < 46 then if h6 : i.val < 45 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨44, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies44 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨45, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies45 X) else if h6 : i.val < 47 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨46, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies46 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨47, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies47 X) else if h3 : i.val < 56 then if h4 : i.val < 52 then if h5 : i.val < 50 then if h6 : i.val < 49 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨48, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies48 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨49, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies49 X) else if h6 : i.val < 51 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨50, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies50 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨51, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies51 X) else if h5 : i.val < 54 then if h6 : i.val < 53 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨52, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies52 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨53, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies53 X) else if h6 : i.val < 55 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨54, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies54 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨55, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies55 X) else if h4 : i.val < 60 then if h5 : i.val < 58 then if h6 : i.val < 57 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨56, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies56 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨57, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies57 X) else if h6 : i.val < 59 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨58, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies58 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨59, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies59 X) else if h5 : i.val < 62 then if h6 : i.val < 61 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨60, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies60 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨61, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies61 X) else if h6 : i.val < 63 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨62, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies62 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨63, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies63 X) else if h1 : i.val < 96 then if h2 : i.val < 80 then if h3 : i.val < 72 then if h4 : i.val < 68 then if h5 : i.val < 66 then if h6 : i.val < 65 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨64, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies64 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨65, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies65 X) else if h6 : i.val < 67 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨66, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies66 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨67, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies67 X) else if h5 : i.val < 70 then if h6 : i.val < 69 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨68, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies68 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨69, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies69 X) else if h6 : i.val < 71 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨70, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies70 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨71, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies71 X) else if h4 : i.val < 76 then if h5 : i.val < 74 then if h6 : i.val < 73 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨72, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies72 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨73, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies73 X) else if h6 : i.val < 75 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨74, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies74 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨75, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies75 X) else if h5 : i.val < 78 then if h6 : i.val < 77 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨76, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies76 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨77, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies77 X) else if h6 : i.val < 79 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨78, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies78 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨79, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies79 X) else if h3 : i.val < 88 then if h4 : i.val < 84 then if h5 : i.val < 82 then if h6 : i.val < 81 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨80, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies80 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨81, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies81 X) else if h6 : i.val < 83 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨82, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies82 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨83, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies83 X) else if h5 : i.val < 86 then if h6 : i.val < 85 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨84, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies84 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨85, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies85 X) else if h6 : i.val < 87 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨86, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies86 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨87, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies87 X) else if h4 : i.val < 92 then if h5 : i.val < 90 then if h6 : i.val < 89 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨88, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies88 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨89, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies89 X) else if h6 : i.val < 91 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨90, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies90 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨91, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies91 X) else if h5 : i.val < 94 then if h6 : i.val < 93 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨92, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies92 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨93, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies93 X) else if h6 : i.val < 95 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨94, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies94 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨95, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies95 X) else if h2 : i.val < 112 then if h3 : i.val < 104 then if h4 : i.val < 100 then if h5 : i.val < 98 then if h6 : i.val < 97 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨96, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies96 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨97, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies97 X) else if h6 : i.val < 99 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨98, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies98 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨99, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies99 X) else if h5 : i.val < 102 then if h6 : i.val < 101 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨100, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies100 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨101, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies101 X) else if h6 : i.val < 103 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨102, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies102 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨103, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies103 X) else if h4 : i.val < 108 then if h5 : i.val < 106 then if h6 : i.val < 105 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨104, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies104 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨105, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies105 X) else if h6 : i.val < 107 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨106, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies106 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨107, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies107 X) else if h5 : i.val < 110 then if h6 : i.val < 109 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨108, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies108 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨109, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies109 X) else if h6 : i.val < 111 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨110, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies110 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨111, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies111 X) else if h3 : i.val < 120 then if h4 : i.val < 116 then if h5 : i.val < 114 then if h6 : i.val < 113 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨112, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies112 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨113, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies113 X) else if h6 : i.val < 115 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨114, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies114 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨115, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies115 X) else if h5 : i.val < 118 then if h6 : i.val < 117 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨116, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies116 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨117, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies117 X) else if h6 : i.val < 119 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨118, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies118 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨119, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies119 X) else if h4 : i.val < 124 then if h5 : i.val < 122 then if h6 : i.val < 121 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨120, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies120 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨121, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies121 X) else if h6 : i.val < 123 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨122, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies122 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨123, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies123 X) else if h5 : i.val < 126 then if h6 : i.val < 125 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨124, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies124 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨125, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies125 X) else if h6 : i.val < 127 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨126, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies126 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨127, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies127 X)
private theorem topology_satisfies_chunk1 (X : Type u) [TopologicalSpace X] (i : Fin 753) (hlo : 128 ≤ i.val) (hhi : i.val < 256) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 192 then if h1 : i.val < 160 then if h2 : i.val < 144 then if h3 : i.val < 136 then if h4 : i.val < 132 then if h5 : i.val < 130 then if h6 : i.val < 129 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨128, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies128 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨129, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies129 X) else if h6 : i.val < 131 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨130, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies130 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨131, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies131 X) else if h5 : i.val < 134 then if h6 : i.val < 133 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨132, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies132 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨133, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies133 X) else if h6 : i.val < 135 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨134, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies134 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨135, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies135 X) else if h4 : i.val < 140 then if h5 : i.val < 138 then if h6 : i.val < 137 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨136, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies136 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨137, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies137 X) else if h6 : i.val < 139 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨138, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies138 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨139, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies139 X) else if h5 : i.val < 142 then if h6 : i.val < 141 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨140, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies140 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨141, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies141 X) else if h6 : i.val < 143 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨142, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies142 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨143, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies143 X) else if h3 : i.val < 152 then if h4 : i.val < 148 then if h5 : i.val < 146 then if h6 : i.val < 145 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨144, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies144 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨145, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies145 X) else if h6 : i.val < 147 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨146, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies146 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨147, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies147 X) else if h5 : i.val < 150 then if h6 : i.val < 149 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨148, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies148 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨149, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies149 X) else if h6 : i.val < 151 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨150, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies150 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨151, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies151 X) else if h4 : i.val < 156 then if h5 : i.val < 154 then if h6 : i.val < 153 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨152, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies152 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨153, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies153 X) else if h6 : i.val < 155 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨154, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies154 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨155, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies155 X) else if h5 : i.val < 158 then if h6 : i.val < 157 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨156, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies156 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨157, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies157 X) else if h6 : i.val < 159 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨158, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies158 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨159, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies159 X) else if h2 : i.val < 176 then if h3 : i.val < 168 then if h4 : i.val < 164 then if h5 : i.val < 162 then if h6 : i.val < 161 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨160, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies160 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨161, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies161 X) else if h6 : i.val < 163 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨162, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies162 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨163, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies163 X) else if h5 : i.val < 166 then if h6 : i.val < 165 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨164, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies164 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨165, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies165 X) else if h6 : i.val < 167 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨166, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies166 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨167, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies167 X) else if h4 : i.val < 172 then if h5 : i.val < 170 then if h6 : i.val < 169 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨168, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies168 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨169, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies169 X) else if h6 : i.val < 171 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨170, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies170 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨171, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies171 X) else if h5 : i.val < 174 then if h6 : i.val < 173 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨172, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies172 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨173, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies173 X) else if h6 : i.val < 175 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨174, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies174 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨175, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies175 X) else if h3 : i.val < 184 then if h4 : i.val < 180 then if h5 : i.val < 178 then if h6 : i.val < 177 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨176, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies176 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨177, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies177 X) else if h6 : i.val < 179 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨178, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies178 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨179, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies179 X) else if h5 : i.val < 182 then if h6 : i.val < 181 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨180, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies180 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨181, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies181 X) else if h6 : i.val < 183 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨182, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies182 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨183, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies183 X) else if h4 : i.val < 188 then if h5 : i.val < 186 then if h6 : i.val < 185 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨184, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies184 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨185, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies185 X) else if h6 : i.val < 187 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨186, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies186 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨187, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies187 X) else if h5 : i.val < 190 then if h6 : i.val < 189 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨188, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies188 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨189, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies189 X) else if h6 : i.val < 191 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨190, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies190 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨191, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies191 X) else if h1 : i.val < 224 then if h2 : i.val < 208 then if h3 : i.val < 200 then if h4 : i.val < 196 then if h5 : i.val < 194 then if h6 : i.val < 193 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨192, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies192 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨193, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies193 X) else if h6 : i.val < 195 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨194, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies194 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨195, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies195 X) else if h5 : i.val < 198 then if h6 : i.val < 197 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨196, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies196 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨197, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies197 X) else if h6 : i.val < 199 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨198, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies198 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨199, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies199 X) else if h4 : i.val < 204 then if h5 : i.val < 202 then if h6 : i.val < 201 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨200, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies200 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨201, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies201 X) else if h6 : i.val < 203 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨202, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies202 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨203, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies203 X) else if h5 : i.val < 206 then if h6 : i.val < 205 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨204, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies204 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨205, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies205 X) else if h6 : i.val < 207 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨206, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies206 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨207, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies207 X) else if h3 : i.val < 216 then if h4 : i.val < 212 then if h5 : i.val < 210 then if h6 : i.val < 209 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨208, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies208 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨209, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies209 X) else if h6 : i.val < 211 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨210, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies210 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨211, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies211 X) else if h5 : i.val < 214 then if h6 : i.val < 213 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨212, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies212 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨213, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies213 X) else if h6 : i.val < 215 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨214, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies214 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨215, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies215 X) else if h4 : i.val < 220 then if h5 : i.val < 218 then if h6 : i.val < 217 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨216, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies216 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨217, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies217 X) else if h6 : i.val < 219 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨218, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies218 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨219, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies219 X) else if h5 : i.val < 222 then if h6 : i.val < 221 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨220, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies220 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨221, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies221 X) else if h6 : i.val < 223 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨222, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies222 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨223, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies223 X) else if h2 : i.val < 240 then if h3 : i.val < 232 then if h4 : i.val < 228 then if h5 : i.val < 226 then if h6 : i.val < 225 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨224, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies224 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨225, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies225 X) else if h6 : i.val < 227 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨226, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies226 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨227, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies227 X) else if h5 : i.val < 230 then if h6 : i.val < 229 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨228, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies228 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨229, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies229 X) else if h6 : i.val < 231 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨230, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies230 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨231, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies231 X) else if h4 : i.val < 236 then if h5 : i.val < 234 then if h6 : i.val < 233 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨232, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies232 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨233, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies233 X) else if h6 : i.val < 235 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨234, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies234 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨235, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies235 X) else if h5 : i.val < 238 then if h6 : i.val < 237 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨236, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies236 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨237, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies237 X) else if h6 : i.val < 239 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨238, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies238 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨239, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies239 X) else if h3 : i.val < 248 then if h4 : i.val < 244 then if h5 : i.val < 242 then if h6 : i.val < 241 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨240, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies240 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨241, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies241 X) else if h6 : i.val < 243 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨242, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies242 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨243, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies243 X) else if h5 : i.val < 246 then if h6 : i.val < 245 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨244, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies244 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨245, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies245 X) else if h6 : i.val < 247 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨246, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies246 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨247, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies247 X) else if h4 : i.val < 252 then if h5 : i.val < 250 then if h6 : i.val < 249 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨248, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies248 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨249, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies249 X) else if h6 : i.val < 251 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨250, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies250 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨251, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies251 X) else if h5 : i.val < 254 then if h6 : i.val < 253 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨252, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies252 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨253, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies253 X) else if h6 : i.val < 255 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨254, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies254 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨255, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies255 X)
private theorem topology_satisfies_chunk2 (X : Type u) [TopologicalSpace X] (i : Fin 753) (hlo : 256 ≤ i.val) (hhi : i.val < 384) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 320 then if h1 : i.val < 288 then if h2 : i.val < 272 then if h3 : i.val < 264 then if h4 : i.val < 260 then if h5 : i.val < 258 then if h6 : i.val < 257 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨256, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies256 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨257, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies257 X) else if h6 : i.val < 259 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨258, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies258 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨259, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies259 X) else if h5 : i.val < 262 then if h6 : i.val < 261 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨260, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies260 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨261, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies261 X) else if h6 : i.val < 263 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨262, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies262 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨263, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies263 X) else if h4 : i.val < 268 then if h5 : i.val < 266 then if h6 : i.val < 265 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨264, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies264 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨265, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies265 X) else if h6 : i.val < 267 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨266, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies266 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨267, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies267 X) else if h5 : i.val < 270 then if h6 : i.val < 269 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨268, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies268 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨269, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies269 X) else if h6 : i.val < 271 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨270, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies270 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨271, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies271 X) else if h3 : i.val < 280 then if h4 : i.val < 276 then if h5 : i.val < 274 then if h6 : i.val < 273 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨272, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies272 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨273, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies273 X) else if h6 : i.val < 275 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨274, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies274 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨275, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies275 X) else if h5 : i.val < 278 then if h6 : i.val < 277 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨276, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies276 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨277, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies277 X) else if h6 : i.val < 279 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨278, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies278 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨279, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies279 X) else if h4 : i.val < 284 then if h5 : i.val < 282 then if h6 : i.val < 281 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨280, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies280 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨281, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies281 X) else if h6 : i.val < 283 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨282, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies282 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨283, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies283 X) else if h5 : i.val < 286 then if h6 : i.val < 285 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨284, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies284 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨285, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies285 X) else if h6 : i.val < 287 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨286, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies286 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨287, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies287 X) else if h2 : i.val < 304 then if h3 : i.val < 296 then if h4 : i.val < 292 then if h5 : i.val < 290 then if h6 : i.val < 289 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨288, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies288 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨289, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies289 X) else if h6 : i.val < 291 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨290, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies290 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨291, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies291 X) else if h5 : i.val < 294 then if h6 : i.val < 293 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨292, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies292 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨293, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies293 X) else if h6 : i.val < 295 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨294, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies294 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨295, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies295 X) else if h4 : i.val < 300 then if h5 : i.val < 298 then if h6 : i.val < 297 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨296, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies296 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨297, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies297 X) else if h6 : i.val < 299 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨298, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies298 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨299, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies299 X) else if h5 : i.val < 302 then if h6 : i.val < 301 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨300, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies300 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨301, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies301 X) else if h6 : i.val < 303 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨302, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies302 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨303, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies303 X) else if h3 : i.val < 312 then if h4 : i.val < 308 then if h5 : i.val < 306 then if h6 : i.val < 305 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨304, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies304 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨305, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies305 X) else if h6 : i.val < 307 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨306, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies306 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨307, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies307 X) else if h5 : i.val < 310 then if h6 : i.val < 309 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨308, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies308 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨309, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies309 X) else if h6 : i.val < 311 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨310, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies310 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨311, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies311 X) else if h4 : i.val < 316 then if h5 : i.val < 314 then if h6 : i.val < 313 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨312, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies312 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨313, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies313 X) else if h6 : i.val < 315 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨314, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies314 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨315, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies315 X) else if h5 : i.val < 318 then if h6 : i.val < 317 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨316, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies316 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨317, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies317 X) else if h6 : i.val < 319 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨318, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies318 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨319, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies319 X) else if h1 : i.val < 352 then if h2 : i.val < 336 then if h3 : i.val < 328 then if h4 : i.val < 324 then if h5 : i.val < 322 then if h6 : i.val < 321 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨320, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies320 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨321, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies321 X) else if h6 : i.val < 323 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨322, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies322 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨323, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies323 X) else if h5 : i.val < 326 then if h6 : i.val < 325 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨324, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies324 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨325, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies325 X) else if h6 : i.val < 327 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨326, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies326 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨327, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies327 X) else if h4 : i.val < 332 then if h5 : i.val < 330 then if h6 : i.val < 329 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨328, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies328 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨329, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies329 X) else if h6 : i.val < 331 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨330, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies330 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨331, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies331 X) else if h5 : i.val < 334 then if h6 : i.val < 333 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨332, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies332 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨333, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies333 X) else if h6 : i.val < 335 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨334, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies334 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨335, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies335 X) else if h3 : i.val < 344 then if h4 : i.val < 340 then if h5 : i.val < 338 then if h6 : i.val < 337 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨336, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies336 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨337, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies337 X) else if h6 : i.val < 339 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨338, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies338 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨339, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies339 X) else if h5 : i.val < 342 then if h6 : i.val < 341 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨340, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies340 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨341, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies341 X) else if h6 : i.val < 343 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨342, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies342 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨343, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies343 X) else if h4 : i.val < 348 then if h5 : i.val < 346 then if h6 : i.val < 345 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨344, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies344 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨345, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies345 X) else if h6 : i.val < 347 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨346, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies346 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨347, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies347 X) else if h5 : i.val < 350 then if h6 : i.val < 349 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨348, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies348 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨349, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies349 X) else if h6 : i.val < 351 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨350, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies350 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨351, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies351 X) else if h2 : i.val < 368 then if h3 : i.val < 360 then if h4 : i.val < 356 then if h5 : i.val < 354 then if h6 : i.val < 353 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨352, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies352 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨353, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies353 X) else if h6 : i.val < 355 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨354, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies354 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨355, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies355 X) else if h5 : i.val < 358 then if h6 : i.val < 357 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨356, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies356 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨357, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies357 X) else if h6 : i.val < 359 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨358, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies358 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨359, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies359 X) else if h4 : i.val < 364 then if h5 : i.val < 362 then if h6 : i.val < 361 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨360, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies360 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨361, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies361 X) else if h6 : i.val < 363 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨362, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies362 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨363, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies363 X) else if h5 : i.val < 366 then if h6 : i.val < 365 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨364, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies364 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨365, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies365 X) else if h6 : i.val < 367 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨366, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies366 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨367, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies367 X) else if h3 : i.val < 376 then if h4 : i.val < 372 then if h5 : i.val < 370 then if h6 : i.val < 369 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨368, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies368 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨369, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies369 X) else if h6 : i.val < 371 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨370, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies370 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨371, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies371 X) else if h5 : i.val < 374 then if h6 : i.val < 373 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨372, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies372 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨373, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies373 X) else if h6 : i.val < 375 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨374, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies374 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨375, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies375 X) else if h4 : i.val < 380 then if h5 : i.val < 378 then if h6 : i.val < 377 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨376, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies376 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨377, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies377 X) else if h6 : i.val < 379 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨378, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies378 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨379, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies379 X) else if h5 : i.val < 382 then if h6 : i.val < 381 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨380, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies380 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨381, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies381 X) else if h6 : i.val < 383 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨382, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies382 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨383, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies383 X)
private theorem topology_satisfies_chunk3 (X : Type u) [TopologicalSpace X] (i : Fin 753) (hlo : 384 ≤ i.val) (hhi : i.val < 512) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 448 then if h1 : i.val < 416 then if h2 : i.val < 400 then if h3 : i.val < 392 then if h4 : i.val < 388 then if h5 : i.val < 386 then if h6 : i.val < 385 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨384, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies384 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨385, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies385 X) else if h6 : i.val < 387 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨386, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies386 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨387, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies387 X) else if h5 : i.val < 390 then if h6 : i.val < 389 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨388, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies388 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨389, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies389 X) else if h6 : i.val < 391 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨390, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies390 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨391, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies391 X) else if h4 : i.val < 396 then if h5 : i.val < 394 then if h6 : i.val < 393 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨392, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies392 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨393, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies393 X) else if h6 : i.val < 395 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨394, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies394 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨395, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies395 X) else if h5 : i.val < 398 then if h6 : i.val < 397 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨396, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies396 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨397, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies397 X) else if h6 : i.val < 399 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨398, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies398 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨399, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies399 X) else if h3 : i.val < 408 then if h4 : i.val < 404 then if h5 : i.val < 402 then if h6 : i.val < 401 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨400, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies400 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨401, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies401 X) else if h6 : i.val < 403 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨402, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies402 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨403, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies403 X) else if h5 : i.val < 406 then if h6 : i.val < 405 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨404, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies404 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨405, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies405 X) else if h6 : i.val < 407 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨406, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies406 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨407, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies407 X) else if h4 : i.val < 412 then if h5 : i.val < 410 then if h6 : i.val < 409 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨408, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies408 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨409, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies409 X) else if h6 : i.val < 411 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨410, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies410 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨411, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies411 X) else if h5 : i.val < 414 then if h6 : i.val < 413 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨412, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies412 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨413, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies413 X) else if h6 : i.val < 415 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨414, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies414 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨415, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies415 X) else if h2 : i.val < 432 then if h3 : i.val < 424 then if h4 : i.val < 420 then if h5 : i.val < 418 then if h6 : i.val < 417 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨416, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies416 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨417, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies417 X) else if h6 : i.val < 419 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨418, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies418 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨419, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies419 X) else if h5 : i.val < 422 then if h6 : i.val < 421 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨420, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies420 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨421, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies421 X) else if h6 : i.val < 423 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨422, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies422 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨423, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies423 X) else if h4 : i.val < 428 then if h5 : i.val < 426 then if h6 : i.val < 425 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨424, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies424 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨425, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies425 X) else if h6 : i.val < 427 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨426, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies426 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨427, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies427 X) else if h5 : i.val < 430 then if h6 : i.val < 429 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨428, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies428 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨429, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies429 X) else if h6 : i.val < 431 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨430, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies430 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨431, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies431 X) else if h3 : i.val < 440 then if h4 : i.val < 436 then if h5 : i.val < 434 then if h6 : i.val < 433 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨432, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies432 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨433, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies433 X) else if h6 : i.val < 435 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨434, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies434 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨435, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies435 X) else if h5 : i.val < 438 then if h6 : i.val < 437 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨436, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies436 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨437, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies437 X) else if h6 : i.val < 439 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨438, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies438 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨439, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies439 X) else if h4 : i.val < 444 then if h5 : i.val < 442 then if h6 : i.val < 441 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨440, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies440 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨441, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies441 X) else if h6 : i.val < 443 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨442, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies442 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨443, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies443 X) else if h5 : i.val < 446 then if h6 : i.val < 445 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨444, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies444 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨445, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies445 X) else if h6 : i.val < 447 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨446, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies446 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨447, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies447 X) else if h1 : i.val < 480 then if h2 : i.val < 464 then if h3 : i.val < 456 then if h4 : i.val < 452 then if h5 : i.val < 450 then if h6 : i.val < 449 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨448, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies448 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨449, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies449 X) else if h6 : i.val < 451 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨450, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies450 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨451, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies451 X) else if h5 : i.val < 454 then if h6 : i.val < 453 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨452, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies452 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨453, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies453 X) else if h6 : i.val < 455 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨454, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies454 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨455, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies455 X) else if h4 : i.val < 460 then if h5 : i.val < 458 then if h6 : i.val < 457 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨456, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies456 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨457, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies457 X) else if h6 : i.val < 459 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨458, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies458 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨459, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies459 X) else if h5 : i.val < 462 then if h6 : i.val < 461 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨460, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies460 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨461, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies461 X) else if h6 : i.val < 463 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨462, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies462 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨463, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies463 X) else if h3 : i.val < 472 then if h4 : i.val < 468 then if h5 : i.val < 466 then if h6 : i.val < 465 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨464, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies464 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨465, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies465 X) else if h6 : i.val < 467 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨466, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies466 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨467, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies467 X) else if h5 : i.val < 470 then if h6 : i.val < 469 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨468, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies468 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨469, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies469 X) else if h6 : i.val < 471 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨470, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies470 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨471, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies471 X) else if h4 : i.val < 476 then if h5 : i.val < 474 then if h6 : i.val < 473 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨472, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies472 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨473, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies473 X) else if h6 : i.val < 475 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨474, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies474 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨475, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies475 X) else if h5 : i.val < 478 then if h6 : i.val < 477 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨476, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies476 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨477, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies477 X) else if h6 : i.val < 479 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨478, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies478 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨479, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies479 X) else if h2 : i.val < 496 then if h3 : i.val < 488 then if h4 : i.val < 484 then if h5 : i.val < 482 then if h6 : i.val < 481 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨480, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies480 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨481, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies481 X) else if h6 : i.val < 483 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨482, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies482 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨483, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies483 X) else if h5 : i.val < 486 then if h6 : i.val < 485 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨484, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies484 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨485, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies485 X) else if h6 : i.val < 487 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨486, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies486 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨487, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies487 X) else if h4 : i.val < 492 then if h5 : i.val < 490 then if h6 : i.val < 489 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨488, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies488 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨489, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies489 X) else if h6 : i.val < 491 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨490, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies490 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨491, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies491 X) else if h5 : i.val < 494 then if h6 : i.val < 493 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨492, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies492 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨493, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies493 X) else if h6 : i.val < 495 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨494, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies494 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨495, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies495 X) else if h3 : i.val < 504 then if h4 : i.val < 500 then if h5 : i.val < 498 then if h6 : i.val < 497 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨496, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies496 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨497, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies497 X) else if h6 : i.val < 499 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨498, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies498 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨499, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies499 X) else if h5 : i.val < 502 then if h6 : i.val < 501 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨500, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies500 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨501, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies501 X) else if h6 : i.val < 503 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨502, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies502 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨503, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies503 X) else if h4 : i.val < 508 then if h5 : i.val < 506 then if h6 : i.val < 505 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨504, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies504 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨505, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies505 X) else if h6 : i.val < 507 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨506, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies506 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨507, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies507 X) else if h5 : i.val < 510 then if h6 : i.val < 509 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨508, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies508 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨509, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies509 X) else if h6 : i.val < 511 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨510, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies510 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨511, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies511 X)
private theorem topology_satisfies_chunk4 (X : Type u) [TopologicalSpace X] (i : Fin 753) (hlo : 512 ≤ i.val) (hhi : i.val < 640) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 576 then if h1 : i.val < 544 then if h2 : i.val < 528 then if h3 : i.val < 520 then if h4 : i.val < 516 then if h5 : i.val < 514 then if h6 : i.val < 513 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨512, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies512 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨513, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies513 X) else if h6 : i.val < 515 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨514, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies514 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨515, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies515 X) else if h5 : i.val < 518 then if h6 : i.val < 517 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨516, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies516 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨517, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies517 X) else if h6 : i.val < 519 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨518, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies518 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨519, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies519 X) else if h4 : i.val < 524 then if h5 : i.val < 522 then if h6 : i.val < 521 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨520, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies520 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨521, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies521 X) else if h6 : i.val < 523 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨522, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies522 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨523, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies523 X) else if h5 : i.val < 526 then if h6 : i.val < 525 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨524, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies524 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨525, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies525 X) else if h6 : i.val < 527 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨526, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies526 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨527, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies527 X) else if h3 : i.val < 536 then if h4 : i.val < 532 then if h5 : i.val < 530 then if h6 : i.val < 529 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨528, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies528 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨529, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies529 X) else if h6 : i.val < 531 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨530, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies530 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨531, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies531 X) else if h5 : i.val < 534 then if h6 : i.val < 533 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨532, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies532 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨533, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies533 X) else if h6 : i.val < 535 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨534, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies534 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨535, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies535 X) else if h4 : i.val < 540 then if h5 : i.val < 538 then if h6 : i.val < 537 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨536, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies536 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨537, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies537 X) else if h6 : i.val < 539 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨538, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies538 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨539, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies539 X) else if h5 : i.val < 542 then if h6 : i.val < 541 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨540, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies540 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨541, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies541 X) else if h6 : i.val < 543 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨542, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies542 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨543, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies543 X) else if h2 : i.val < 560 then if h3 : i.val < 552 then if h4 : i.val < 548 then if h5 : i.val < 546 then if h6 : i.val < 545 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨544, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies544 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨545, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies545 X) else if h6 : i.val < 547 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨546, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies546 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨547, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies547 X) else if h5 : i.val < 550 then if h6 : i.val < 549 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨548, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies548 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨549, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies549 X) else if h6 : i.val < 551 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨550, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies550 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨551, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies551 X) else if h4 : i.val < 556 then if h5 : i.val < 554 then if h6 : i.val < 553 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨552, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies552 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨553, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies553 X) else if h6 : i.val < 555 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨554, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies554 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨555, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies555 X) else if h5 : i.val < 558 then if h6 : i.val < 557 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨556, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies556 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨557, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies557 X) else if h6 : i.val < 559 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨558, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies558 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨559, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies559 X) else if h3 : i.val < 568 then if h4 : i.val < 564 then if h5 : i.val < 562 then if h6 : i.val < 561 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨560, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies560 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨561, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies561 X) else if h6 : i.val < 563 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨562, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies562 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨563, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies563 X) else if h5 : i.val < 566 then if h6 : i.val < 565 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨564, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies564 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨565, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies565 X) else if h6 : i.val < 567 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨566, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies566 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨567, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies567 X) else if h4 : i.val < 572 then if h5 : i.val < 570 then if h6 : i.val < 569 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨568, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies568 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨569, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies569 X) else if h6 : i.val < 571 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨570, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies570 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨571, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies571 X) else if h5 : i.val < 574 then if h6 : i.val < 573 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨572, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies572 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨573, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies573 X) else if h6 : i.val < 575 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨574, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies574 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨575, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies575 X) else if h1 : i.val < 608 then if h2 : i.val < 592 then if h3 : i.val < 584 then if h4 : i.val < 580 then if h5 : i.val < 578 then if h6 : i.val < 577 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨576, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies576 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨577, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies577 X) else if h6 : i.val < 579 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨578, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies578 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨579, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies579 X) else if h5 : i.val < 582 then if h6 : i.val < 581 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨580, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies580 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨581, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies581 X) else if h6 : i.val < 583 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨582, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies582 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨583, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies583 X) else if h4 : i.val < 588 then if h5 : i.val < 586 then if h6 : i.val < 585 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨584, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies584 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨585, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies585 X) else if h6 : i.val < 587 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨586, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies586 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨587, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies587 X) else if h5 : i.val < 590 then if h6 : i.val < 589 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨588, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies588 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨589, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies589 X) else if h6 : i.val < 591 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨590, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies590 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨591, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies591 X) else if h3 : i.val < 600 then if h4 : i.val < 596 then if h5 : i.val < 594 then if h6 : i.val < 593 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨592, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies592 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨593, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies593 X) else if h6 : i.val < 595 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨594, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies594 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨595, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies595 X) else if h5 : i.val < 598 then if h6 : i.val < 597 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨596, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies596 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨597, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies597 X) else if h6 : i.val < 599 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨598, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies598 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨599, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies599 X) else if h4 : i.val < 604 then if h5 : i.val < 602 then if h6 : i.val < 601 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨600, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies600 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨601, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies601 X) else if h6 : i.val < 603 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨602, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies602 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨603, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies603 X) else if h5 : i.val < 606 then if h6 : i.val < 605 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨604, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies604 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨605, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies605 X) else if h6 : i.val < 607 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨606, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies606 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨607, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies607 X) else if h2 : i.val < 624 then if h3 : i.val < 616 then if h4 : i.val < 612 then if h5 : i.val < 610 then if h6 : i.val < 609 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨608, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies608 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨609, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies609 X) else if h6 : i.val < 611 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨610, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies610 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨611, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies611 X) else if h5 : i.val < 614 then if h6 : i.val < 613 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨612, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies612 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨613, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies613 X) else if h6 : i.val < 615 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨614, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies614 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨615, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies615 X) else if h4 : i.val < 620 then if h5 : i.val < 618 then if h6 : i.val < 617 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨616, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies616 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨617, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies617 X) else if h6 : i.val < 619 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨618, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies618 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨619, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies619 X) else if h5 : i.val < 622 then if h6 : i.val < 621 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨620, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies620 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨621, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies621 X) else if h6 : i.val < 623 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨622, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies622 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨623, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies623 X) else if h3 : i.val < 632 then if h4 : i.val < 628 then if h5 : i.val < 626 then if h6 : i.val < 625 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨624, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies624 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨625, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies625 X) else if h6 : i.val < 627 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨626, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies626 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨627, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies627 X) else if h5 : i.val < 630 then if h6 : i.val < 629 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨628, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies628 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨629, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies629 X) else if h6 : i.val < 631 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨630, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies630 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨631, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies631 X) else if h4 : i.val < 636 then if h5 : i.val < 634 then if h6 : i.val < 633 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨632, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies632 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨633, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies633 X) else if h6 : i.val < 635 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨634, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies634 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨635, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies635 X) else if h5 : i.val < 638 then if h6 : i.val < 637 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨636, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies636 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨637, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies637 X) else if h6 : i.val < 639 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨638, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies638 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨639, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies639 X)
private theorem topology_satisfies_chunk5 (X : Type u) [TopologicalSpace X] (i : Fin 753) (hlo : 640 ≤ i.val) (hhi : i.val < 753) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 696 then if h1 : i.val < 668 then if h2 : i.val < 654 then if h3 : i.val < 647 then if h4 : i.val < 643 then if h5 : i.val < 641 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) hlo) : i = ⟨640, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies640 X) else if h6 : i.val < 642 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨641, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies641 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨642, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies642 X) else if h5 : i.val < 645 then if h6 : i.val < 644 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨643, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies643 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨644, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies644 X) else if h6 : i.val < 646 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨645, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies645 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨646, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies646 X) else if h4 : i.val < 650 then if h5 : i.val < 648 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨647, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies647 X) else if h6 : i.val < 649 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨648, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies648 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨649, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies649 X) else if h5 : i.val < 652 then if h6 : i.val < 651 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨650, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies650 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨651, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies651 X) else if h6 : i.val < 653 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨652, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies652 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨653, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies653 X) else if h3 : i.val < 661 then if h4 : i.val < 657 then if h5 : i.val < 655 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨654, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies654 X) else if h6 : i.val < 656 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨655, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies655 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨656, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies656 X) else if h5 : i.val < 659 then if h6 : i.val < 658 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨657, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies657 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨658, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies658 X) else if h6 : i.val < 660 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨659, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies659 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨660, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies660 X) else if h4 : i.val < 664 then if h5 : i.val < 662 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨661, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies661 X) else if h6 : i.val < 663 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨662, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies662 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨663, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies663 X) else if h5 : i.val < 666 then if h6 : i.val < 665 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨664, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies664 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨665, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies665 X) else if h6 : i.val < 667 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨666, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies666 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨667, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies667 X) else if h2 : i.val < 682 then if h3 : i.val < 675 then if h4 : i.val < 671 then if h5 : i.val < 669 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h1)) : i = ⟨668, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies668 X) else if h6 : i.val < 670 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨669, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies669 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨670, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies670 X) else if h5 : i.val < 673 then if h6 : i.val < 672 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨671, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies671 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨672, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies672 X) else if h6 : i.val < 674 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨673, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies673 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨674, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies674 X) else if h4 : i.val < 678 then if h5 : i.val < 676 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨675, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies675 X) else if h6 : i.val < 677 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨676, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies676 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨677, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies677 X) else if h5 : i.val < 680 then if h6 : i.val < 679 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨678, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies678 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨679, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies679 X) else if h6 : i.val < 681 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨680, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies680 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨681, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies681 X) else if h3 : i.val < 689 then if h4 : i.val < 685 then if h5 : i.val < 683 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨682, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies682 X) else if h6 : i.val < 684 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨683, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies683 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨684, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies684 X) else if h5 : i.val < 687 then if h6 : i.val < 686 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨685, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies685 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨686, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies686 X) else if h6 : i.val < 688 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨687, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies687 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨688, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies688 X) else if h4 : i.val < 692 then if h5 : i.val < 690 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨689, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies689 X) else if h6 : i.val < 691 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨690, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies690 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨691, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies691 X) else if h5 : i.val < 694 then if h6 : i.val < 693 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨692, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies692 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨693, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies693 X) else if h6 : i.val < 695 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨694, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies694 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨695, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies695 X) else if h1 : i.val < 724 then if h2 : i.val < 710 then if h3 : i.val < 703 then if h4 : i.val < 699 then if h5 : i.val < 697 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h0)) : i = ⟨696, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies696 X) else if h6 : i.val < 698 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨697, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies697 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨698, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies698 X) else if h5 : i.val < 701 then if h6 : i.val < 700 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨699, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies699 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨700, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies700 X) else if h6 : i.val < 702 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨701, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies701 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨702, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies702 X) else if h4 : i.val < 706 then if h5 : i.val < 704 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨703, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies703 X) else if h6 : i.val < 705 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨704, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies704 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨705, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies705 X) else if h5 : i.val < 708 then if h6 : i.val < 707 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨706, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies706 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨707, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies707 X) else if h6 : i.val < 709 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨708, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies708 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨709, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies709 X) else if h3 : i.val < 717 then if h4 : i.val < 713 then if h5 : i.val < 711 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨710, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies710 X) else if h6 : i.val < 712 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨711, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies711 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨712, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies712 X) else if h5 : i.val < 715 then if h6 : i.val < 714 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨713, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies713 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨714, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies714 X) else if h6 : i.val < 716 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨715, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies715 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨716, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies716 X) else if h4 : i.val < 720 then if h5 : i.val < 718 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨717, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies717 X) else if h6 : i.val < 719 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨718, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies718 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨719, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies719 X) else if h5 : i.val < 722 then if h6 : i.val < 721 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨720, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies720 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨721, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies721 X) else if h6 : i.val < 723 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨722, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies722 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨723, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies723 X) else if h2 : i.val < 738 then if h3 : i.val < 731 then if h4 : i.val < 727 then if h5 : i.val < 725 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h1)) : i = ⟨724, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies724 X) else if h6 : i.val < 726 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨725, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies725 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨726, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies726 X) else if h5 : i.val < 729 then if h6 : i.val < 728 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨727, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies727 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨728, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies728 X) else if h6 : i.val < 730 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨729, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies729 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨730, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies730 X) else if h4 : i.val < 734 then if h5 : i.val < 732 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨731, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies731 X) else if h6 : i.val < 733 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨732, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies732 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨733, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies733 X) else if h5 : i.val < 736 then if h6 : i.val < 735 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨734, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies734 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨735, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies735 X) else if h6 : i.val < 737 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨736, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies736 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨737, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies737 X) else if h3 : i.val < 745 then if h4 : i.val < 741 then if h5 : i.val < 739 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨738, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies738 X) else if h6 : i.val < 740 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨739, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies739 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨740, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies740 X) else if h5 : i.val < 743 then if h6 : i.val < 742 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨741, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies741 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨742, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies742 X) else if h6 : i.val < 744 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨743, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies743 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨744, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies744 X) else if h4 : i.val < 749 then if h5 : i.val < 747 then if h6 : i.val < 746 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨745, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies745 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨746, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies746 X) else if h6 : i.val < 748 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨747, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies747 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨748, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies748 X) else if h5 : i.val < 751 then if h6 : i.val < 750 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨749, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies749 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨750, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies750 X) else if h6 : i.val < 752 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨751, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies751 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨752, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies752 X)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem topology_satisfies (X : Type u) [TopologicalSpace X] : ∀ i, Satisfies (clauses i) (topologyRow X) := fun i ↦
  if h0 : i.val < 384 then if h1 : i.val < 128 then topology_satisfies_chunk0 X i (Nat.zero_le _) h1 else if h2 : i.val < 256 then topology_satisfies_chunk1 X i (Nat.not_lt.mp h1) h2 else topology_satisfies_chunk2 X i (Nat.not_lt.mp h2) h0 else if h1 : i.val < 512 then topology_satisfies_chunk3 X i (Nat.not_lt.mp h0) h1 else if h2 : i.val < 640 then topology_satisfies_chunk4 X i (Nat.not_lt.mp h1) h2 else topology_satisfies_chunk5 X i (Nat.not_lt.mp h2) i.isLt
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem topology_coverage (X : Type u) [TopologicalSpace X] : ∃ j, (fun i ↦ topologyRow X (projection i)) = candidates j :=
  coverage (topologyRow X) (topology_satisfies X)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
assert_standard_axioms topology_coverage
end TopologyByExample.Slices.ConnectednessSeparationCovering.Candidates
