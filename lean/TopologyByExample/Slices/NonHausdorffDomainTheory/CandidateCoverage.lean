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
import TopologyByExample.Theorems.CWComplexProperties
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
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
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
namespace TopologyByExample.Slices.NonHausdorffDomainTheory.Candidates
@[expose] section
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 0 of `rowValue` covering candidate indices `0` to `127`. -/
def rowValueChunk0 (i : Fin 1897) : Nat := (if i.val < 64 then (if i.val < 32 then (if i.val < 16 then (if i.val < 8 then (if i.val < 4 then (if i.val < 2 then (if i.val < 1 then 0 else 4194304) else (if i.val < 3 then 1048576 else 5242880)) else (if i.val < 6 then (if i.val < 5 then 3145728 else 7340032) else (if i.val < 7 then 524288 else 4718592))) else (if i.val < 12 then (if i.val < 10 then (if i.val < 9 then 3670016 else 7864320) else (if i.val < 11 then 32768 else 4227072)) else (if i.val < 14 then (if i.val < 13 then 1081344 else 5275648) else (if i.val < 15 then 3178496 else 7372800)))) else (if i.val < 24 then (if i.val < 20 then (if i.val < 18 then (if i.val < 17 then 557056 else 4751360) else (if i.val < 19 then 3702784 else 7897088)) else (if i.val < 22 then (if i.val < 21 then 4096 else 4198400) else (if i.val < 23 then 1052672 else 5246976))) else (if i.val < 28 then (if i.val < 26 then (if i.val < 25 then 3149824 else 7344128) else (if i.val < 27 then 528384 else 4722688)) else (if i.val < 30 then (if i.val < 29 then 3674112 else 7868416) else (if i.val < 31 then 36864 else 4231168))))) else (if i.val < 48 then (if i.val < 40 then (if i.val < 36 then (if i.val < 34 then (if i.val < 33 then 1085440 else 5279744) else (if i.val < 35 then 3182592 else 7376896)) else (if i.val < 38 then (if i.val < 37 then 561152 else 4755456) else (if i.val < 39 then 3706880 else 7901184))) else (if i.val < 44 then (if i.val < 42 then (if i.val < 41 then 2048 else 4196352) else (if i.val < 43 then 1050624 else 5244928)) else (if i.val < 46 then (if i.val < 45 then 3147776 else 7342080) else (if i.val < 47 then 526336 else 4720640)))) else (if i.val < 56 then (if i.val < 52 then (if i.val < 50 then (if i.val < 49 then 3672064 else 7866368) else (if i.val < 51 then 34816 else 4229120)) else (if i.val < 54 then (if i.val < 53 then 1083392 else 5277696) else (if i.val < 55 then 3180544 else 7374848))) else (if i.val < 60 then (if i.val < 58 then (if i.val < 57 then 559104 else 4753408) else (if i.val < 59 then 3704832 else 7899136)) else (if i.val < 62 then (if i.val < 61 then 10240 else 4204544) else (if i.val < 63 then 1058816 else 5253120)))))) else (if i.val < 96 then (if i.val < 80 then (if i.val < 72 then (if i.val < 68 then (if i.val < 66 then (if i.val < 65 then 3155968 else 7350272) else (if i.val < 67 then 534528 else 4728832)) else (if i.val < 70 then (if i.val < 69 then 3680256 else 7874560) else (if i.val < 71 then 43008 else 4237312))) else (if i.val < 76 then (if i.val < 74 then (if i.val < 73 then 1091584 else 5285888) else (if i.val < 75 then 3188736 else 7383040)) else (if i.val < 78 then (if i.val < 77 then 567296 else 4761600) else (if i.val < 79 then 3713024 else 7907328)))) else (if i.val < 88 then (if i.val < 84 then (if i.val < 82 then (if i.val < 81 then 26624 else 4220928) else (if i.val < 83 then 1075200 else 5269504)) else (if i.val < 86 then (if i.val < 85 then 3172352 else 7366656) else (if i.val < 87 then 550912 else 4745216))) else (if i.val < 92 then (if i.val < 90 then (if i.val < 89 then 3696640 else 7890944) else (if i.val < 91 then 59392 else 4253696)) else (if i.val < 94 then (if i.val < 93 then 1107968 else 5302272) else (if i.val < 95 then 3205120 else 7399424))))) else (if i.val < 112 then (if i.val < 104 then (if i.val < 100 then (if i.val < 98 then (if i.val < 97 then 583680 else 4777984) else (if i.val < 99 then 3729408 else 7923712)) else (if i.val < 102 then (if i.val < 101 then 6144 else 4200448) else (if i.val < 103 then 1054720 else 5249024))) else (if i.val < 108 then (if i.val < 106 then (if i.val < 105 then 3151872 else 7346176) else (if i.val < 107 then 530432 else 4724736)) else (if i.val < 110 then (if i.val < 109 then 3676160 else 7870464) else (if i.val < 111 then 38912 else 4233216)))) else (if i.val < 120 then (if i.val < 116 then (if i.val < 114 then (if i.val < 113 then 1087488 else 5281792) else (if i.val < 115 then 3184640 else 7378944)) else (if i.val < 118 then (if i.val < 117 then 563200 else 4757504) else (if i.val < 119 then 3708928 else 7903232))) else (if i.val < 124 then (if i.val < 122 then (if i.val < 121 then 14336 else 4208640) else (if i.val < 123 then 1062912 else 5257216)) else (if i.val < 126 then (if i.val < 125 then 3160064 else 7354368) else (if i.val < 127 then 538624 else 4732928)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 1 of `rowValue` covering candidate indices `128` to `255`. -/
def rowValueChunk1 (i : Fin 1897) : Nat := (if i.val < 192 then (if i.val < 160 then (if i.val < 144 then (if i.val < 136 then (if i.val < 132 then (if i.val < 130 then (if i.val < 129 then 3684352 else 7878656) else (if i.val < 131 then 47104 else 4241408)) else (if i.val < 134 then (if i.val < 133 then 1095680 else 5289984) else (if i.val < 135 then 3192832 else 7387136))) else (if i.val < 140 then (if i.val < 138 then (if i.val < 137 then 571392 else 4765696) else (if i.val < 139 then 3717120 else 7911424)) else (if i.val < 142 then (if i.val < 141 then 30720 else 4225024) else (if i.val < 143 then 1079296 else 5273600)))) else (if i.val < 152 then (if i.val < 148 then (if i.val < 146 then (if i.val < 145 then 3176448 else 7370752) else (if i.val < 147 then 555008 else 4749312)) else (if i.val < 150 then (if i.val < 149 then 3700736 else 7895040) else (if i.val < 151 then 63488 else 4257792))) else (if i.val < 156 then (if i.val < 154 then (if i.val < 153 then 1112064 else 5306368) else (if i.val < 155 then 3209216 else 7403520)) else (if i.val < 158 then (if i.val < 157 then 587776 else 4782080) else (if i.val < 159 then 3733504 else 7927808))))) else (if i.val < 176 then (if i.val < 168 then (if i.val < 164 then (if i.val < 162 then (if i.val < 161 then 129024 else 4323328) else (if i.val < 163 then 1177600 else 5371904)) else (if i.val < 166 then (if i.val < 165 then 653312 else 4847616) else (if i.val < 167 then 3799040 else 7993344))) else (if i.val < 172 then (if i.val < 170 then (if i.val < 169 then 11264 else 4205568) else (if i.val < 171 then 1059840 else 5254144)) else (if i.val < 174 then (if i.val < 173 then 3156992 else 7351296) else (if i.val < 175 then 3681280 else 7875584)))) else (if i.val < 184 then (if i.val < 180 then (if i.val < 178 then (if i.val < 177 then 44032 else 4238336) else (if i.val < 179 then 1092608 else 5286912)) else (if i.val < 182 then (if i.val < 181 then 3189760 else 7384064) else (if i.val < 183 then 3714048 else 7908352))) else (if i.val < 188 then (if i.val < 186 then (if i.val < 185 then 15360 else 4209664) else (if i.val < 187 then 1063936 else 5258240)) else (if i.val < 190 then (if i.val < 189 then 3161088 else 7355392) else (if i.val < 191 then 3685376 else 7879680)))))) else (if i.val < 224 then (if i.val < 208 then (if i.val < 200 then (if i.val < 196 then (if i.val < 194 then (if i.val < 193 then 48128 else 4242432) else (if i.val < 195 then 1096704 else 5291008)) else (if i.val < 198 then (if i.val < 197 then 3193856 else 7388160) else (if i.val < 199 then 3718144 else 7912448))) else (if i.val < 204 then (if i.val < 202 then (if i.val < 201 then 28160 else 4222464) else (if i.val < 203 then 1076736 else 5271040)) else (if i.val < 206 then (if i.val < 205 then 3173888 else 7368192) else (if i.val < 207 then 3698176 else 7892480)))) else (if i.val < 216 then (if i.val < 212 then (if i.val < 210 then (if i.val < 209 then 60928 else 4255232) else (if i.val < 211 then 1109504 else 5303808)) else (if i.val < 214 then (if i.val < 213 then 3206656 else 7400960) else (if i.val < 215 then 3730944 else 7925248))) else (if i.val < 220 then (if i.val < 218 then (if i.val < 217 then 32256 else 4226560) else (if i.val < 219 then 1080832 else 5275136)) else (if i.val < 222 then (if i.val < 221 then 3177984 else 7372288) else (if i.val < 223 then 3702272 else 7896576))))) else (if i.val < 240 then (if i.val < 232 then (if i.val < 228 then (if i.val < 226 then (if i.val < 225 then 65024 else 4259328) else (if i.val < 227 then 1113600 else 5307904)) else (if i.val < 230 then (if i.val < 229 then 3210752 else 7405056) else (if i.val < 231 then 3735040 else 7929344))) else (if i.val < 236 then (if i.val < 234 then (if i.val < 233 then 130560 else 4324864) else (if i.val < 235 then 1179136 else 5373440)) else (if i.val < 238 then (if i.val < 237 then 3800576 else 7994880) else (if i.val < 239 then 256 else 4194560)))) else (if i.val < 248 then (if i.val < 244 then (if i.val < 242 then (if i.val < 241 then 1048832 else 5243136) else (if i.val < 243 then 3145984 else 7340288)) else (if i.val < 246 then (if i.val < 245 then 524544 else 4718848) else (if i.val < 247 then 3670272 else 7864576))) else (if i.val < 252 then (if i.val < 250 then (if i.val < 249 then 33024 else 4227328) else (if i.val < 251 then 1081600 else 5275904)) else (if i.val < 254 then (if i.val < 253 then 3178752 else 7373056) else (if i.val < 255 then 557312 else 4751616)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 2 of `rowValue` covering candidate indices `256` to `383`. -/
def rowValueChunk2 (i : Fin 1897) : Nat := (if i.val < 320 then (if i.val < 288 then (if i.val < 272 then (if i.val < 264 then (if i.val < 260 then (if i.val < 258 then (if i.val < 257 then 3703040 else 7897344) else (if i.val < 259 then 4352 else 4198656)) else (if i.val < 262 then (if i.val < 261 then 1052928 else 5247232) else (if i.val < 263 then 3150080 else 7344384))) else (if i.val < 268 then (if i.val < 266 then (if i.val < 265 then 528640 else 4722944) else (if i.val < 267 then 3674368 else 7868672)) else (if i.val < 270 then (if i.val < 269 then 37120 else 4231424) else (if i.val < 271 then 1085696 else 5280000)))) else (if i.val < 280 then (if i.val < 276 then (if i.val < 274 then (if i.val < 273 then 3182848 else 7377152) else (if i.val < 275 then 561408 else 4755712)) else (if i.val < 278 then (if i.val < 277 then 3707136 else 7901440) else (if i.val < 279 then 2304 else 4196608))) else (if i.val < 284 then (if i.val < 282 then (if i.val < 281 then 1050880 else 5245184) else (if i.val < 283 then 3148032 else 7342336)) else (if i.val < 286 then (if i.val < 285 then 526592 else 4720896) else (if i.val < 287 then 3672320 else 7866624))))) else (if i.val < 304 then (if i.val < 296 then (if i.val < 292 then (if i.val < 290 then (if i.val < 289 then 35072 else 4229376) else (if i.val < 291 then 1083648 else 5277952)) else (if i.val < 294 then (if i.val < 293 then 3180800 else 7375104) else (if i.val < 295 then 559360 else 4753664))) else (if i.val < 300 then (if i.val < 298 then (if i.val < 297 then 3705088 else 7899392) else (if i.val < 299 then 10496 else 4204800)) else (if i.val < 302 then (if i.val < 301 then 1059072 else 5253376) else (if i.val < 303 then 3156224 else 7350528)))) else (if i.val < 312 then (if i.val < 308 then (if i.val < 306 then (if i.val < 305 then 534784 else 4729088) else (if i.val < 307 then 3680512 else 7874816)) else (if i.val < 310 then (if i.val < 309 then 43264 else 4237568) else (if i.val < 311 then 1091840 else 5286144))) else (if i.val < 316 then (if i.val < 314 then (if i.val < 313 then 3188992 else 7383296) else (if i.val < 315 then 567552 else 4761856)) else (if i.val < 318 then (if i.val < 317 then 3713280 else 7907584) else (if i.val < 319 then 26880 else 4221184)))))) else (if i.val < 352 then (if i.val < 336 then (if i.val < 328 then (if i.val < 324 then (if i.val < 322 then (if i.val < 321 then 1075456 else 5269760) else (if i.val < 323 then 3172608 else 7366912)) else (if i.val < 326 then (if i.val < 325 then 551168 else 4745472) else (if i.val < 327 then 3696896 else 7891200))) else (if i.val < 332 then (if i.val < 330 then (if i.val < 329 then 59648 else 4253952) else (if i.val < 331 then 1108224 else 5302528)) else (if i.val < 334 then (if i.val < 333 then 3205376 else 7399680) else (if i.val < 335 then 583936 else 4778240)))) else (if i.val < 344 then (if i.val < 340 then (if i.val < 338 then (if i.val < 337 then 3729664 else 7923968) else (if i.val < 339 then 6400 else 4200704)) else (if i.val < 342 then (if i.val < 341 then 1054976 else 5249280) else (if i.val < 343 then 3152128 else 7346432))) else (if i.val < 348 then (if i.val < 346 then (if i.val < 345 then 530688 else 4724992) else (if i.val < 347 then 3676416 else 7870720)) else (if i.val < 350 then (if i.val < 349 then 39168 else 4233472) else (if i.val < 351 then 1087744 else 5282048))))) else (if i.val < 368 then (if i.val < 360 then (if i.val < 356 then (if i.val < 354 then (if i.val < 353 then 3184896 else 7379200) else (if i.val < 355 then 563456 else 4757760)) else (if i.val < 358 then (if i.val < 357 then 3709184 else 7903488) else (if i.val < 359 then 14592 else 4208896))) else (if i.val < 364 then (if i.val < 362 then (if i.val < 361 then 1063168 else 5257472) else (if i.val < 363 then 3160320 else 7354624)) else (if i.val < 366 then (if i.val < 365 then 538880 else 4733184) else (if i.val < 367 then 3684608 else 7878912)))) else (if i.val < 376 then (if i.val < 372 then (if i.val < 370 then (if i.val < 369 then 47360 else 4241664) else (if i.val < 371 then 1095936 else 5290240)) else (if i.val < 374 then (if i.val < 373 then 3193088 else 7387392) else (if i.val < 375 then 571648 else 4765952))) else (if i.val < 380 then (if i.val < 378 then (if i.val < 377 then 3717376 else 7911680) else (if i.val < 379 then 30976 else 4225280)) else (if i.val < 382 then (if i.val < 381 then 1079552 else 5273856) else (if i.val < 383 then 3176704 else 7371008)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 3 of `rowValue` covering candidate indices `384` to `511`. -/
def rowValueChunk3 (i : Fin 1897) : Nat := (if i.val < 448 then (if i.val < 416 then (if i.val < 400 then (if i.val < 392 then (if i.val < 388 then (if i.val < 386 then (if i.val < 385 then 555264 else 4749568) else (if i.val < 387 then 3700992 else 7895296)) else (if i.val < 390 then (if i.val < 389 then 63744 else 4258048) else (if i.val < 391 then 1112320 else 5306624))) else (if i.val < 396 then (if i.val < 394 then (if i.val < 393 then 3209472 else 7403776) else (if i.val < 395 then 588032 else 4782336)) else (if i.val < 398 then (if i.val < 397 then 3733760 else 7928064) else (if i.val < 399 then 129280 else 4323584)))) else (if i.val < 408 then (if i.val < 404 then (if i.val < 402 then (if i.val < 401 then 1177856 else 5372160) else (if i.val < 403 then 653568 else 4847872)) else (if i.val < 406 then (if i.val < 405 then 3799296 else 7993600) else (if i.val < 407 then 11520 else 4205824))) else (if i.val < 412 then (if i.val < 410 then (if i.val < 409 then 1060096 else 5254400) else (if i.val < 411 then 3157248 else 7351552)) else (if i.val < 414 then (if i.val < 413 then 3681536 else 7875840) else (if i.val < 415 then 44288 else 4238592))))) else (if i.val < 432 then (if i.val < 424 then (if i.val < 420 then (if i.val < 418 then (if i.val < 417 then 1092864 else 5287168) else (if i.val < 419 then 3190016 else 7384320)) else (if i.val < 422 then (if i.val < 421 then 3714304 else 7908608) else (if i.val < 423 then 15616 else 4209920))) else (if i.val < 428 then (if i.val < 426 then (if i.val < 425 then 1064192 else 5258496) else (if i.val < 427 then 3161344 else 7355648)) else (if i.val < 430 then (if i.val < 429 then 3685632 else 7879936) else (if i.val < 431 then 48384 else 4242688)))) else (if i.val < 440 then (if i.val < 436 then (if i.val < 434 then (if i.val < 433 then 1096960 else 5291264) else (if i.val < 435 then 3194112 else 7388416)) else (if i.val < 438 then (if i.val < 437 then 3718400 else 7912704) else (if i.val < 439 then 28416 else 4222720))) else (if i.val < 444 then (if i.val < 442 then (if i.val < 441 then 1076992 else 5271296) else (if i.val < 443 then 3174144 else 7368448)) else (if i.val < 446 then (if i.val < 445 then 3698432 else 7892736) else (if i.val < 447 then 61184 else 4255488)))))) else (if i.val < 480 then (if i.val < 464 then (if i.val < 456 then (if i.val < 452 then (if i.val < 450 then (if i.val < 449 then 1109760 else 5304064) else (if i.val < 451 then 3206912 else 7401216)) else (if i.val < 454 then (if i.val < 453 then 3731200 else 7925504) else (if i.val < 455 then 32512 else 4226816))) else (if i.val < 460 then (if i.val < 458 then (if i.val < 457 then 1081088 else 5275392) else (if i.val < 459 then 3178240 else 7372544)) else (if i.val < 462 then (if i.val < 461 then 3702528 else 7896832) else (if i.val < 463 then 65280 else 4259584)))) else (if i.val < 472 then (if i.val < 468 then (if i.val < 466 then (if i.val < 465 then 1113856 else 5308160) else (if i.val < 467 then 3211008 else 7405312)) else (if i.val < 470 then (if i.val < 469 then 3735296 else 7929600) else (if i.val < 471 then 130816 else 4325120))) else (if i.val < 476 then (if i.val < 474 then (if i.val < 473 then 1179392 else 5373696) else (if i.val < 475 then 3800832 else 7995136)) else (if i.val < 478 then (if i.val < 477 then 16 else 4194320) else (if i.val < 479 then 1048592 else 5242896))))) else (if i.val < 496 then (if i.val < 488 then (if i.val < 484 then (if i.val < 482 then (if i.val < 481 then 3145744 else 7340048) else (if i.val < 483 then 524304 else 4718608)) else (if i.val < 486 then (if i.val < 485 then 3670032 else 7864336) else (if i.val < 487 then 32784 else 4227088))) else (if i.val < 492 then (if i.val < 490 then (if i.val < 489 then 1081360 else 5275664) else (if i.val < 491 then 3178512 else 7372816)) else (if i.val < 494 then (if i.val < 493 then 557072 else 4751376) else (if i.val < 495 then 3702800 else 7897104)))) else (if i.val < 504 then (if i.val < 500 then (if i.val < 498 then (if i.val < 497 then 4112 else 4198416) else (if i.val < 499 then 1052688 else 5246992)) else (if i.val < 502 then (if i.val < 501 then 3149840 else 7344144) else (if i.val < 503 then 528400 else 4722704))) else (if i.val < 508 then (if i.val < 506 then (if i.val < 505 then 3674128 else 7868432) else (if i.val < 507 then 36880 else 4231184)) else (if i.val < 510 then (if i.val < 509 then 1085456 else 5279760) else (if i.val < 511 then 3182608 else 7376912)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 4 of `rowValue` covering candidate indices `512` to `639`. -/
def rowValueChunk4 (i : Fin 1897) : Nat := (if i.val < 576 then (if i.val < 544 then (if i.val < 528 then (if i.val < 520 then (if i.val < 516 then (if i.val < 514 then (if i.val < 513 then 561168 else 4755472) else (if i.val < 515 then 3706896 else 7901200)) else (if i.val < 518 then (if i.val < 517 then 2064 else 4196368) else (if i.val < 519 then 1050640 else 5244944))) else (if i.val < 524 then (if i.val < 522 then (if i.val < 521 then 3147792 else 7342096) else (if i.val < 523 then 526352 else 4720656)) else (if i.val < 526 then (if i.val < 525 then 3672080 else 7866384) else (if i.val < 527 then 34832 else 4229136)))) else (if i.val < 536 then (if i.val < 532 then (if i.val < 530 then (if i.val < 529 then 1083408 else 5277712) else (if i.val < 531 then 3180560 else 7374864)) else (if i.val < 534 then (if i.val < 533 then 559120 else 4753424) else (if i.val < 535 then 3704848 else 7899152))) else (if i.val < 540 then (if i.val < 538 then (if i.val < 537 then 10256 else 4204560) else (if i.val < 539 then 1058832 else 5253136)) else (if i.val < 542 then (if i.val < 541 then 3155984 else 7350288) else (if i.val < 543 then 534544 else 4728848))))) else (if i.val < 560 then (if i.val < 552 then (if i.val < 548 then (if i.val < 546 then (if i.val < 545 then 3680272 else 7874576) else (if i.val < 547 then 43024 else 4237328)) else (if i.val < 550 then (if i.val < 549 then 1091600 else 5285904) else (if i.val < 551 then 3188752 else 7383056))) else (if i.val < 556 then (if i.val < 554 then (if i.val < 553 then 567312 else 4761616) else (if i.val < 555 then 3713040 else 7907344)) else (if i.val < 558 then (if i.val < 557 then 26640 else 4220944) else (if i.val < 559 then 1075216 else 5269520)))) else (if i.val < 568 then (if i.val < 564 then (if i.val < 562 then (if i.val < 561 then 3172368 else 7366672) else (if i.val < 563 then 550928 else 4745232)) else (if i.val < 566 then (if i.val < 565 then 3696656 else 7890960) else (if i.val < 567 then 59408 else 4253712))) else (if i.val < 572 then (if i.val < 570 then (if i.val < 569 then 1107984 else 5302288) else (if i.val < 571 then 3205136 else 7399440)) else (if i.val < 574 then (if i.val < 573 then 583696 else 4778000) else (if i.val < 575 then 3729424 else 7923728)))))) else (if i.val < 608 then (if i.val < 592 then (if i.val < 584 then (if i.val < 580 then (if i.val < 578 then (if i.val < 577 then 6160 else 4200464) else (if i.val < 579 then 1054736 else 5249040)) else (if i.val < 582 then (if i.val < 581 then 3151888 else 7346192) else (if i.val < 583 then 530448 else 4724752))) else (if i.val < 588 then (if i.val < 586 then (if i.val < 585 then 3676176 else 7870480) else (if i.val < 587 then 38928 else 4233232)) else (if i.val < 590 then (if i.val < 589 then 1087504 else 5281808) else (if i.val < 591 then 3184656 else 7378960)))) else (if i.val < 600 then (if i.val < 596 then (if i.val < 594 then (if i.val < 593 then 563216 else 4757520) else (if i.val < 595 then 3708944 else 7903248)) else (if i.val < 598 then (if i.val < 597 then 14352 else 4208656) else (if i.val < 599 then 1062928 else 5257232))) else (if i.val < 604 then (if i.val < 602 then (if i.val < 601 then 3160080 else 7354384) else (if i.val < 603 then 538640 else 4732944)) else (if i.val < 606 then (if i.val < 605 then 3684368 else 7878672) else (if i.val < 607 then 47120 else 4241424))))) else (if i.val < 624 then (if i.val < 616 then (if i.val < 612 then (if i.val < 610 then (if i.val < 609 then 1095696 else 5290000) else (if i.val < 611 then 3192848 else 7387152)) else (if i.val < 614 then (if i.val < 613 then 571408 else 4765712) else (if i.val < 615 then 3717136 else 7911440))) else (if i.val < 620 then (if i.val < 618 then (if i.val < 617 then 30736 else 4225040) else (if i.val < 619 then 1079312 else 5273616)) else (if i.val < 622 then (if i.val < 621 then 3176464 else 7370768) else (if i.val < 623 then 555024 else 4749328)))) else (if i.val < 632 then (if i.val < 628 then (if i.val < 626 then (if i.val < 625 then 3700752 else 7895056) else (if i.val < 627 then 63504 else 4257808)) else (if i.val < 630 then (if i.val < 629 then 1112080 else 5306384) else (if i.val < 631 then 3209232 else 7403536))) else (if i.val < 636 then (if i.val < 634 then (if i.val < 633 then 587792 else 4782096) else (if i.val < 635 then 3733520 else 7927824)) else (if i.val < 638 then (if i.val < 637 then 129040 else 4323344) else (if i.val < 639 then 1177616 else 5371920)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 5 of `rowValue` covering candidate indices `640` to `767`. -/
def rowValueChunk5 (i : Fin 1897) : Nat := (if i.val < 704 then (if i.val < 672 then (if i.val < 656 then (if i.val < 648 then (if i.val < 644 then (if i.val < 642 then (if i.val < 641 then 653328 else 4847632) else (if i.val < 643 then 3799056 else 7993360)) else (if i.val < 646 then (if i.val < 645 then 272 else 4194576) else (if i.val < 647 then 1048848 else 5243152))) else (if i.val < 652 then (if i.val < 650 then (if i.val < 649 then 3146000 else 7340304) else (if i.val < 651 then 524560 else 4718864)) else (if i.val < 654 then (if i.val < 653 then 3670288 else 7864592) else (if i.val < 655 then 33040 else 4227344)))) else (if i.val < 664 then (if i.val < 660 then (if i.val < 658 then (if i.val < 657 then 1081616 else 5275920) else (if i.val < 659 then 3178768 else 7373072)) else (if i.val < 662 then (if i.val < 661 then 557328 else 4751632) else (if i.val < 663 then 3703056 else 7897360))) else (if i.val < 668 then (if i.val < 666 then (if i.val < 665 then 4368 else 4198672) else (if i.val < 667 then 1052944 else 5247248)) else (if i.val < 670 then (if i.val < 669 then 3150096 else 7344400) else (if i.val < 671 then 528656 else 4722960))))) else (if i.val < 688 then (if i.val < 680 then (if i.val < 676 then (if i.val < 674 then (if i.val < 673 then 3674384 else 7868688) else (if i.val < 675 then 37136 else 4231440)) else (if i.val < 678 then (if i.val < 677 then 1085712 else 5280016) else (if i.val < 679 then 3182864 else 7377168))) else (if i.val < 684 then (if i.val < 682 then (if i.val < 681 then 561424 else 4755728) else (if i.val < 683 then 3707152 else 7901456)) else (if i.val < 686 then (if i.val < 685 then 2320 else 4196624) else (if i.val < 687 then 1050896 else 5245200)))) else (if i.val < 696 then (if i.val < 692 then (if i.val < 690 then (if i.val < 689 then 3148048 else 7342352) else (if i.val < 691 then 526608 else 4720912)) else (if i.val < 694 then (if i.val < 693 then 3672336 else 7866640) else (if i.val < 695 then 35088 else 4229392))) else (if i.val < 700 then (if i.val < 698 then (if i.val < 697 then 1083664 else 5277968) else (if i.val < 699 then 3180816 else 7375120)) else (if i.val < 702 then (if i.val < 701 then 559376 else 4753680) else (if i.val < 703 then 3705104 else 7899408)))))) else (if i.val < 736 then (if i.val < 720 then (if i.val < 712 then (if i.val < 708 then (if i.val < 706 then (if i.val < 705 then 10512 else 4204816) else (if i.val < 707 then 1059088 else 5253392)) else (if i.val < 710 then (if i.val < 709 then 3156240 else 7350544) else (if i.val < 711 then 534800 else 4729104))) else (if i.val < 716 then (if i.val < 714 then (if i.val < 713 then 3680528 else 7874832) else (if i.val < 715 then 43280 else 4237584)) else (if i.val < 718 then (if i.val < 717 then 1091856 else 5286160) else (if i.val < 719 then 3189008 else 7383312)))) else (if i.val < 728 then (if i.val < 724 then (if i.val < 722 then (if i.val < 721 then 567568 else 4761872) else (if i.val < 723 then 3713296 else 7907600)) else (if i.val < 726 then (if i.val < 725 then 26896 else 4221200) else (if i.val < 727 then 1075472 else 5269776))) else (if i.val < 732 then (if i.val < 730 then (if i.val < 729 then 3172624 else 7366928) else (if i.val < 731 then 551184 else 4745488)) else (if i.val < 734 then (if i.val < 733 then 3696912 else 7891216) else (if i.val < 735 then 59664 else 4253968))))) else (if i.val < 752 then (if i.val < 744 then (if i.val < 740 then (if i.val < 738 then (if i.val < 737 then 1108240 else 5302544) else (if i.val < 739 then 3205392 else 7399696)) else (if i.val < 742 then (if i.val < 741 then 583952 else 4778256) else (if i.val < 743 then 3729680 else 7923984))) else (if i.val < 748 then (if i.val < 746 then (if i.val < 745 then 6416 else 4200720) else (if i.val < 747 then 1054992 else 5249296)) else (if i.val < 750 then (if i.val < 749 then 3152144 else 7346448) else (if i.val < 751 then 530704 else 4725008)))) else (if i.val < 760 then (if i.val < 756 then (if i.val < 754 then (if i.val < 753 then 3676432 else 7870736) else (if i.val < 755 then 39184 else 4233488)) else (if i.val < 758 then (if i.val < 757 then 1087760 else 5282064) else (if i.val < 759 then 3184912 else 7379216))) else (if i.val < 764 then (if i.val < 762 then (if i.val < 761 then 563472 else 4757776) else (if i.val < 763 then 3709200 else 7903504)) else (if i.val < 766 then (if i.val < 765 then 14608 else 4208912) else (if i.val < 767 then 1063184 else 5257488)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 6 of `rowValue` covering candidate indices `768` to `895`. -/
def rowValueChunk6 (i : Fin 1897) : Nat := (if i.val < 832 then (if i.val < 800 then (if i.val < 784 then (if i.val < 776 then (if i.val < 772 then (if i.val < 770 then (if i.val < 769 then 3160336 else 7354640) else (if i.val < 771 then 538896 else 4733200)) else (if i.val < 774 then (if i.val < 773 then 3684624 else 7878928) else (if i.val < 775 then 47376 else 4241680))) else (if i.val < 780 then (if i.val < 778 then (if i.val < 777 then 1095952 else 5290256) else (if i.val < 779 then 3193104 else 7387408)) else (if i.val < 782 then (if i.val < 781 then 571664 else 4765968) else (if i.val < 783 then 3717392 else 7911696)))) else (if i.val < 792 then (if i.val < 788 then (if i.val < 786 then (if i.val < 785 then 30992 else 4225296) else (if i.val < 787 then 1079568 else 5273872)) else (if i.val < 790 then (if i.val < 789 then 3176720 else 7371024) else (if i.val < 791 then 555280 else 4749584))) else (if i.val < 796 then (if i.val < 794 then (if i.val < 793 then 3701008 else 7895312) else (if i.val < 795 then 63760 else 4258064)) else (if i.val < 798 then (if i.val < 797 then 1112336 else 5306640) else (if i.val < 799 then 3209488 else 7403792))))) else (if i.val < 816 then (if i.val < 808 then (if i.val < 804 then (if i.val < 802 then (if i.val < 801 then 588048 else 4782352) else (if i.val < 803 then 3733776 else 7928080)) else (if i.val < 806 then (if i.val < 805 then 129296 else 4323600) else (if i.val < 807 then 1177872 else 5372176))) else (if i.val < 812 then (if i.val < 810 then (if i.val < 809 then 653584 else 4847888) else (if i.val < 811 then 3799312 else 7993616)) else (if i.val < 814 then (if i.val < 813 then 48 else 4194352) else (if i.val < 815 then 1048624 else 5242928)))) else (if i.val < 824 then (if i.val < 820 then (if i.val < 818 then (if i.val < 817 then 3145776 else 7340080) else (if i.val < 819 then 524336 else 4718640)) else (if i.val < 822 then (if i.val < 821 then 3670064 else 7864368) else (if i.val < 823 then 32816 else 4227120))) else (if i.val < 828 then (if i.val < 826 then (if i.val < 825 then 1081392 else 5275696) else (if i.val < 827 then 3178544 else 7372848)) else (if i.val < 830 then (if i.val < 829 then 557104 else 4751408) else (if i.val < 831 then 3702832 else 7897136)))))) else (if i.val < 864 then (if i.val < 848 then (if i.val < 840 then (if i.val < 836 then (if i.val < 834 then (if i.val < 833 then 4144 else 4198448) else (if i.val < 835 then 1052720 else 5247024)) else (if i.val < 838 then (if i.val < 837 then 3149872 else 7344176) else (if i.val < 839 then 528432 else 4722736))) else (if i.val < 844 then (if i.val < 842 then (if i.val < 841 then 3674160 else 7868464) else (if i.val < 843 then 36912 else 4231216)) else (if i.val < 846 then (if i.val < 845 then 1085488 else 5279792) else (if i.val < 847 then 3182640 else 7376944)))) else (if i.val < 856 then (if i.val < 852 then (if i.val < 850 then (if i.val < 849 then 561200 else 4755504) else (if i.val < 851 then 3706928 else 7901232)) else (if i.val < 854 then (if i.val < 853 then 304 else 4194608) else (if i.val < 855 then 1048880 else 5243184))) else (if i.val < 860 then (if i.val < 858 then (if i.val < 857 then 3146032 else 7340336) else (if i.val < 859 then 524592 else 4718896)) else (if i.val < 862 then (if i.val < 861 then 3670320 else 7864624) else (if i.val < 863 then 33072 else 4227376))))) else (if i.val < 880 then (if i.val < 872 then (if i.val < 868 then (if i.val < 866 then (if i.val < 865 then 1081648 else 5275952) else (if i.val < 867 then 3178800 else 7373104)) else (if i.val < 870 then (if i.val < 869 then 557360 else 4751664) else (if i.val < 871 then 3703088 else 7897392))) else (if i.val < 876 then (if i.val < 874 then (if i.val < 873 then 4400 else 4198704) else (if i.val < 875 then 1052976 else 5247280)) else (if i.val < 878 then (if i.val < 877 then 3150128 else 7344432) else (if i.val < 879 then 528688 else 4722992)))) else (if i.val < 888 then (if i.val < 884 then (if i.val < 882 then (if i.val < 881 then 3674416 else 7868720) else (if i.val < 883 then 37168 else 4231472)) else (if i.val < 886 then (if i.val < 885 then 1085744 else 5280048) else (if i.val < 887 then 3182896 else 7377200))) else (if i.val < 892 then (if i.val < 890 then (if i.val < 889 then 561456 else 4755760) else (if i.val < 891 then 3707184 else 7901488)) else (if i.val < 894 then (if i.val < 893 then 112 else 4194416) else (if i.val < 895 then 1048688 else 5242992)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 7 of `rowValue` covering candidate indices `896` to `1023`. -/
def rowValueChunk7 (i : Fin 1897) : Nat := (if i.val < 960 then (if i.val < 928 then (if i.val < 912 then (if i.val < 904 then (if i.val < 900 then (if i.val < 898 then (if i.val < 897 then 3145840 else 7340144) else (if i.val < 899 then 524400 else 4718704)) else (if i.val < 902 then (if i.val < 901 then 3670128 else 7864432) else (if i.val < 903 then 32880 else 4227184))) else (if i.val < 908 then (if i.val < 906 then (if i.val < 905 then 1081456 else 5275760) else (if i.val < 907 then 3178608 else 7372912)) else (if i.val < 910 then (if i.val < 909 then 557168 else 4751472) else (if i.val < 911 then 3702896 else 7897200)))) else (if i.val < 920 then (if i.val < 916 then (if i.val < 914 then (if i.val < 913 then 4208 else 4198512) else (if i.val < 915 then 1052784 else 5247088)) else (if i.val < 918 then (if i.val < 917 then 3149936 else 7344240) else (if i.val < 919 then 528496 else 4722800))) else (if i.val < 924 then (if i.val < 922 then (if i.val < 921 then 3674224 else 7868528) else (if i.val < 923 then 36976 else 4231280)) else (if i.val < 926 then (if i.val < 925 then 1085552 else 5279856) else (if i.val < 927 then 3182704 else 7377008))))) else (if i.val < 944 then (if i.val < 936 then (if i.val < 932 then (if i.val < 930 then (if i.val < 929 then 561264 else 4755568) else (if i.val < 931 then 3706992 else 7901296)) else (if i.val < 934 then (if i.val < 933 then 4204656 else 5253232) else (if i.val < 935 then 7350384 else 4728944))) else (if i.val < 940 then (if i.val < 938 then (if i.val < 937 then 7874672 else 4237424) else (if i.val < 939 then 5286000 else 7383152)) else (if i.val < 942 then (if i.val < 941 then 4761712 else 7907440) else (if i.val < 943 then 4221040 else 5269616)))) else (if i.val < 952 then (if i.val < 948 then (if i.val < 946 then (if i.val < 945 then 7366768 else 4745328) else (if i.val < 947 then 7891056 else 4253808)) else (if i.val < 950 then (if i.val < 949 then 5302384 else 7399536) else (if i.val < 951 then 4778096 else 7923824))) else (if i.val < 956 then (if i.val < 954 then (if i.val < 953 then 4208752 else 5257328) else (if i.val < 955 then 7354480 else 4733040)) else (if i.val < 958 then (if i.val < 957 then 7878768 else 4241520) else (if i.val < 959 then 5290096 else 7387248)))))) else (if i.val < 992 then (if i.val < 976 then (if i.val < 968 then (if i.val < 964 then (if i.val < 962 then (if i.val < 961 then 4225136 else 5273712) else (if i.val < 963 then 7370864 else 4749424)) else (if i.val < 966 then (if i.val < 965 then 7895152 else 4257904) else (if i.val < 967 then 5306480 else 7403632))) else (if i.val < 972 then (if i.val < 970 then (if i.val < 969 then 7927920 else 4323440) else (if i.val < 971 then 7993456 else 368)) else (if i.val < 974 then (if i.val < 973 then 4194672 else 1048944) else (if i.val < 975 then 5243248 else 3146096)))) else (if i.val < 984 then (if i.val < 980 then (if i.val < 978 then (if i.val < 977 then 7340400 else 524656) else (if i.val < 979 then 4718960 else 3670384)) else (if i.val < 982 then (if i.val < 981 then 7864688 else 33136) else (if i.val < 983 then 4227440 else 1081712))) else (if i.val < 988 then (if i.val < 986 then (if i.val < 985 then 5276016 else 3178864) else (if i.val < 987 then 7373168 else 557424)) else (if i.val < 990 then (if i.val < 989 then 4751728 else 3703152) else (if i.val < 991 then 7897456 else 4464))))) else (if i.val < 1008 then (if i.val < 1000 then (if i.val < 996 then (if i.val < 994 then (if i.val < 993 then 4198768 else 1053040) else (if i.val < 995 then 5247344 else 3150192)) else (if i.val < 998 then (if i.val < 997 then 7344496 else 528752) else (if i.val < 999 then 4723056 else 3674480))) else (if i.val < 1004 then (if i.val < 1002 then (if i.val < 1001 then 7868784 else 37232) else (if i.val < 1003 then 4231536 else 1085808)) else (if i.val < 1006 then (if i.val < 1005 then 5280112 else 3182960) else (if i.val < 1007 then 7377264 else 561520)))) else (if i.val < 1016 then (if i.val < 1012 then (if i.val < 1010 then (if i.val < 1009 then 4755824 else 3707248) else (if i.val < 1011 then 7901552 else 4204912)) else (if i.val < 1014 then (if i.val < 1013 then 5253488 else 7350640) else (if i.val < 1015 then 4729200 else 7874928))) else (if i.val < 1020 then (if i.val < 1018 then (if i.val < 1017 then 4237680 else 5286256) else (if i.val < 1019 then 7383408 else 4761968)) else (if i.val < 1022 then (if i.val < 1021 then 7907696 else 4221296) else (if i.val < 1023 then 5269872 else 7367024)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 8 of `rowValue` covering candidate indices `1024` to `1151`. -/
def rowValueChunk8 (i : Fin 1897) : Nat := (if i.val < 1088 then (if i.val < 1056 then (if i.val < 1040 then (if i.val < 1032 then (if i.val < 1028 then (if i.val < 1026 then (if i.val < 1025 then 4745584 else 7891312) else (if i.val < 1027 then 4254064 else 5302640)) else (if i.val < 1030 then (if i.val < 1029 then 7399792 else 4778352) else (if i.val < 1031 then 7924080 else 4209008))) else (if i.val < 1036 then (if i.val < 1034 then (if i.val < 1033 then 5257584 else 7354736) else (if i.val < 1035 then 4733296 else 7879024)) else (if i.val < 1038 then (if i.val < 1037 then 4241776 else 5290352) else (if i.val < 1039 then 7387504 else 4225392)))) else (if i.val < 1048 then (if i.val < 1044 then (if i.val < 1042 then (if i.val < 1041 then 5273968 else 7371120) else (if i.val < 1043 then 4749680 else 7895408)) else (if i.val < 1046 then (if i.val < 1045 then 4258160 else 5306736) else (if i.val < 1047 then 7403888 else 7928176))) else (if i.val < 1052 then (if i.val < 1050 then (if i.val < 1049 then 4323696 else 7993712) else (if i.val < 1051 then 4205936 else 5254512)) else (if i.val < 1054 then (if i.val < 1053 then 7351664 else 4238704) else (if i.val < 1055 then 5287280 else 7384432))))) else (if i.val < 1072 then (if i.val < 1064 then (if i.val < 1060 then (if i.val < 1058 then (if i.val < 1057 then 4210032 else 5258608) else (if i.val < 1059 then 7355760 else 4242800)) else (if i.val < 1062 then (if i.val < 1061 then 5291376 else 7388528) else (if i.val < 1063 then 4222832 else 5271408))) else (if i.val < 1068 then (if i.val < 1066 then (if i.val < 1065 then 7368560 else 7892848) else (if i.val < 1067 then 4255600 else 5304176)) else (if i.val < 1070 then (if i.val < 1069 then 7401328 else 7925616) else (if i.val < 1071 then 4226928 else 5275504)))) else (if i.val < 1080 then (if i.val < 1076 then (if i.val < 1074 then (if i.val < 1073 then 7372656 else 7896944) else (if i.val < 1075 then 4259696 else 5308272)) else (if i.val < 1078 then (if i.val < 1077 then 7405424 else 7929712) else (if i.val < 1079 then 4325232 else 7995248))) else (if i.val < 1084 then (if i.val < 1082 then (if i.val < 1081 then 1 else 4194305) else (if i.val < 1083 then 1048577 else 5242881)) else (if i.val < 1086 then (if i.val < 1085 then 3145729 else 7340033) else (if i.val < 1087 then 524289 else 4718593)))))) else (if i.val < 1120 then (if i.val < 1104 then (if i.val < 1096 then (if i.val < 1092 then (if i.val < 1090 then (if i.val < 1089 then 3670017 else 7864321) else (if i.val < 1091 then 32769 else 4227073)) else (if i.val < 1094 then (if i.val < 1093 then 1081345 else 5275649) else (if i.val < 1095 then 3178497 else 7372801))) else (if i.val < 1100 then (if i.val < 1098 then (if i.val < 1097 then 557057 else 4751361) else (if i.val < 1099 then 3702785 else 7897089)) else (if i.val < 1102 then (if i.val < 1101 then 4097 else 4198401) else (if i.val < 1103 then 1052673 else 5246977)))) else (if i.val < 1112 then (if i.val < 1108 then (if i.val < 1106 then (if i.val < 1105 then 3149825 else 7344129) else (if i.val < 1107 then 528385 else 4722689)) else (if i.val < 1110 then (if i.val < 1109 then 3674113 else 7868417) else (if i.val < 1111 then 36865 else 4231169))) else (if i.val < 1116 then (if i.val < 1114 then (if i.val < 1113 then 1085441 else 5279745) else (if i.val < 1115 then 3182593 else 7376897)) else (if i.val < 1118 then (if i.val < 1117 then 561153 else 4755457) else (if i.val < 1119 then 3706881 else 7901185))))) else (if i.val < 1136 then (if i.val < 1128 then (if i.val < 1124 then (if i.val < 1122 then (if i.val < 1121 then 2049 else 4196353) else (if i.val < 1123 then 1050625 else 5244929)) else (if i.val < 1126 then (if i.val < 1125 then 3147777 else 7342081) else (if i.val < 1127 then 526337 else 4720641))) else (if i.val < 1132 then (if i.val < 1130 then (if i.val < 1129 then 3672065 else 7866369) else (if i.val < 1131 then 34817 else 4229121)) else (if i.val < 1134 then (if i.val < 1133 then 1083393 else 5277697) else (if i.val < 1135 then 3180545 else 7374849)))) else (if i.val < 1144 then (if i.val < 1140 then (if i.val < 1138 then (if i.val < 1137 then 559105 else 4753409) else (if i.val < 1139 then 3704833 else 7899137)) else (if i.val < 1142 then (if i.val < 1141 then 10241 else 4204545) else (if i.val < 1143 then 1058817 else 5253121))) else (if i.val < 1148 then (if i.val < 1146 then (if i.val < 1145 then 3155969 else 7350273) else (if i.val < 1147 then 534529 else 4728833)) else (if i.val < 1150 then (if i.val < 1149 then 3680257 else 7874561) else (if i.val < 1151 then 43009 else 4237313)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 9 of `rowValue` covering candidate indices `1152` to `1279`. -/
def rowValueChunk9 (i : Fin 1897) : Nat := (if i.val < 1216 then (if i.val < 1184 then (if i.val < 1168 then (if i.val < 1160 then (if i.val < 1156 then (if i.val < 1154 then (if i.val < 1153 then 1091585 else 5285889) else (if i.val < 1155 then 3188737 else 7383041)) else (if i.val < 1158 then (if i.val < 1157 then 567297 else 4761601) else (if i.val < 1159 then 3713025 else 7907329))) else (if i.val < 1164 then (if i.val < 1162 then (if i.val < 1161 then 26625 else 4220929) else (if i.val < 1163 then 1075201 else 5269505)) else (if i.val < 1166 then (if i.val < 1165 then 3172353 else 7366657) else (if i.val < 1167 then 550913 else 4745217)))) else (if i.val < 1176 then (if i.val < 1172 then (if i.val < 1170 then (if i.val < 1169 then 3696641 else 7890945) else (if i.val < 1171 then 59393 else 4253697)) else (if i.val < 1174 then (if i.val < 1173 then 1107969 else 5302273) else (if i.val < 1175 then 3205121 else 7399425))) else (if i.val < 1180 then (if i.val < 1178 then (if i.val < 1177 then 583681 else 4777985) else (if i.val < 1179 then 3729409 else 7923713)) else (if i.val < 1182 then (if i.val < 1181 then 6145 else 4200449) else (if i.val < 1183 then 1054721 else 5249025))))) else (if i.val < 1200 then (if i.val < 1192 then (if i.val < 1188 then (if i.val < 1186 then (if i.val < 1185 then 3151873 else 7346177) else (if i.val < 1187 then 530433 else 4724737)) else (if i.val < 1190 then (if i.val < 1189 then 3676161 else 7870465) else (if i.val < 1191 then 38913 else 4233217))) else (if i.val < 1196 then (if i.val < 1194 then (if i.val < 1193 then 1087489 else 5281793) else (if i.val < 1195 then 3184641 else 7378945)) else (if i.val < 1198 then (if i.val < 1197 then 563201 else 4757505) else (if i.val < 1199 then 3708929 else 7903233)))) else (if i.val < 1208 then (if i.val < 1204 then (if i.val < 1202 then (if i.val < 1201 then 14337 else 4208641) else (if i.val < 1203 then 1062913 else 5257217)) else (if i.val < 1206 then (if i.val < 1205 then 3160065 else 7354369) else (if i.val < 1207 then 538625 else 4732929))) else (if i.val < 1212 then (if i.val < 1210 then (if i.val < 1209 then 3684353 else 7878657) else (if i.val < 1211 then 47105 else 4241409)) else (if i.val < 1214 then (if i.val < 1213 then 1095681 else 5289985) else (if i.val < 1215 then 3192833 else 7387137)))))) else (if i.val < 1248 then (if i.val < 1232 then (if i.val < 1224 then (if i.val < 1220 then (if i.val < 1218 then (if i.val < 1217 then 571393 else 4765697) else (if i.val < 1219 then 3717121 else 7911425)) else (if i.val < 1222 then (if i.val < 1221 then 30721 else 4225025) else (if i.val < 1223 then 1079297 else 5273601))) else (if i.val < 1228 then (if i.val < 1226 then (if i.val < 1225 then 3176449 else 7370753) else (if i.val < 1227 then 555009 else 4749313)) else (if i.val < 1230 then (if i.val < 1229 then 3700737 else 7895041) else (if i.val < 1231 then 63489 else 4257793)))) else (if i.val < 1240 then (if i.val < 1236 then (if i.val < 1234 then (if i.val < 1233 then 1112065 else 5306369) else (if i.val < 1235 then 3209217 else 7403521)) else (if i.val < 1238 then (if i.val < 1237 then 587777 else 4782081) else (if i.val < 1239 then 3733505 else 7927809))) else (if i.val < 1244 then (if i.val < 1242 then (if i.val < 1241 then 129025 else 4323329) else (if i.val < 1243 then 1177601 else 5371905)) else (if i.val < 1246 then (if i.val < 1245 then 653313 else 4847617) else (if i.val < 1247 then 3799041 else 7993345))))) else (if i.val < 1264 then (if i.val < 1256 then (if i.val < 1252 then (if i.val < 1250 then (if i.val < 1249 then 1076865 else 5271169) else (if i.val < 1251 then 3698305 else 7892609)) else (if i.val < 1254 then (if i.val < 1253 then 1109633 else 5303937) else (if i.val < 1255 then 3731073 else 7925377))) else (if i.val < 1260 then (if i.val < 1258 then (if i.val < 1257 then 1080961 else 5275265) else (if i.val < 1259 then 3702401 else 7896705)) else (if i.val < 1262 then (if i.val < 1261 then 1113729 else 5308033) else (if i.val < 1263 then 3735169 else 7929473)))) else (if i.val < 1272 then (if i.val < 1268 then (if i.val < 1266 then (if i.val < 1265 then 1179265 else 5373569) else (if i.val < 1267 then 3800705 else 7995009)) else (if i.val < 1270 then (if i.val < 1269 then 1077121 else 5271425) else (if i.val < 1271 then 3698561 else 7892865))) else (if i.val < 1276 then (if i.val < 1274 then (if i.val < 1273 then 1109889 else 5304193) else (if i.val < 1275 then 3731329 else 7925633)) else (if i.val < 1278 then (if i.val < 1277 then 1081217 else 5275521) else (if i.val < 1279 then 3702657 else 7896961)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 10 of `rowValue` covering candidate indices `1280` to `1407`. -/
def rowValueChunk10 (i : Fin 1897) : Nat := (if i.val < 1344 then (if i.val < 1312 then (if i.val < 1296 then (if i.val < 1288 then (if i.val < 1284 then (if i.val < 1282 then (if i.val < 1281 then 1113985 else 5308289) else (if i.val < 1283 then 3735425 else 7929729)) else (if i.val < 1286 then (if i.val < 1285 then 1179521 else 5373825) else (if i.val < 1287 then 3800961 else 7995265))) else (if i.val < 1292 then (if i.val < 1290 then (if i.val < 1289 then 17 else 4194321) else (if i.val < 1291 then 1048593 else 5242897)) else (if i.val < 1294 then (if i.val < 1293 then 3145745 else 7340049) else (if i.val < 1295 then 524305 else 4718609)))) else (if i.val < 1304 then (if i.val < 1300 then (if i.val < 1298 then (if i.val < 1297 then 3670033 else 7864337) else (if i.val < 1299 then 32785 else 4227089)) else (if i.val < 1302 then (if i.val < 1301 then 1081361 else 5275665) else (if i.val < 1303 then 3178513 else 7372817))) else (if i.val < 1308 then (if i.val < 1306 then (if i.val < 1305 then 557073 else 4751377) else (if i.val < 1307 then 3702801 else 7897105)) else (if i.val < 1310 then (if i.val < 1309 then 4113 else 4198417) else (if i.val < 1311 then 1052689 else 5246993))))) else (if i.val < 1328 then (if i.val < 1320 then (if i.val < 1316 then (if i.val < 1314 then (if i.val < 1313 then 3149841 else 7344145) else (if i.val < 1315 then 528401 else 4722705)) else (if i.val < 1318 then (if i.val < 1317 then 3674129 else 7868433) else (if i.val < 1319 then 36881 else 4231185))) else (if i.val < 1324 then (if i.val < 1322 then (if i.val < 1321 then 1085457 else 5279761) else (if i.val < 1323 then 3182609 else 7376913)) else (if i.val < 1326 then (if i.val < 1325 then 561169 else 4755473) else (if i.val < 1327 then 3706897 else 7901201)))) else (if i.val < 1336 then (if i.val < 1332 then (if i.val < 1330 then (if i.val < 1329 then 2065 else 4196369) else (if i.val < 1331 then 1050641 else 5244945)) else (if i.val < 1334 then (if i.val < 1333 then 3147793 else 7342097) else (if i.val < 1335 then 526353 else 4720657))) else (if i.val < 1340 then (if i.val < 1338 then (if i.val < 1337 then 3672081 else 7866385) else (if i.val < 1339 then 34833 else 4229137)) else (if i.val < 1342 then (if i.val < 1341 then 1083409 else 5277713) else (if i.val < 1343 then 3180561 else 7374865)))))) else (if i.val < 1376 then (if i.val < 1360 then (if i.val < 1352 then (if i.val < 1348 then (if i.val < 1346 then (if i.val < 1345 then 559121 else 4753425) else (if i.val < 1347 then 3704849 else 7899153)) else (if i.val < 1350 then (if i.val < 1349 then 10257 else 4204561) else (if i.val < 1351 then 1058833 else 5253137))) else (if i.val < 1356 then (if i.val < 1354 then (if i.val < 1353 then 3155985 else 7350289) else (if i.val < 1355 then 534545 else 4728849)) else (if i.val < 1358 then (if i.val < 1357 then 3680273 else 7874577) else (if i.val < 1359 then 43025 else 4237329)))) else (if i.val < 1368 then (if i.val < 1364 then (if i.val < 1362 then (if i.val < 1361 then 1091601 else 5285905) else (if i.val < 1363 then 3188753 else 7383057)) else (if i.val < 1366 then (if i.val < 1365 then 567313 else 4761617) else (if i.val < 1367 then 3713041 else 7907345))) else (if i.val < 1372 then (if i.val < 1370 then (if i.val < 1369 then 26641 else 4220945) else (if i.val < 1371 then 1075217 else 5269521)) else (if i.val < 1374 then (if i.val < 1373 then 3172369 else 7366673) else (if i.val < 1375 then 550929 else 4745233))))) else (if i.val < 1392 then (if i.val < 1384 then (if i.val < 1380 then (if i.val < 1378 then (if i.val < 1377 then 3696657 else 7890961) else (if i.val < 1379 then 59409 else 4253713)) else (if i.val < 1382 then (if i.val < 1381 then 1107985 else 5302289) else (if i.val < 1383 then 3205137 else 7399441))) else (if i.val < 1388 then (if i.val < 1386 then (if i.val < 1385 then 583697 else 4778001) else (if i.val < 1387 then 3729425 else 7923729)) else (if i.val < 1390 then (if i.val < 1389 then 6161 else 4200465) else (if i.val < 1391 then 1054737 else 5249041)))) else (if i.val < 1400 then (if i.val < 1396 then (if i.val < 1394 then (if i.val < 1393 then 3151889 else 7346193) else (if i.val < 1395 then 530449 else 4724753)) else (if i.val < 1398 then (if i.val < 1397 then 3676177 else 7870481) else (if i.val < 1399 then 38929 else 4233233))) else (if i.val < 1404 then (if i.val < 1402 then (if i.val < 1401 then 1087505 else 5281809) else (if i.val < 1403 then 3184657 else 7378961)) else (if i.val < 1406 then (if i.val < 1405 then 563217 else 4757521) else (if i.val < 1407 then 3708945 else 7903249)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 11 of `rowValue` covering candidate indices `1408` to `1535`. -/
def rowValueChunk11 (i : Fin 1897) : Nat := (if i.val < 1472 then (if i.val < 1440 then (if i.val < 1424 then (if i.val < 1416 then (if i.val < 1412 then (if i.val < 1410 then (if i.val < 1409 then 14353 else 4208657) else (if i.val < 1411 then 1062929 else 5257233)) else (if i.val < 1414 then (if i.val < 1413 then 3160081 else 7354385) else (if i.val < 1415 then 538641 else 4732945))) else (if i.val < 1420 then (if i.val < 1418 then (if i.val < 1417 then 3684369 else 7878673) else (if i.val < 1419 then 47121 else 4241425)) else (if i.val < 1422 then (if i.val < 1421 then 1095697 else 5290001) else (if i.val < 1423 then 3192849 else 7387153)))) else (if i.val < 1432 then (if i.val < 1428 then (if i.val < 1426 then (if i.val < 1425 then 571409 else 4765713) else (if i.val < 1427 then 3717137 else 7911441)) else (if i.val < 1430 then (if i.val < 1429 then 30737 else 4225041) else (if i.val < 1431 then 1079313 else 5273617))) else (if i.val < 1436 then (if i.val < 1434 then (if i.val < 1433 then 3176465 else 7370769) else (if i.val < 1435 then 555025 else 4749329)) else (if i.val < 1438 then (if i.val < 1437 then 3700753 else 7895057) else (if i.val < 1439 then 63505 else 4257809))))) else (if i.val < 1456 then (if i.val < 1448 then (if i.val < 1444 then (if i.val < 1442 then (if i.val < 1441 then 1112081 else 5306385) else (if i.val < 1443 then 3209233 else 7403537)) else (if i.val < 1446 then (if i.val < 1445 then 587793 else 4782097) else (if i.val < 1447 then 3733521 else 7927825))) else (if i.val < 1452 then (if i.val < 1450 then (if i.val < 1449 then 129041 else 4323345) else (if i.val < 1451 then 653329 else 4847633)) else (if i.val < 1454 then (if i.val < 1453 then 3799057 else 7993361) else (if i.val < 1455 then 49 else 4194353)))) else (if i.val < 1464 then (if i.val < 1460 then (if i.val < 1458 then (if i.val < 1457 then 1048625 else 5242929) else (if i.val < 1459 then 3145777 else 7340081)) else (if i.val < 1462 then (if i.val < 1461 then 524337 else 4718641) else (if i.val < 1463 then 3670065 else 7864369))) else (if i.val < 1468 then (if i.val < 1466 then (if i.val < 1465 then 32817 else 4227121) else (if i.val < 1467 then 1081393 else 5275697)) else (if i.val < 1470 then (if i.val < 1469 then 3178545 else 7372849) else (if i.val < 1471 then 557105 else 4751409)))))) else (if i.val < 1504 then (if i.val < 1488 then (if i.val < 1480 then (if i.val < 1476 then (if i.val < 1474 then (if i.val < 1473 then 3702833 else 7897137) else (if i.val < 1475 then 4145 else 4198449)) else (if i.val < 1478 then (if i.val < 1477 then 1052721 else 5247025) else (if i.val < 1479 then 3149873 else 7344177))) else (if i.val < 1484 then (if i.val < 1482 then (if i.val < 1481 then 528433 else 4722737) else (if i.val < 1483 then 3674161 else 7868465)) else (if i.val < 1486 then (if i.val < 1485 then 36913 else 4231217) else (if i.val < 1487 then 1085489 else 5279793)))) else (if i.val < 1496 then (if i.val < 1492 then (if i.val < 1490 then (if i.val < 1489 then 3182641 else 7376945) else (if i.val < 1491 then 561201 else 4755505)) else (if i.val < 1494 then (if i.val < 1493 then 3706929 else 7901233) else (if i.val < 1495 then 113 else 4194417))) else (if i.val < 1500 then (if i.val < 1498 then (if i.val < 1497 then 1048689 else 5242993) else (if i.val < 1499 then 3145841 else 7340145)) else (if i.val < 1502 then (if i.val < 1501 then 524401 else 4718705) else (if i.val < 1503 then 3670129 else 7864433))))) else (if i.val < 1520 then (if i.val < 1512 then (if i.val < 1508 then (if i.val < 1506 then (if i.val < 1505 then 32881 else 4227185) else (if i.val < 1507 then 1081457 else 5275761)) else (if i.val < 1510 then (if i.val < 1509 then 3178609 else 7372913) else (if i.val < 1511 then 557169 else 4751473))) else (if i.val < 1516 then (if i.val < 1514 then (if i.val < 1513 then 3702897 else 7897201) else (if i.val < 1515 then 4209 else 4198513)) else (if i.val < 1518 then (if i.val < 1517 then 1052785 else 5247089) else (if i.val < 1519 then 3149937 else 7344241)))) else (if i.val < 1528 then (if i.val < 1524 then (if i.val < 1522 then (if i.val < 1521 then 528497 else 4722801) else (if i.val < 1523 then 3674225 else 7868529)) else (if i.val < 1526 then (if i.val < 1525 then 36977 else 4231281) else (if i.val < 1527 then 1085553 else 5279857))) else (if i.val < 1532 then (if i.val < 1530 then (if i.val < 1529 then 3182705 else 7377009) else (if i.val < 1531 then 561265 else 4755569)) else (if i.val < 1534 then (if i.val < 1533 then 3706993 else 7901297) else (if i.val < 1535 then 4204657 else 5253233)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 12 of `rowValue` covering candidate indices `1536` to `1663`. -/
def rowValueChunk12 (i : Fin 1897) : Nat := (if i.val < 1600 then (if i.val < 1568 then (if i.val < 1552 then (if i.val < 1544 then (if i.val < 1540 then (if i.val < 1538 then (if i.val < 1537 then 7350385 else 4728945) else (if i.val < 1539 then 7874673 else 4237425)) else (if i.val < 1542 then (if i.val < 1541 then 5286001 else 7383153) else (if i.val < 1543 then 4761713 else 7907441))) else (if i.val < 1548 then (if i.val < 1546 then (if i.val < 1545 then 4221041 else 5269617) else (if i.val < 1547 then 7366769 else 4745329)) else (if i.val < 1550 then (if i.val < 1549 then 7891057 else 4253809) else (if i.val < 1551 then 5302385 else 7399537)))) else (if i.val < 1560 then (if i.val < 1556 then (if i.val < 1554 then (if i.val < 1553 then 4778097 else 7923825) else (if i.val < 1555 then 4208753 else 5257329)) else (if i.val < 1558 then (if i.val < 1557 then 7354481 else 4733041) else (if i.val < 1559 then 7878769 else 4241521))) else (if i.val < 1564 then (if i.val < 1562 then (if i.val < 1561 then 5290097 else 7387249) else (if i.val < 1563 then 4225137 else 5273713)) else (if i.val < 1566 then (if i.val < 1565 then 7370865 else 4749425) else (if i.val < 1567 then 7895153 else 4257905))))) else (if i.val < 1584 then (if i.val < 1576 then (if i.val < 1572 then (if i.val < 1570 then (if i.val < 1569 then 5306481 else 7403633) else (if i.val < 1571 then 7927921 else 5271537)) else (if i.val < 1574 then (if i.val < 1573 then 7892977 else 5304305) else (if i.val < 1575 then 7925745 else 5275633))) else (if i.val < 1580 then (if i.val < 1578 then (if i.val < 1577 then 7897073 else 5308401) else (if i.val < 1579 then 7929841 else 8257521)) else (if i.val < 1582 then (if i.val < 1581 then 19 else 4194323) else (if i.val < 1583 then 1048595 else 5242899)))) else (if i.val < 1592 then (if i.val < 1588 then (if i.val < 1586 then (if i.val < 1585 then 3145747 else 7340051) else (if i.val < 1587 then 524307 else 4718611)) else (if i.val < 1590 then (if i.val < 1589 then 3670035 else 7864339) else (if i.val < 1591 then 32787 else 4227091))) else (if i.val < 1596 then (if i.val < 1594 then (if i.val < 1593 then 1081363 else 5275667) else (if i.val < 1595 then 3178515 else 7372819)) else (if i.val < 1598 then (if i.val < 1597 then 557075 else 4751379) else (if i.val < 1599 then 3702803 else 7897107)))))) else (if i.val < 1632 then (if i.val < 1616 then (if i.val < 1608 then (if i.val < 1604 then (if i.val < 1602 then (if i.val < 1601 then 4115 else 4198419) else (if i.val < 1603 then 1052691 else 5246995)) else (if i.val < 1606 then (if i.val < 1605 then 3149843 else 7344147) else (if i.val < 1607 then 528403 else 4722707))) else (if i.val < 1612 then (if i.val < 1610 then (if i.val < 1609 then 3674131 else 7868435) else (if i.val < 1611 then 36883 else 4231187)) else (if i.val < 1614 then (if i.val < 1613 then 1085459 else 5279763) else (if i.val < 1615 then 3182611 else 7376915)))) else (if i.val < 1624 then (if i.val < 1620 then (if i.val < 1618 then (if i.val < 1617 then 561171 else 4755475) else (if i.val < 1619 then 3706899 else 7901203)) else (if i.val < 1622 then (if i.val < 1621 then 2067 else 4196371) else (if i.val < 1623 then 1050643 else 5244947))) else (if i.val < 1628 then (if i.val < 1626 then (if i.val < 1625 then 3147795 else 7342099) else (if i.val < 1627 then 526355 else 4720659)) else (if i.val < 1630 then (if i.val < 1629 then 3672083 else 7866387) else (if i.val < 1631 then 34835 else 4229139))))) else (if i.val < 1648 then (if i.val < 1640 then (if i.val < 1636 then (if i.val < 1634 then (if i.val < 1633 then 1083411 else 5277715) else (if i.val < 1635 then 3180563 else 7374867)) else (if i.val < 1638 then (if i.val < 1637 then 559123 else 4753427) else (if i.val < 1639 then 3704851 else 7899155))) else (if i.val < 1644 then (if i.val < 1642 then (if i.val < 1641 then 10259 else 4204563) else (if i.val < 1643 then 1058835 else 5253139)) else (if i.val < 1646 then (if i.val < 1645 then 3155987 else 7350291) else (if i.val < 1647 then 534547 else 4728851)))) else (if i.val < 1656 then (if i.val < 1652 then (if i.val < 1650 then (if i.val < 1649 then 3680275 else 7874579) else (if i.val < 1651 then 43027 else 4237331)) else (if i.val < 1654 then (if i.val < 1653 then 1091603 else 5285907) else (if i.val < 1655 then 3188755 else 7383059))) else (if i.val < 1660 then (if i.val < 1658 then (if i.val < 1657 then 567315 else 4761619) else (if i.val < 1659 then 3713043 else 7907347)) else (if i.val < 1662 then (if i.val < 1661 then 26643 else 4220947) else (if i.val < 1663 then 1075219 else 5269523)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 13 of `rowValue` covering candidate indices `1664` to `1791`. -/
def rowValueChunk13 (i : Fin 1897) : Nat := (if i.val < 1728 then (if i.val < 1696 then (if i.val < 1680 then (if i.val < 1672 then (if i.val < 1668 then (if i.val < 1666 then (if i.val < 1665 then 3172371 else 7366675) else (if i.val < 1667 then 550931 else 4745235)) else (if i.val < 1670 then (if i.val < 1669 then 3696659 else 7890963) else (if i.val < 1671 then 59411 else 4253715))) else (if i.val < 1676 then (if i.val < 1674 then (if i.val < 1673 then 1107987 else 5302291) else (if i.val < 1675 then 3205139 else 7399443)) else (if i.val < 1678 then (if i.val < 1677 then 583699 else 4778003) else (if i.val < 1679 then 3729427 else 7923731)))) else (if i.val < 1688 then (if i.val < 1684 then (if i.val < 1682 then (if i.val < 1681 then 6163 else 4200467) else (if i.val < 1683 then 1054739 else 5249043)) else (if i.val < 1686 then (if i.val < 1685 then 3151891 else 7346195) else (if i.val < 1687 then 530451 else 4724755))) else (if i.val < 1692 then (if i.val < 1690 then (if i.val < 1689 then 3676179 else 7870483) else (if i.val < 1691 then 38931 else 4233235)) else (if i.val < 1694 then (if i.val < 1693 then 1087507 else 5281811) else (if i.val < 1695 then 3184659 else 7378963))))) else (if i.val < 1712 then (if i.val < 1704 then (if i.val < 1700 then (if i.val < 1698 then (if i.val < 1697 then 563219 else 4757523) else (if i.val < 1699 then 3708947 else 7903251)) else (if i.val < 1702 then (if i.val < 1701 then 14355 else 4208659) else (if i.val < 1703 then 1062931 else 5257235))) else (if i.val < 1708 then (if i.val < 1706 then (if i.val < 1705 then 3160083 else 7354387) else (if i.val < 1707 then 538643 else 4732947)) else (if i.val < 1710 then (if i.val < 1709 then 3684371 else 7878675) else (if i.val < 1711 then 47123 else 4241427)))) else (if i.val < 1720 then (if i.val < 1716 then (if i.val < 1714 then (if i.val < 1713 then 1095699 else 5290003) else (if i.val < 1715 then 3192851 else 7387155)) else (if i.val < 1718 then (if i.val < 1717 then 571411 else 4765715) else (if i.val < 1719 then 3717139 else 7911443))) else (if i.val < 1724 then (if i.val < 1722 then (if i.val < 1721 then 30739 else 4225043) else (if i.val < 1723 then 1079315 else 5273619)) else (if i.val < 1726 then (if i.val < 1725 then 3176467 else 7370771) else (if i.val < 1727 then 555027 else 4749331)))))) else (if i.val < 1760 then (if i.val < 1744 then (if i.val < 1736 then (if i.val < 1732 then (if i.val < 1730 then (if i.val < 1729 then 3700755 else 7895059) else (if i.val < 1731 then 63507 else 4257811)) else (if i.val < 1734 then (if i.val < 1733 then 1112083 else 5306387) else (if i.val < 1735 then 3209235 else 7403539))) else (if i.val < 1740 then (if i.val < 1738 then (if i.val < 1737 then 587795 else 4782099) else (if i.val < 1739 then 3733523 else 7927827)) else (if i.val < 1742 then (if i.val < 1741 then 129043 else 4323347) else (if i.val < 1743 then 653331 else 3799059)))) else (if i.val < 1752 then (if i.val < 1748 then (if i.val < 1746 then (if i.val < 1745 then 51 else 4194355) else (if i.val < 1747 then 1048627 else 5242931)) else (if i.val < 1750 then (if i.val < 1749 then 3145779 else 7340083) else (if i.val < 1751 then 524339 else 4718643))) else (if i.val < 1756 then (if i.val < 1754 then (if i.val < 1753 then 3670067 else 7864371) else (if i.val < 1755 then 32819 else 4227123)) else (if i.val < 1758 then (if i.val < 1757 then 1081395 else 5275699) else (if i.val < 1759 then 3178547 else 7372851))))) else (if i.val < 1776 then (if i.val < 1768 then (if i.val < 1764 then (if i.val < 1762 then (if i.val < 1761 then 557107 else 4751411) else (if i.val < 1763 then 3702835 else 7897139)) else (if i.val < 1766 then (if i.val < 1765 then 4147 else 4198451) else (if i.val < 1767 then 1052723 else 5247027))) else (if i.val < 1772 then (if i.val < 1770 then (if i.val < 1769 then 3149875 else 7344179) else (if i.val < 1771 then 528435 else 4722739)) else (if i.val < 1774 then (if i.val < 1773 then 3674163 else 7868467) else (if i.val < 1775 then 36915 else 4231219)))) else (if i.val < 1784 then (if i.val < 1780 then (if i.val < 1778 then (if i.val < 1777 then 1085491 else 5279795) else (if i.val < 1779 then 3182643 else 7376947)) else (if i.val < 1782 then (if i.val < 1781 then 561203 else 4755507) else (if i.val < 1783 then 3706931 else 7901235))) else (if i.val < 1788 then (if i.val < 1786 then (if i.val < 1785 then 115 else 4194419) else (if i.val < 1787 then 1048691 else 5242995)) else (if i.val < 1790 then (if i.val < 1789 then 3145843 else 7340147) else (if i.val < 1791 then 524403 else 4718707)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 14 of `rowValue` covering candidate indices `1792` to `1896`. -/
def rowValueChunk14 (i : Fin 1897) : Nat := (if i.val < 1844 then (if i.val < 1818 then (if i.val < 1805 then (if i.val < 1798 then (if i.val < 1795 then (if i.val < 1793 then 3670131 else (if i.val < 1794 then 7864435 else 32883)) else (if i.val < 1796 then 4227187 else (if i.val < 1797 then 1081459 else 5275763))) else (if i.val < 1801 then (if i.val < 1799 then 3178611 else (if i.val < 1800 then 7372915 else 557171)) else (if i.val < 1803 then (if i.val < 1802 then 4751475 else 3702899) else (if i.val < 1804 then 7897203 else 4211)))) else (if i.val < 1811 then (if i.val < 1808 then (if i.val < 1806 then 4198515 else (if i.val < 1807 then 1052787 else 5247091)) else (if i.val < 1809 then 3149939 else (if i.val < 1810 then 7344243 else 528499))) else (if i.val < 1814 then (if i.val < 1812 then 4722803 else (if i.val < 1813 then 3674227 else 7868531)) else (if i.val < 1816 then (if i.val < 1815 then 36979 else 4231283) else (if i.val < 1817 then 1085555 else 5279859))))) else (if i.val < 1831 then (if i.val < 1824 then (if i.val < 1821 then (if i.val < 1819 then 3182707 else (if i.val < 1820 then 7377011 else 561267)) else (if i.val < 1822 then 4755571 else (if i.val < 1823 then 3706995 else 7901299))) else (if i.val < 1827 then (if i.val < 1825 then 4204659 else (if i.val < 1826 then 5253235 else 7350387)) else (if i.val < 1829 then (if i.val < 1828 then 4728947 else 7874675) else (if i.val < 1830 then 4221043 else 5269619)))) else (if i.val < 1837 then (if i.val < 1834 then (if i.val < 1832 then 7366771 else (if i.val < 1833 then 4745331 else 7891059)) else (if i.val < 1835 then 4208755 else (if i.val < 1836 then 5257331 else 7354483))) else (if i.val < 1840 then (if i.val < 1838 then 4733043 else (if i.val < 1839 then 7878771 else 4225139)) else (if i.val < 1842 then (if i.val < 1841 then 5273715 else 7370867) else (if i.val < 1843 then 4749427 else 7895155)))))) else (if i.val < 1870 then (if i.val < 1857 then (if i.val < 1850 then (if i.val < 1847 then (if i.val < 1845 then 32823 else (if i.val < 1846 then 4227127 else 557111)) else (if i.val < 1848 then 4751415 else (if i.val < 1849 then 36919 else 4231223))) else (if i.val < 1853 then (if i.val < 1851 then 561207 else (if i.val < 1852 then 4755511 else 32887)) else (if i.val < 1855 then (if i.val < 1854 then 4227191 else 557175) else (if i.val < 1856 then 4751479 else 36983)))) else (if i.val < 1863 then (if i.val < 1860 then (if i.val < 1858 then 4231287 else (if i.val < 1859 then 561271 else 4755575)) else (if i.val < 1861 then 32895 else (if i.val < 1862 then 4227199 else 1081471))) else (if i.val < 1866 then (if i.val < 1864 then 5275775 else (if i.val < 1865 then 3178623 else 7372927)) else (if i.val < 1868 then (if i.val < 1867 then 557183 else 4751487) else (if i.val < 1869 then 3702911 else 7897215))))) else (if i.val < 1883 then (if i.val < 1876 then (if i.val < 1873 then (if i.val < 1871 then 163967 else (if i.val < 1872 then 4358271 else 1212543)) else (if i.val < 1874 then 5406847 else (if i.val < 1875 then 3309695 else 7503999))) else (if i.val < 1879 then (if i.val < 1877 then 688255 else (if i.val < 1878 then 4882559 else 3833983)) else (if i.val < 1881 then (if i.val < 1880 then 8028287 else 4237439) else (if i.val < 1882 then 5286015 else 7383167)))) else (if i.val < 1890 then (if i.val < 1886 then (if i.val < 1884 then 4384895 else (if i.val < 1885 then 5433471 else 7530623)) else (if i.val < 1888 then (if i.val < 1887 then 8054911 else 4241535) else (if i.val < 1889 then 5290111 else 7387263))) else (if i.val < 1893 then (if i.val < 1891 then 4388991 else (if i.val < 1892 then 5437567 else 7534719)) else (if i.val < 1895 then (if i.val < 1894 then 8059007 else 5435391) else (if i.val < 1896 then 8056831 else 8388607)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The natural-number encoding of each candidate, with the first coordinate as bit zero. -/
def rowValue (i : Fin 1897) : Nat := (if i.val < 896 then (if i.val < 384 then (if i.val < 128 then rowValueChunk0 i else (if i.val < 256 then rowValueChunk1 i else rowValueChunk2 i)) else (if i.val < 640 then (if i.val < 512 then rowValueChunk3 i else rowValueChunk4 i) else (if i.val < 768 then rowValueChunk5 i else rowValueChunk6 i))) else (if i.val < 1408 then (if i.val < 1152 then (if i.val < 1024 then rowValueChunk7 i else rowValueChunk8 i) else (if i.val < 1280 then rowValueChunk9 i else rowValueChunk10 i)) else (if i.val < 1664 then (if i.val < 1536 then rowValueChunk11 i else rowValueChunk12 i) else (if i.val < 1792 then rowValueChunk13 i else rowValueChunk14 i))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The finite table of candidate assignments to the projected study coordinates. -/
def candidates (i : Fin 1897) (j : Fin 23) : Bool := (rowValue i).testBit j.val
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The inclusion of the ordered study coordinates into the full Boolean theory. -/
def projection (i : Fin 23) : Fin 149 := (if i.val < 11 then (if i.val < 5 then (if i.val < 2 then (if i.val < 1 then ⟨127, of_decide_eq_true rfl⟩ else ⟨129, of_decide_eq_true rfl⟩) else (if i.val < 3 then ⟨80, of_decide_eq_true rfl⟩ else (if i.val < 4 then ⟨130, of_decide_eq_true rfl⟩ else ⟨43, of_decide_eq_true rfl⟩))) else (if i.val < 8 then (if i.val < 6 then ⟨145, of_decide_eq_true rfl⟩ else (if i.val < 7 then ⟨121, of_decide_eq_true rfl⟩ else ⟨4, of_decide_eq_true rfl⟩)) else (if i.val < 9 then ⟨109, of_decide_eq_true rfl⟩ else (if i.val < 10 then ⟨9, of_decide_eq_true rfl⟩ else ⟨13, of_decide_eq_true rfl⟩)))) else (if i.val < 17 then (if i.val < 14 then (if i.val < 12 then ⟨30, of_decide_eq_true rfl⟩ else (if i.val < 13 then ⟨22, of_decide_eq_true rfl⟩ else ⟨85, of_decide_eq_true rfl⟩)) else (if i.val < 15 then ⟨20, of_decide_eq_true rfl⟩ else (if i.val < 16 then ⟨19, of_decide_eq_true rfl⟩ else ⟨91, of_decide_eq_true rfl⟩))) else (if i.val < 20 then (if i.val < 18 then ⟨146, of_decide_eq_true rfl⟩ else (if i.val < 19 then ⟨56, of_decide_eq_true rfl⟩ else ⟨38, of_decide_eq_true rfl⟩)) else (if i.val < 21 then ⟨60, of_decide_eq_true rfl⟩ else (if i.val < 22 then ⟨111, of_decide_eq_true rfl⟩ else ⟨10, of_decide_eq_true rfl⟩)))))
end
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The clauses of the encoded Boolean theory, indexed in certificate order. -/
noncomputable def clauses (i : Fin 969) : List (Literal 149) := (if i.val < 484 then (if i.val < 242 then (if i.val < 121 then (if i.val < 60 then (if i.val < 30 then (if i.val < 15 then (if i.val < 7 then (if i.val < 3 then (if i.val < 1 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else (if i.val < 2 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)])) else (if i.val < 5 then (if i.val < 4 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)]) else (if i.val < 6 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 11 then (if i.val < 9 then (if i.val < 8 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)]) else (if i.val < 10 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)])) else (if i.val < 13 then (if i.val < 12 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 14 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 22 then (if i.val < 18 then (if i.val < 16 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 17 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false)])) else (if i.val < 20 then (if i.val < 19 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨50, of_decide_eq_true rfl⟩, true)]) else (if i.val < 21 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 26 then (if i.val < 24 then (if i.val < 23 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)]) else (if i.val < 25 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])) else (if i.val < 28 then (if i.val < 27 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 29 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨9, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 45 then (if i.val < 37 then (if i.val < 33 then (if i.val < 31 then [(⟨9, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else (if i.val < 32 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true), (⟨126, of_decide_eq_true rfl⟩, true)])) else (if i.val < 35 then (if i.val < 34 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)]) else (if i.val < 36 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 41 then (if i.val < 39 then (if i.val < 38 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨108, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨108, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)]) else (if i.val < 40 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true), (⟨56, of_decide_eq_true rfl⟩, true)])) else (if i.val < 43 then (if i.val < 42 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)]) else (if i.val < 44 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 52 then (if i.val < 48 then (if i.val < 46 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else (if i.val < 47 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨12, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 50 then (if i.val < 49 then [(⟨12, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)]) else (if i.val < 51 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 56 then (if i.val < 54 then (if i.val < 53 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)]) else (if i.val < 55 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true), (⟨16, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)])) else (if i.val < 58 then (if i.val < 57 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false)]) else (if i.val < 59 then [(⟨17, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨17, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 90 then (if i.val < 75 then (if i.val < 67 then (if i.val < 63 then (if i.val < 61 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false)] else (if i.val < 62 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 65 then (if i.val < 64 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]) else (if i.val < 66 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 71 then (if i.val < 69 then (if i.val < 68 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]) else (if i.val < 70 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)])) else (if i.val < 73 then (if i.val < 72 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]) else (if i.val < 74 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 82 then (if i.val < 78 then (if i.val < 76 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else (if i.val < 77 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)])) else (if i.val < 80 then (if i.val < 79 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)]) else (if i.val < 81 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 86 then (if i.val < 84 then (if i.val < 83 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)]) else (if i.val < 85 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)])) else (if i.val < 88 then (if i.val < 87 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)]) else (if i.val < 89 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 105 then (if i.val < 97 then (if i.val < 93 then (if i.val < 91 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 92 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 95 then (if i.val < 94 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 96 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 101 then (if i.val < 99 then (if i.val < 98 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]) else (if i.val < 100 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)])) else (if i.val < 103 then (if i.val < 102 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨23, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 104 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 113 then (if i.val < 109 then (if i.val < 107 then (if i.val < 106 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]) else (if i.val < 108 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨25, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)])) else (if i.val < 111 then (if i.val < 110 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨25, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 112 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 117 then (if i.val < 115 then (if i.val < 114 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]) else (if i.val < 116 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)])) else (if i.val < 119 then (if i.val < 118 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]) else (if i.val < 120 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 181 then (if i.val < 151 then (if i.val < 136 then (if i.val < 128 then (if i.val < 124 then (if i.val < 122 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else (if i.val < 123 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)])) else (if i.val < 126 then (if i.val < 125 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)]) else (if i.val < 127 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 132 then (if i.val < 130 then (if i.val < 129 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)]) else (if i.val < 131 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])) else (if i.val < 134 then (if i.val < 133 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)]) else (if i.val < 135 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 143 then (if i.val < 139 then (if i.val < 137 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨126, of_decide_eq_true rfl⟩, true)] else (if i.val < 138 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])) else (if i.val < 141 then (if i.val < 140 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false)]) else (if i.val < 142 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 147 then (if i.val < 145 then (if i.val < 144 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)]) else (if i.val < 146 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])) else (if i.val < 149 then (if i.val < 148 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)]) else (if i.val < 150 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 166 then (if i.val < 158 then (if i.val < 154 then (if i.val < 152 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else (if i.val < 153 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])) else (if i.val < 156 then (if i.val < 155 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]) else (if i.val < 157 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 162 then (if i.val < 160 then (if i.val < 159 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]) else (if i.val < 161 then [(⟨32, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)])) else (if i.val < 164 then (if i.val < 163 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨33, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 165 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 173 then (if i.val < 169 then (if i.val < 167 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else (if i.val < 168 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)])) else (if i.val < 171 then (if i.val < 170 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]) else (if i.val < 172 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 177 then (if i.val < 175 then (if i.val < 174 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]) else (if i.val < 176 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, false)])) else (if i.val < 179 then (if i.val < 178 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]) else (if i.val < 180 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 211 then (if i.val < 196 then (if i.val < 188 then (if i.val < 184 then (if i.val < 182 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else (if i.val < 183 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 186 then (if i.val < 185 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]) else (if i.val < 187 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 192 then (if i.val < 190 then (if i.val < 189 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)]) else (if i.val < 191 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)])) else (if i.val < 194 then (if i.val < 193 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]) else (if i.val < 195 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 203 then (if i.val < 199 then (if i.val < 197 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨49, of_decide_eq_true rfl⟩, true)] else (if i.val < 198 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨120, of_decide_eq_true rfl⟩, false)])) else (if i.val < 201 then (if i.val < 200 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)]) else (if i.val < 202 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨126, of_decide_eq_true rfl⟩, true), (⟨61, of_decide_eq_true rfl⟩, false)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨29, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 207 then (if i.val < 205 then (if i.val < 204 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)]) else (if i.val < 206 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)])) else (if i.val < 209 then (if i.val < 208 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 210 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 226 then (if i.val < 218 then (if i.val < 214 then (if i.val < 212 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else (if i.val < 213 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])) else (if i.val < 216 then (if i.val < 215 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨61, of_decide_eq_true rfl⟩, false)]) else (if i.val < 217 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 222 then (if i.val < 220 then (if i.val < 219 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 221 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 224 then (if i.val < 223 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨131, of_decide_eq_true rfl⟩, true)]) else (if i.val < 225 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨137, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 234 then (if i.val < 230 then (if i.val < 228 then (if i.val < 227 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]) else (if i.val < 229 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)])) else (if i.val < 232 then (if i.val < 231 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]) else (if i.val < 233 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 238 then (if i.val < 236 then (if i.val < 235 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 237 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)])) else (if i.val < 240 then (if i.val < 239 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 241 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 363 then (if i.val < 302 then (if i.val < 272 then (if i.val < 257 then (if i.val < 249 then (if i.val < 245 then (if i.val < 243 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 244 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)])) else (if i.val < 247 then (if i.val < 246 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)]) else (if i.val < 248 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 253 then (if i.val < 251 then (if i.val < 250 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]) else (if i.val < 252 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)])) else (if i.val < 255 then (if i.val < 254 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]) else (if i.val < 256 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 264 then (if i.val < 260 then (if i.val < 258 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else (if i.val < 259 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)])) else (if i.val < 262 then (if i.val < 261 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 263 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 268 then (if i.val < 266 then (if i.val < 265 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]) else (if i.val < 267 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])) else (if i.val < 270 then (if i.val < 269 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 271 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true), (⟨71, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 287 then (if i.val < 279 then (if i.val < 275 then (if i.val < 273 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true), (⟨28, of_decide_eq_true rfl⟩, true)] else (if i.val < 274 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 277 then (if i.val < 276 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]) else (if i.val < 278 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 283 then (if i.val < 281 then (if i.val < 280 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 282 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true), (⟨86, of_decide_eq_true rfl⟩, true)])) else (if i.val < 285 then (if i.val < 284 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true), (⟨22, of_decide_eq_true rfl⟩, false)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)]) else (if i.val < 286 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 294 then (if i.val < 290 then (if i.val < 288 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)] else (if i.val < 289 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)])) else (if i.val < 292 then (if i.val < 291 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]) else (if i.val < 293 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 298 then (if i.val < 296 then (if i.val < 295 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)]) else (if i.val < 297 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true), (⟨28, of_decide_eq_true rfl⟩, true)])) else (if i.val < 300 then (if i.val < 299 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)]) else (if i.val < 301 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨54, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 332 then (if i.val < 317 then (if i.val < 309 then (if i.val < 305 then (if i.val < 303 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else (if i.val < 304 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 307 then (if i.val < 306 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)]) else (if i.val < 308 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 313 then (if i.val < 311 then (if i.val < 310 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)]) else (if i.val < 312 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false)])) else (if i.val < 315 then (if i.val < 314 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 316 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 324 then (if i.val < 320 then (if i.val < 318 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else (if i.val < 319 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)])) else (if i.val < 322 then (if i.val < 321 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 323 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 328 then (if i.val < 326 then (if i.val < 325 then [(⟨59, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)]) else (if i.val < 327 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)])) else (if i.val < 330 then (if i.val < 329 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨61, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)]) else (if i.val < 331 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 347 then (if i.val < 339 then (if i.val < 335 then (if i.val < 333 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else (if i.val < 334 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨63, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])) else (if i.val < 337 then (if i.val < 336 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]) else (if i.val < 338 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 343 then (if i.val < 341 then (if i.val < 340 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false)]) else (if i.val < 342 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])) else (if i.val < 345 then (if i.val < 344 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 346 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 355 then (if i.val < 351 then (if i.val < 349 then (if i.val < 348 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)]) else (if i.val < 350 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨73, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)])) else (if i.val < 353 then (if i.val < 352 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨73, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 354 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 359 then (if i.val < 357 then (if i.val < 356 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨75, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)]) else (if i.val < 358 then [(⟨75, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)])) else (if i.val < 361 then (if i.val < 360 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 362 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 423 then (if i.val < 393 then (if i.val < 378 then (if i.val < 370 then (if i.val < 366 then (if i.val < 364 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else (if i.val < 365 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])) else (if i.val < 368 then (if i.val < 367 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]) else (if i.val < 369 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true), (⟨93, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 374 then (if i.val < 372 then (if i.val < 371 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]) else (if i.val < 373 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])) else (if i.val < 376 then (if i.val < 375 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)]) else (if i.val < 377 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 385 then (if i.val < 381 then (if i.val < 379 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else (if i.val < 380 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)])) else (if i.val < 383 then (if i.val < 382 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 384 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 389 then (if i.val < 387 then (if i.val < 386 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]) else (if i.val < 388 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)])) else (if i.val < 391 then (if i.val < 390 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]) else (if i.val < 392 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 408 then (if i.val < 400 then (if i.val < 396 then (if i.val < 394 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else (if i.val < 395 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false)])) else (if i.val < 398 then (if i.val < 397 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)]) else (if i.val < 399 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 404 then (if i.val < 402 then (if i.val < 401 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨146, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨146, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true)]) else (if i.val < 403 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨146, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)])) else (if i.val < 406 then (if i.val < 405 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)]) else (if i.val < 407 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 415 then (if i.val < 411 then (if i.val < 409 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else (if i.val < 410 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)])) else (if i.val < 413 then (if i.val < 412 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)]) else (if i.val < 414 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 419 then (if i.val < 417 then (if i.val < 416 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]) else (if i.val < 418 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)])) else (if i.val < 421 then (if i.val < 420 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 422 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 453 then (if i.val < 438 then (if i.val < 430 then (if i.val < 426 then (if i.val < 424 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 425 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 428 then (if i.val < 427 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 429 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 434 then (if i.val < 432 then (if i.val < 431 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨77, of_decide_eq_true rfl⟩, true)]) else (if i.val < 433 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 436 then (if i.val < 435 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 437 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 445 then (if i.val < 441 then (if i.val < 439 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else (if i.val < 440 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 443 then (if i.val < 442 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)]) else (if i.val < 444 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 449 then (if i.val < 447 then (if i.val < 446 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]) else (if i.val < 448 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)])) else (if i.val < 451 then (if i.val < 450 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]) else (if i.val < 452 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 468 then (if i.val < 460 then (if i.val < 456 then (if i.val < 454 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else (if i.val < 455 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 458 then (if i.val < 457 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)]) else (if i.val < 459 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 464 then (if i.val < 462 then (if i.val < 461 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 463 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 466 then (if i.val < 465 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 467 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 476 then (if i.val < 472 then (if i.val < 470 then (if i.val < 469 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)]) else (if i.val < 471 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)])) else (if i.val < 474 then (if i.val < 473 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]) else (if i.val < 475 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 480 then (if i.val < 478 then (if i.val < 477 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]) else (if i.val < 479 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)])) else (if i.val < 482 then (if i.val < 481 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 483 then [(⟨129, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨56, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 726 then (if i.val < 605 then (if i.val < 544 then (if i.val < 514 then (if i.val < 499 then (if i.val < 491 then (if i.val < 487 then (if i.val < 485 then [(⟨129, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨86, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 486 then [(⟨129, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨86, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨98, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)])) else (if i.val < 489 then (if i.val < 488 then [(⟨129, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨98, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨94, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)]) else (if i.val < 490 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 495 then (if i.val < 493 then (if i.val < 492 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)]) else (if i.val < 494 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 497 then (if i.val < 496 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 498 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 506 then (if i.val < 502 then (if i.val < 500 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else (if i.val < 501 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)])) else (if i.val < 504 then (if i.val < 503 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 505 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 510 then (if i.val < 508 then (if i.val < 507 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)]) else (if i.val < 509 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 512 then (if i.val < 511 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]) else (if i.val < 513 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 529 then (if i.val < 521 then (if i.val < 517 then (if i.val < 515 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else (if i.val < 516 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true), (⟨138, of_decide_eq_true rfl⟩, true)])) else (if i.val < 519 then (if i.val < 518 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 520 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 525 then (if i.val < 523 then (if i.val < 522 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨61, of_decide_eq_true rfl⟩, false)]) else (if i.val < 524 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])) else (if i.val < 527 then (if i.val < 526 then [(⟨102, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]) else (if i.val < 528 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 536 then (if i.val < 532 then (if i.val < 530 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false)] else (if i.val < 531 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)])) else (if i.val < 534 then (if i.val < 533 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 535 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 540 then (if i.val < 538 then (if i.val < 537 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]) else (if i.val < 539 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)])) else (if i.val < 542 then (if i.val < 541 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]) else (if i.val < 543 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 574 then (if i.val < 559 then (if i.val < 551 then (if i.val < 547 then (if i.val < 545 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else (if i.val < 546 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)])) else (if i.val < 549 then (if i.val < 548 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]) else (if i.val < 550 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 555 then (if i.val < 553 then (if i.val < 552 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)]) else (if i.val < 554 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, false)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true), (⟨126, of_decide_eq_true rfl⟩, true)])) else (if i.val < 557 then (if i.val < 556 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)]) else (if i.val < 558 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 566 then (if i.val < 562 then (if i.val < 560 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else (if i.val < 561 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨29, of_decide_eq_true rfl⟩, false)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨69, of_decide_eq_true rfl⟩, false)])) else (if i.val < 564 then (if i.val < 563 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨61, of_decide_eq_true rfl⟩, false)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, false)]) else (if i.val < 565 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨93, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨126, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 570 then (if i.val < 568 then (if i.val < 567 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 569 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 572 then (if i.val < 571 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 573 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 589 then (if i.val < 581 then (if i.val < 577 then (if i.val < 575 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else (if i.val < 576 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)])) else (if i.val < 579 then (if i.val < 578 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]) else (if i.val < 580 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 585 then (if i.val < 583 then (if i.val < 582 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 584 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true), (⟨16, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)])) else (if i.val < 587 then (if i.val < 586 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)]) else (if i.val < 588 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 597 then (if i.val < 593 then (if i.val < 591 then (if i.val < 590 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 592 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 595 then (if i.val < 594 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 596 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true), (⟨71, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 601 then (if i.val < 599 then (if i.val < 598 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false)]) else (if i.val < 600 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])) else (if i.val < 603 then (if i.val < 602 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)]) else (if i.val < 604 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 665 then (if i.val < 635 then (if i.val < 620 then (if i.val < 612 then (if i.val < 608 then (if i.val < 606 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false)] else (if i.val < 607 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false)])) else (if i.val < 610 then (if i.val < 609 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 611 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 616 then (if i.val < 614 then (if i.val < 613 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)]) else (if i.val < 615 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)])) else (if i.val < 618 then (if i.val < 617 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)]) else (if i.val < 619 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 627 then (if i.val < 623 then (if i.val < 621 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else (if i.val < 622 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)])) else (if i.val < 625 then (if i.val < 624 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]) else (if i.val < 626 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 631 then (if i.val < 629 then (if i.val < 628 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]) else (if i.val < 630 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 633 then (if i.val < 632 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true), (⟨136, of_decide_eq_true rfl⟩, true)]) else (if i.val < 634 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 650 then (if i.val < 642 then (if i.val < 638 then (if i.val < 636 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else (if i.val < 637 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)])) else (if i.val < 640 then (if i.val < 639 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨125, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]) else (if i.val < 641 then [(⟨125, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨125, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 646 then (if i.val < 644 then (if i.val < 643 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]) else (if i.val < 645 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)])) else (if i.val < 648 then (if i.val < 647 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)]) else (if i.val < 649 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 657 then (if i.val < 653 then (if i.val < 651 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)] else (if i.val < 652 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 655 then (if i.val < 654 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 656 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 661 then (if i.val < 659 then (if i.val < 658 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)]) else (if i.val < 660 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)])) else (if i.val < 663 then (if i.val < 662 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)]) else (if i.val < 664 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 695 then (if i.val < 680 then (if i.val < 672 then (if i.val < 668 then (if i.val < 666 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else (if i.val < 667 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)])) else (if i.val < 670 then (if i.val < 669 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨49, of_decide_eq_true rfl⟩, true)]) else (if i.val < 671 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 676 then (if i.val < 674 then (if i.val < 673 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]) else (if i.val < 675 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)])) else (if i.val < 678 then (if i.val < 677 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 679 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 687 then (if i.val < 683 then (if i.val < 681 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else (if i.val < 682 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])) else (if i.val < 685 then (if i.val < 684 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]) else (if i.val < 686 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 691 then (if i.val < 689 then (if i.val < 688 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]) else (if i.val < 690 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)])) else (if i.val < 693 then (if i.val < 692 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]) else (if i.val < 694 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 710 then (if i.val < 702 then (if i.val < 698 then (if i.val < 696 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else (if i.val < 697 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])) else (if i.val < 700 then (if i.val < 699 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 701 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 706 then (if i.val < 704 then (if i.val < 703 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 705 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])) else (if i.val < 708 then (if i.val < 707 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 709 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 718 then (if i.val < 714 then (if i.val < 712 then (if i.val < 711 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)]) else (if i.val < 713 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨56, of_decide_eq_true rfl⟩, true)])) else (if i.val < 716 then (if i.val < 715 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 717 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 722 then (if i.val < 720 then (if i.val < 719 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)]) else (if i.val < 721 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])) else (if i.val < 724 then (if i.val < 723 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]) else (if i.val < 725 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 847 then (if i.val < 786 then (if i.val < 756 then (if i.val < 741 then (if i.val < 733 then (if i.val < 729 then (if i.val < 727 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else (if i.val < 728 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)])) else (if i.val < 731 then (if i.val < 730 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)]) else (if i.val < 732 then [(⟨145, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 737 then (if i.val < 735 then (if i.val < 734 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 736 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)])) else (if i.val < 739 then (if i.val < 738 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)]) else (if i.val < 740 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 748 then (if i.val < 744 then (if i.val < 742 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 743 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)])) else (if i.val < 746 then (if i.val < 745 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)]) else (if i.val < 747 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 752 then (if i.val < 750 then (if i.val < 749 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)]) else (if i.val < 751 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)])) else (if i.val < 754 then (if i.val < 753 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)]) else (if i.val < 755 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 771 then (if i.val < 763 then (if i.val < 759 then (if i.val < 757 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 758 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)])) else (if i.val < 761 then (if i.val < 760 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)]) else (if i.val < 762 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 767 then (if i.val < 765 then (if i.val < 764 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]) else (if i.val < 766 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)])) else (if i.val < 769 then (if i.val < 768 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false)]) else (if i.val < 770 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 778 then (if i.val < 774 then (if i.val < 772 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else (if i.val < 773 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)])) else (if i.val < 776 then (if i.val < 775 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)]) else (if i.val < 777 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 782 then (if i.val < 780 then (if i.val < 779 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)]) else (if i.val < 781 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])) else (if i.val < 784 then (if i.val < 783 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)]) else (if i.val < 785 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 816 then (if i.val < 801 then (if i.val < 793 then (if i.val < 789 then (if i.val < 787 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 788 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])) else (if i.val < 791 then (if i.val < 790 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)]) else (if i.val < 792 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 797 then (if i.val < 795 then (if i.val < 794 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 796 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)])) else (if i.val < 799 then (if i.val < 798 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)]) else (if i.val < 800 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 808 then (if i.val < 804 then (if i.val < 802 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 803 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)])) else (if i.val < 806 then (if i.val < 805 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)]) else (if i.val < 807 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 812 then (if i.val < 810 then (if i.val < 809 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)]) else (if i.val < 811 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)])) else (if i.val < 814 then (if i.val < 813 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]) else (if i.val < 815 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 831 then (if i.val < 823 then (if i.val < 819 then (if i.val < 817 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else (if i.val < 818 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)])) else (if i.val < 821 then (if i.val < 820 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]) else (if i.val < 822 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 827 then (if i.val < 825 then (if i.val < 824 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]) else (if i.val < 826 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)])) else (if i.val < 829 then (if i.val < 828 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)]) else (if i.val < 830 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 839 then (if i.val < 835 then (if i.val < 833 then (if i.val < 832 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]) else (if i.val < 834 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 837 then (if i.val < 836 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)]) else (if i.val < 838 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 843 then (if i.val < 841 then (if i.val < 840 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)]) else (if i.val < 842 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)])) else (if i.val < 845 then (if i.val < 844 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)]) else (if i.val < 846 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 908 then (if i.val < 877 then (if i.val < 862 then (if i.val < 854 then (if i.val < 850 then (if i.val < 848 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else (if i.val < 849 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)])) else (if i.val < 852 then (if i.val < 851 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)]) else (if i.val < 853 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 858 then (if i.val < 856 then (if i.val < 855 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 857 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])) else (if i.val < 860 then (if i.val < 859 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 861 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 869 then (if i.val < 865 then (if i.val < 863 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else (if i.val < 864 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)])) else (if i.val < 867 then (if i.val < 866 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)]) else (if i.val < 868 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 873 then (if i.val < 871 then (if i.val < 870 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)]) else (if i.val < 872 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)])) else (if i.val < 875 then (if i.val < 874 then [(⟨60, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 876 then [(⟨113, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 892 then (if i.val < 884 then (if i.val < 880 then (if i.val < 878 then [(⟨90, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else (if i.val < 879 then [(⟨130, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 882 then (if i.val < 881 then [(⟨117, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 883 then [(⟨115, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 888 then (if i.val < 886 then (if i.val < 885 then [(⟨128, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 887 then [(⟨141, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 890 then (if i.val < 889 then [(⟨26, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 891 then [(⟨25, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 900 then (if i.val < 896 then (if i.val < 894 then (if i.val < 893 then [(⟨27, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 895 then [(⟨86, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 898 then (if i.val < 897 then [(⟨134, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 899 then [(⟨146, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 904 then (if i.val < 902 then (if i.val < 901 then [(⟨32, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 903 then [(⟨65, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨112, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 906 then (if i.val < 905 then [(⟨100, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 907 then [(⟨118, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 938 then (if i.val < 923 then (if i.val < 915 then (if i.val < 911 then (if i.val < 909 then [(⟨41, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else (if i.val < 910 then [(⟨78, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 913 then (if i.val < 912 then [(⟨123, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 914 then [(⟨50, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 919 then (if i.val < 917 then (if i.val < 916 then [(⟨24, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 918 then [(⟨4, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 921 then (if i.val < 920 then [(⟨6, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 922 then [(⟨60, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 930 then (if i.val < 926 then (if i.val < 924 then [(⟨113, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else (if i.val < 925 then [(⟨82, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])) else (if i.val < 928 then (if i.val < 927 then [(⟨130, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 929 then [(⟨117, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 934 then (if i.val < 932 then (if i.val < 931 then [(⟨115, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 933 then [(⟨128, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])) else (if i.val < 936 then (if i.val < 935 then [(⟨141, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 937 then [(⟨26, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 953 then (if i.val < 945 then (if i.val < 941 then (if i.val < 939 then [(⟨25, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else (if i.val < 940 then [(⟨99, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])) else (if i.val < 943 then (if i.val < 942 then [(⟨98, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 944 then [(⟨87, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 949 then (if i.val < 947 then (if i.val < 946 then [(⟨136, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 948 then [(⟨81, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])) else (if i.val < 951 then (if i.val < 950 then [(⟨45, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 952 then [(⟨112, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 961 then (if i.val < 957 then (if i.val < 955 then (if i.val < 954 then [(⟨88, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 956 then [(⟨97, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])) else (if i.val < 959 then (if i.val < 958 then [(⟨78, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 960 then [(⟨123, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 965 then (if i.val < 963 then (if i.val < 962 then [(⟨50, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 964 then [(⟨24, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])) else (if i.val < 967 then (if i.val < 966 then [(⟨72, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 968 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, true)]))))))))))
/-- The coverage subtree at node 2; `checked2` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert2 : Certificate 149 1897 969 := (.reject ⟨968, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked2 : Certificate.checkMask projection candidates clauses 0 340282366920938463463374607431768211456 cert2 = true := by
  decide +kernel
/-- The coverage subtree at node 13; `checked13` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert13 : Certificate 149 1897 969 := (.reject ⟨879, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked13 : Certificate.checkMask projection candidates clauses 340282366920938463463374607431768211456 178406046658836717843386153577675316806025216 cert13 = true := by
  decide +kernel
/-- The coverage subtree at node 15; `checked15` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert15 : Certificate 149 1897 969 := (.reject ⟨927, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked15 : Certificate.checkMask projection candidates clauses 178406301870611906070749209555794323816054784 356812008247081702975671899758862208853868544 cert15 = true := by
  decide +kernel
/-- The coverage subtree at node 43; `checked43` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert43 : Certificate 149 1897 969 := (.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨0, of_decide_eq_true rfl⟩)
(.accept ⟨10, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨40, of_decide_eq_true rfl⟩)
(.accept ⟨50, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨238, of_decide_eq_true rfl⟩)
(.accept ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨278, of_decide_eq_true rfl⟩)
(.accept ⟨288, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨476, of_decide_eq_true rfl⟩)
(.accept ⟨486, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨516, of_decide_eq_true rfl⟩)
(.accept ⟨526, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨644, of_decide_eq_true rfl⟩)
(.accept ⟨654, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨684, of_decide_eq_true rfl⟩)
(.accept ⟨694, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1080, of_decide_eq_true rfl⟩)
(.accept ⟨1090, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1120, of_decide_eq_true rfl⟩)
(.accept ⟨1130, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1288, of_decide_eq_true rfl⟩)
(.accept ⟨1298, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1328, of_decide_eq_true rfl⟩)
(.accept ⟨1338, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨615, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨2, of_decide_eq_true rfl⟩)
(.accept ⟨12, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨42, of_decide_eq_true rfl⟩)
(.accept ⟨52, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨240, of_decide_eq_true rfl⟩)
(.accept ⟨250, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨280, of_decide_eq_true rfl⟩)
(.accept ⟨290, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨478, of_decide_eq_true rfl⟩)
(.accept ⟨488, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨518, of_decide_eq_true rfl⟩)
(.accept ⟨528, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨646, of_decide_eq_true rfl⟩)
(.accept ⟨656, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨686, of_decide_eq_true rfl⟩)
(.accept ⟨696, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1082, of_decide_eq_true rfl⟩)
(.accept ⟨1092, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1122, of_decide_eq_true rfl⟩)
(.accept ⟨1132, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1290, of_decide_eq_true rfl⟩)
(.accept ⟨1300, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1330, of_decide_eq_true rfl⟩)
(.accept ⟨1340, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨142, of_decide_eq_true rfl⟩)))))))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1, of_decide_eq_true rfl⟩)
(.accept ⟨11, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨41, of_decide_eq_true rfl⟩)
(.accept ⟨51, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨239, of_decide_eq_true rfl⟩)
(.accept ⟨249, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨279, of_decide_eq_true rfl⟩)
(.accept ⟨289, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨477, of_decide_eq_true rfl⟩)
(.accept ⟨487, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨517, of_decide_eq_true rfl⟩)
(.accept ⟨527, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨645, of_decide_eq_true rfl⟩)
(.accept ⟨655, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨685, of_decide_eq_true rfl⟩)
(.accept ⟨695, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1081, of_decide_eq_true rfl⟩)
(.accept ⟨1091, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1121, of_decide_eq_true rfl⟩)
(.accept ⟨1131, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1289, of_decide_eq_true rfl⟩)
(.accept ⟨1299, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1329, of_decide_eq_true rfl⟩)
(.accept ⟨1339, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨615, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨3, of_decide_eq_true rfl⟩)
(.accept ⟨13, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨43, of_decide_eq_true rfl⟩)
(.accept ⟨53, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨241, of_decide_eq_true rfl⟩)
(.accept ⟨251, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨281, of_decide_eq_true rfl⟩)
(.accept ⟨291, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨479, of_decide_eq_true rfl⟩)
(.accept ⟨489, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨519, of_decide_eq_true rfl⟩)
(.accept ⟨529, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨647, of_decide_eq_true rfl⟩)
(.accept ⟨657, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨687, of_decide_eq_true rfl⟩)
(.accept ⟨697, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1083, of_decide_eq_true rfl⟩)
(.accept ⟨1093, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1123, of_decide_eq_true rfl⟩)
(.accept ⟨1133, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1291, of_decide_eq_true rfl⟩)
(.accept ⟨1301, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1331, of_decide_eq_true rfl⟩)
(.accept ⟨1341, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨142, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨812, of_decide_eq_true rfl⟩)
(.accept ⟨822, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨852, of_decide_eq_true rfl⟩)
(.accept ⟨862, of_decide_eq_true rfl⟩)))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨892, of_decide_eq_true rfl⟩)
(.accept ⟨902, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨971, of_decide_eq_true rfl⟩)
(.accept ⟨981, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1454, of_decide_eq_true rfl⟩)
(.accept ⟨1464, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1494, of_decide_eq_true rfl⟩)
(.accept ⟨1504, of_decide_eq_true rfl⟩)))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨615, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨814, of_decide_eq_true rfl⟩)
(.accept ⟨824, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨854, of_decide_eq_true rfl⟩)
(.accept ⟨864, of_decide_eq_true rfl⟩)))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨894, of_decide_eq_true rfl⟩)
(.accept ⟨904, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨973, of_decide_eq_true rfl⟩)
(.accept ⟨983, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1456, of_decide_eq_true rfl⟩)
(.accept ⟨1466, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1496, of_decide_eq_true rfl⟩)
(.accept ⟨1506, of_decide_eq_true rfl⟩)))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨142, of_decide_eq_true rfl⟩)))))))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨813, of_decide_eq_true rfl⟩)
(.accept ⟨823, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨853, of_decide_eq_true rfl⟩)
(.accept ⟨863, of_decide_eq_true rfl⟩)))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨893, of_decide_eq_true rfl⟩)
(.accept ⟨903, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨972, of_decide_eq_true rfl⟩)
(.accept ⟨982, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1455, of_decide_eq_true rfl⟩)
(.accept ⟨1465, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1495, of_decide_eq_true rfl⟩)
(.accept ⟨1505, of_decide_eq_true rfl⟩)))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨615, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨815, of_decide_eq_true rfl⟩)
(.accept ⟨825, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨855, of_decide_eq_true rfl⟩)
(.accept ⟨865, of_decide_eq_true rfl⟩)))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨895, of_decide_eq_true rfl⟩)
(.accept ⟨905, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨974, of_decide_eq_true rfl⟩)
(.accept ⟨984, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1457, of_decide_eq_true rfl⟩)
(.accept ⟨1467, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1497, of_decide_eq_true rfl⟩)
(.accept ⟨1507, of_decide_eq_true rfl⟩)))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨731, of_decide_eq_true rfl⟩)))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.reject ⟨52, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨426, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨60, of_decide_eq_true rfl⟩)
(.accept ⟨70, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨80, of_decide_eq_true rfl⟩)
(.accept ⟨90, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨298, of_decide_eq_true rfl⟩)
(.accept ⟨308, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨318, of_decide_eq_true rfl⟩)
(.accept ⟨328, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨536, of_decide_eq_true rfl⟩)
(.accept ⟨546, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨556, of_decide_eq_true rfl⟩)
(.accept ⟨566, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨704, of_decide_eq_true rfl⟩)
(.accept ⟨714, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨724, of_decide_eq_true rfl⟩)
(.accept ⟨734, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1140, of_decide_eq_true rfl⟩)
(.accept ⟨1150, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1160, of_decide_eq_true rfl⟩)
(.accept ⟨1170, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1348, of_decide_eq_true rfl⟩)
(.accept ⟨1358, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1368, of_decide_eq_true rfl⟩)
(.accept ⟨1378, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨615, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨62, of_decide_eq_true rfl⟩)
(.accept ⟨72, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨82, of_decide_eq_true rfl⟩)
(.accept ⟨92, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨300, of_decide_eq_true rfl⟩)
(.accept ⟨310, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨320, of_decide_eq_true rfl⟩)
(.accept ⟨330, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨538, of_decide_eq_true rfl⟩)
(.accept ⟨548, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨558, of_decide_eq_true rfl⟩)
(.accept ⟨568, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨706, of_decide_eq_true rfl⟩)
(.accept ⟨716, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨726, of_decide_eq_true rfl⟩)
(.accept ⟨736, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1142, of_decide_eq_true rfl⟩)
(.accept ⟨1152, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1162, of_decide_eq_true rfl⟩)
(.accept ⟨1172, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1350, of_decide_eq_true rfl⟩)
(.accept ⟨1360, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1370, of_decide_eq_true rfl⟩)
(.accept ⟨1380, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨142, of_decide_eq_true rfl⟩)))))))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨61, of_decide_eq_true rfl⟩)
(.accept ⟨71, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨81, of_decide_eq_true rfl⟩)
(.accept ⟨91, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨299, of_decide_eq_true rfl⟩)
(.accept ⟨309, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨319, of_decide_eq_true rfl⟩)
(.accept ⟨329, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨537, of_decide_eq_true rfl⟩)
(.accept ⟨547, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨557, of_decide_eq_true rfl⟩)
(.accept ⟨567, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨705, of_decide_eq_true rfl⟩)
(.accept ⟨715, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨725, of_decide_eq_true rfl⟩)
(.accept ⟨735, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1141, of_decide_eq_true rfl⟩)
(.accept ⟨1151, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1161, of_decide_eq_true rfl⟩)
(.accept ⟨1171, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1349, of_decide_eq_true rfl⟩)
(.accept ⟨1359, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1369, of_decide_eq_true rfl⟩)
(.accept ⟨1379, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨615, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨63, of_decide_eq_true rfl⟩)
(.accept ⟨73, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨83, of_decide_eq_true rfl⟩)
(.accept ⟨93, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨301, of_decide_eq_true rfl⟩)
(.accept ⟨311, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨321, of_decide_eq_true rfl⟩)
(.accept ⟨331, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨539, of_decide_eq_true rfl⟩)
(.accept ⟨549, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨559, of_decide_eq_true rfl⟩)
(.accept ⟨569, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨707, of_decide_eq_true rfl⟩)
(.accept ⟨717, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨727, of_decide_eq_true rfl⟩)
(.accept ⟨737, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1143, of_decide_eq_true rfl⟩)
(.accept ⟨1153, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1163, of_decide_eq_true rfl⟩)
(.accept ⟨1173, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1351, of_decide_eq_true rfl⟩)
(.accept ⟨1361, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1371, of_decide_eq_true rfl⟩)
(.accept ⟨1381, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨142, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨168, of_decide_eq_true rfl⟩)
(.accept ⟨176, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨406, of_decide_eq_true rfl⟩)
(.accept ⟨414, of_decide_eq_true rfl⟩)))
(.reject ⟨615, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨170, of_decide_eq_true rfl⟩)
(.accept ⟨178, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨408, of_decide_eq_true rfl⟩)
(.accept ⟨416, of_decide_eq_true rfl⟩)))
(.reject ⟨142, of_decide_eq_true rfl⟩)))))))
(.reject ⟨49, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨30, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨200, of_decide_eq_true rfl⟩)
(.accept ⟨208, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨438, of_decide_eq_true rfl⟩)
(.accept ⟨446, of_decide_eq_true rfl⟩)))
(.reject ⟨615, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨202, of_decide_eq_true rfl⟩)
(.accept ⟨210, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨440, of_decide_eq_true rfl⟩)
(.accept ⟨448, of_decide_eq_true rfl⟩)))
(.reject ⟨142, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨169, of_decide_eq_true rfl⟩)
(.accept ⟨177, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨407, of_decide_eq_true rfl⟩)
(.accept ⟨415, of_decide_eq_true rfl⟩)))
(.reject ⟨615, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨171, of_decide_eq_true rfl⟩)
(.accept ⟨179, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨409, of_decide_eq_true rfl⟩)
(.accept ⟨417, of_decide_eq_true rfl⟩)))
(.reject ⟨142, of_decide_eq_true rfl⟩)))))))
(.reject ⟨49, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨30, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨201, of_decide_eq_true rfl⟩)
(.accept ⟨209, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨439, of_decide_eq_true rfl⟩)
(.accept ⟨447, of_decide_eq_true rfl⟩)))
(.reject ⟨615, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨203, of_decide_eq_true rfl⟩)
(.accept ⟨211, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨441, of_decide_eq_true rfl⟩)
(.accept ⟨449, of_decide_eq_true rfl⟩)))
(.reject ⟨142, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨672, of_decide_eq_true rfl⟩))
(.reject ⟨51, of_decide_eq_true rfl⟩)))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨732, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨932, of_decide_eq_true rfl⟩)
(.accept ⟨937, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨942, of_decide_eq_true rfl⟩)
(.accept ⟨947, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1011, of_decide_eq_true rfl⟩)
(.accept ⟨1016, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1021, of_decide_eq_true rfl⟩)
(.accept ⟨1026, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1534, of_decide_eq_true rfl⟩)
(.accept ⟨1539, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1544, of_decide_eq_true rfl⟩)
(.accept ⟨1549, of_decide_eq_true rfl⟩)))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨615, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨933, of_decide_eq_true rfl⟩)
(.accept ⟨938, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨943, of_decide_eq_true rfl⟩)
(.accept ⟨948, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1012, of_decide_eq_true rfl⟩)
(.accept ⟨1017, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1022, of_decide_eq_true rfl⟩)
(.accept ⟨1027, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1535, of_decide_eq_true rfl⟩)
(.accept ⟨1540, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1545, of_decide_eq_true rfl⟩)
(.accept ⟨1550, of_decide_eq_true rfl⟩)))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨142, of_decide_eq_true rfl⟩)))))))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨50, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1050, of_decide_eq_true rfl⟩)
(.accept ⟨1053, of_decide_eq_true rfl⟩))
(.reject ⟨615, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1051, of_decide_eq_true rfl⟩)
(.accept ⟨1054, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩)))))))
(.reject ⟨49, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨30, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1062, of_decide_eq_true rfl⟩)
(.accept ⟨1066, of_decide_eq_true rfl⟩))
(.reject ⟨615, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1063, of_decide_eq_true rfl⟩)
(.accept ⟨1067, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨672, of_decide_eq_true rfl⟩)))))))))
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨9, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨12, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨29, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨30, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1248, of_decide_eq_true rfl⟩)
(.accept ⟨1252, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1268, of_decide_eq_true rfl⟩)
(.accept ⟨1272, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1249, of_decide_eq_true rfl⟩)
(.accept ⟨1253, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1269, of_decide_eq_true rfl⟩)
(.accept ⟨1273, of_decide_eq_true rfl⟩)))))
(.reject ⟨51, of_decide_eq_true rfl⟩))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨732, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨50, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1571, of_decide_eq_true rfl⟩)
(.accept ⟨1573, of_decide_eq_true rfl⟩))))))))
(.reject ⟨142, of_decide_eq_true rfl⟩)))))))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked43 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 92842088117665439923997008624001709642874888 cert43 = true := by
  decide +kernel
/-- The coverage subtree at node 44; `checked44` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert44 : Certificate 149 1897 969 := (.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨167, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨58, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨168, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨169, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨170, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.reject ⟨171, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨173, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨349, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨356, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨407, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨6, of_decide_eq_true rfl⟩)
(.accept ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨46, of_decide_eq_true rfl⟩)
(.accept ⟨56, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨244, of_decide_eq_true rfl⟩)
(.accept ⟨254, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨284, of_decide_eq_true rfl⟩)
(.accept ⟨294, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨482, of_decide_eq_true rfl⟩)
(.accept ⟨492, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨522, of_decide_eq_true rfl⟩)
(.accept ⟨532, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨650, of_decide_eq_true rfl⟩)
(.accept ⟨660, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨690, of_decide_eq_true rfl⟩)
(.accept ⟨700, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1086, of_decide_eq_true rfl⟩)
(.accept ⟨1096, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1126, of_decide_eq_true rfl⟩)
(.accept ⟨1136, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1294, of_decide_eq_true rfl⟩)
(.accept ⟨1304, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1334, of_decide_eq_true rfl⟩)
(.accept ⟨1344, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨7, of_decide_eq_true rfl⟩)
(.accept ⟨17, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨47, of_decide_eq_true rfl⟩)
(.accept ⟨57, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨245, of_decide_eq_true rfl⟩)
(.accept ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨285, of_decide_eq_true rfl⟩)
(.accept ⟨295, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨483, of_decide_eq_true rfl⟩)
(.accept ⟨493, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨523, of_decide_eq_true rfl⟩)
(.accept ⟨533, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨651, of_decide_eq_true rfl⟩)
(.accept ⟨661, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨691, of_decide_eq_true rfl⟩)
(.accept ⟨701, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1087, of_decide_eq_true rfl⟩)
(.accept ⟨1097, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1127, of_decide_eq_true rfl⟩)
(.accept ⟨1137, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1295, of_decide_eq_true rfl⟩)
(.accept ⟨1305, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1335, of_decide_eq_true rfl⟩)
(.accept ⟨1345, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨818, of_decide_eq_true rfl⟩)
(.accept ⟨828, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨858, of_decide_eq_true rfl⟩)
(.accept ⟨868, of_decide_eq_true rfl⟩)))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨898, of_decide_eq_true rfl⟩)
(.accept ⟨908, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨977, of_decide_eq_true rfl⟩)
(.accept ⟨987, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1460, of_decide_eq_true rfl⟩)
(.accept ⟨1470, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1500, of_decide_eq_true rfl⟩)
(.accept ⟨1510, of_decide_eq_true rfl⟩)))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨819, of_decide_eq_true rfl⟩)
(.accept ⟨829, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨859, of_decide_eq_true rfl⟩)
(.accept ⟨869, of_decide_eq_true rfl⟩)))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨899, of_decide_eq_true rfl⟩)
(.accept ⟨909, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨978, of_decide_eq_true rfl⟩)
(.accept ⟨988, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1461, of_decide_eq_true rfl⟩)
(.accept ⟨1471, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1501, of_decide_eq_true rfl⟩)
(.accept ⟨1511, of_decide_eq_true rfl⟩)))
(.reject ⟨674, of_decide_eq_true rfl⟩))))))
(.reject ⟨731, of_decide_eq_true rfl⟩)))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨426, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨612, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨66, of_decide_eq_true rfl⟩)
(.accept ⟨76, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨86, of_decide_eq_true rfl⟩)
(.accept ⟨96, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨304, of_decide_eq_true rfl⟩)
(.accept ⟨314, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨324, of_decide_eq_true rfl⟩)
(.accept ⟨334, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨542, of_decide_eq_true rfl⟩)
(.accept ⟨552, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨562, of_decide_eq_true rfl⟩)
(.accept ⟨572, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨710, of_decide_eq_true rfl⟩)
(.accept ⟨720, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨730, of_decide_eq_true rfl⟩)
(.accept ⟨740, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1146, of_decide_eq_true rfl⟩)
(.accept ⟨1156, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1166, of_decide_eq_true rfl⟩)
(.accept ⟨1176, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1354, of_decide_eq_true rfl⟩)
(.accept ⟨1364, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1374, of_decide_eq_true rfl⟩)
(.accept ⟨1384, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨67, of_decide_eq_true rfl⟩)
(.accept ⟨77, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨87, of_decide_eq_true rfl⟩)
(.accept ⟨97, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨305, of_decide_eq_true rfl⟩)
(.accept ⟨315, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨325, of_decide_eq_true rfl⟩)
(.accept ⟨335, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨543, of_decide_eq_true rfl⟩)
(.accept ⟨553, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨563, of_decide_eq_true rfl⟩)
(.accept ⟨573, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨711, of_decide_eq_true rfl⟩)
(.accept ⟨721, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨731, of_decide_eq_true rfl⟩)
(.accept ⟨741, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1147, of_decide_eq_true rfl⟩)
(.accept ⟨1157, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1167, of_decide_eq_true rfl⟩)
(.accept ⟨1177, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1355, of_decide_eq_true rfl⟩)
(.accept ⟨1365, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1375, of_decide_eq_true rfl⟩)
(.accept ⟨1385, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨732, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨935, of_decide_eq_true rfl⟩)
(.accept ⟨940, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨945, of_decide_eq_true rfl⟩)
(.accept ⟨950, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1014, of_decide_eq_true rfl⟩)
(.accept ⟨1019, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1024, of_decide_eq_true rfl⟩)
(.accept ⟨1029, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1537, of_decide_eq_true rfl⟩)
(.accept ⟨1542, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1547, of_decide_eq_true rfl⟩)
(.accept ⟨1552, of_decide_eq_true rfl⟩)))
(.reject ⟨674, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨595, of_decide_eq_true rfl⟩))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨60, of_decide_eq_true rfl⟩)))
(.reject ⟨404, of_decide_eq_true rfl⟩)))
(.reject ⟨161, of_decide_eq_true rfl⟩)))
(.reject ⟨176, of_decide_eq_true rfl⟩))))))))
(.reject ⟨140, of_decide_eq_true rfl⟩))))
(.reject ⟨57, of_decide_eq_true rfl⟩)))
(.reject ⟨165, of_decide_eq_true rfl⟩))
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.reject ⟨159, of_decide_eq_true rfl⟩))
(.reject ⟨157, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked44 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168382789648384 92842088117665439923997008624001434764967944 cert44 = true := by
  decide +kernel
/-- The coverage subtree at node 42; `checked42` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert42 : Certificate 149 1897 969 := .split ⟨38, of_decide_eq_true rfl⟩ cert43 cert44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked42 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 92842088117665439923997008624001434764967944 cert42 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 92842088117665439923997008624001434764967944 535218225047101876335320701918168382789648384 92842088117665439923997008624001709642874888 ⟨38, of_decide_eq_true rfl⟩ cert43 cert44 (by decide +kernel) checked43 checked44
/-- The coverage subtree at node 45; `checked45` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert45 : Certificate 149 1897 969 := (.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨573, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨574, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨349, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.reject ⟨350, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨407, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨575, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨356, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨357, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨578, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨579, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨582, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨4, of_decide_eq_true rfl⟩)
(.accept ⟨14, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨44, of_decide_eq_true rfl⟩)
(.accept ⟨54, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨242, of_decide_eq_true rfl⟩)
(.accept ⟨252, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨282, of_decide_eq_true rfl⟩)
(.accept ⟨292, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨480, of_decide_eq_true rfl⟩)
(.accept ⟨490, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨520, of_decide_eq_true rfl⟩)
(.accept ⟨530, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨648, of_decide_eq_true rfl⟩)
(.accept ⟨658, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨688, of_decide_eq_true rfl⟩)
(.accept ⟨698, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1084, of_decide_eq_true rfl⟩)
(.accept ⟨1094, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1124, of_decide_eq_true rfl⟩)
(.accept ⟨1134, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1292, of_decide_eq_true rfl⟩)
(.accept ⟨1302, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1332, of_decide_eq_true rfl⟩)
(.accept ⟨1342, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨5, of_decide_eq_true rfl⟩)
(.accept ⟨15, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨45, of_decide_eq_true rfl⟩)
(.accept ⟨55, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨243, of_decide_eq_true rfl⟩)
(.accept ⟨253, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨283, of_decide_eq_true rfl⟩)
(.accept ⟨293, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨481, of_decide_eq_true rfl⟩)
(.accept ⟨491, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨521, of_decide_eq_true rfl⟩)
(.accept ⟨531, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨649, of_decide_eq_true rfl⟩)
(.accept ⟨659, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨689, of_decide_eq_true rfl⟩)
(.accept ⟨699, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1085, of_decide_eq_true rfl⟩)
(.accept ⟨1095, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1125, of_decide_eq_true rfl⟩)
(.accept ⟨1135, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1293, of_decide_eq_true rfl⟩)
(.accept ⟨1303, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1333, of_decide_eq_true rfl⟩)
(.accept ⟨1343, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨816, of_decide_eq_true rfl⟩)
(.accept ⟨826, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨856, of_decide_eq_true rfl⟩)
(.accept ⟨866, of_decide_eq_true rfl⟩)))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨896, of_decide_eq_true rfl⟩)
(.accept ⟨906, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨975, of_decide_eq_true rfl⟩)
(.accept ⟨985, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1458, of_decide_eq_true rfl⟩)
(.accept ⟨1468, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1498, of_decide_eq_true rfl⟩)
(.accept ⟨1508, of_decide_eq_true rfl⟩)))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨817, of_decide_eq_true rfl⟩)
(.accept ⟨827, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨857, of_decide_eq_true rfl⟩)
(.accept ⟨867, of_decide_eq_true rfl⟩)))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨897, of_decide_eq_true rfl⟩)
(.accept ⟨907, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨976, of_decide_eq_true rfl⟩)
(.accept ⟨986, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1459, of_decide_eq_true rfl⟩)
(.accept ⟨1469, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1499, of_decide_eq_true rfl⟩)
(.accept ⟨1509, of_decide_eq_true rfl⟩)))
(.reject ⟨674, of_decide_eq_true rfl⟩))))))
(.reject ⟨731, of_decide_eq_true rfl⟩)))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.reject ⟨52, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨426, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨410, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨612, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨64, of_decide_eq_true rfl⟩)
(.accept ⟨74, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨84, of_decide_eq_true rfl⟩)
(.accept ⟨94, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨302, of_decide_eq_true rfl⟩)
(.accept ⟨312, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨322, of_decide_eq_true rfl⟩)
(.accept ⟨332, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨540, of_decide_eq_true rfl⟩)
(.accept ⟨550, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨560, of_decide_eq_true rfl⟩)
(.accept ⟨570, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨708, of_decide_eq_true rfl⟩)
(.accept ⟨718, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨728, of_decide_eq_true rfl⟩)
(.accept ⟨738, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1144, of_decide_eq_true rfl⟩)
(.accept ⟨1154, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1164, of_decide_eq_true rfl⟩)
(.accept ⟨1174, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1352, of_decide_eq_true rfl⟩)
(.accept ⟨1362, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1372, of_decide_eq_true rfl⟩)
(.accept ⟨1382, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨65, of_decide_eq_true rfl⟩)
(.accept ⟨75, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨85, of_decide_eq_true rfl⟩)
(.accept ⟨95, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨303, of_decide_eq_true rfl⟩)
(.accept ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨323, of_decide_eq_true rfl⟩)
(.accept ⟨333, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨541, of_decide_eq_true rfl⟩)
(.accept ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨561, of_decide_eq_true rfl⟩)
(.accept ⟨571, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨709, of_decide_eq_true rfl⟩)
(.accept ⟨719, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨729, of_decide_eq_true rfl⟩)
(.accept ⟨739, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1145, of_decide_eq_true rfl⟩)
(.accept ⟨1155, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1165, of_decide_eq_true rfl⟩)
(.accept ⟨1175, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1353, of_decide_eq_true rfl⟩)
(.accept ⟨1363, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1373, of_decide_eq_true rfl⟩)
(.accept ⟨1383, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨172, of_decide_eq_true rfl⟩)
(.accept ⟨180, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨410, of_decide_eq_true rfl⟩)
(.accept ⟨418, of_decide_eq_true rfl⟩)))
(.reject ⟨49, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨30, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨204, of_decide_eq_true rfl⟩)
(.accept ⟨212, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨442, of_decide_eq_true rfl⟩)
(.accept ⟨450, of_decide_eq_true rfl⟩)))))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨173, of_decide_eq_true rfl⟩)
(.accept ⟨181, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨411, of_decide_eq_true rfl⟩)
(.accept ⟨419, of_decide_eq_true rfl⟩)))
(.reject ⟨49, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨30, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨205, of_decide_eq_true rfl⟩)
(.accept ⟨213, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨443, of_decide_eq_true rfl⟩)
(.accept ⟨451, of_decide_eq_true rfl⟩)))))))
(.reject ⟨672, of_decide_eq_true rfl⟩))
(.reject ⟨51, of_decide_eq_true rfl⟩)))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨732, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨934, of_decide_eq_true rfl⟩)
(.accept ⟨939, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨944, of_decide_eq_true rfl⟩)
(.accept ⟨949, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1013, of_decide_eq_true rfl⟩)
(.accept ⟨1018, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1023, of_decide_eq_true rfl⟩)
(.accept ⟨1028, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1536, of_decide_eq_true rfl⟩)
(.accept ⟨1541, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1546, of_decide_eq_true rfl⟩)
(.accept ⟨1551, of_decide_eq_true rfl⟩)))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨50, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1052, of_decide_eq_true rfl⟩)
(.accept ⟨1055, of_decide_eq_true rfl⟩))
(.reject ⟨49, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨30, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1064, of_decide_eq_true rfl⟩)
(.accept ⟨1068, of_decide_eq_true rfl⟩))))
(.reject ⟨672, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨21, of_decide_eq_true rfl⟩))))))
(.reject ⟨676, of_decide_eq_true rfl⟩))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨352, of_decide_eq_true rfl⟩))
(.reject ⟨15, of_decide_eq_true rfl⟩))
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨167, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨168, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨173, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨8, of_decide_eq_true rfl⟩)
(.accept ⟨18, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨48, of_decide_eq_true rfl⟩)
(.accept ⟨58, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨246, of_decide_eq_true rfl⟩)
(.accept ⟨256, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨286, of_decide_eq_true rfl⟩)
(.accept ⟨296, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨484, of_decide_eq_true rfl⟩)
(.accept ⟨494, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨524, of_decide_eq_true rfl⟩)
(.accept ⟨534, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨652, of_decide_eq_true rfl⟩)
(.accept ⟨662, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨692, of_decide_eq_true rfl⟩)
(.accept ⟨702, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1088, of_decide_eq_true rfl⟩)
(.accept ⟨1098, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1128, of_decide_eq_true rfl⟩)
(.accept ⟨1138, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1296, of_decide_eq_true rfl⟩)
(.accept ⟨1306, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1336, of_decide_eq_true rfl⟩)
(.accept ⟨1346, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨9, of_decide_eq_true rfl⟩)
(.accept ⟨19, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨49, of_decide_eq_true rfl⟩)
(.accept ⟨59, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨247, of_decide_eq_true rfl⟩)
(.accept ⟨257, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨287, of_decide_eq_true rfl⟩)
(.accept ⟨297, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨485, of_decide_eq_true rfl⟩)
(.accept ⟨495, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨525, of_decide_eq_true rfl⟩)
(.accept ⟨535, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨653, of_decide_eq_true rfl⟩)
(.accept ⟨663, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨693, of_decide_eq_true rfl⟩)
(.accept ⟨703, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1089, of_decide_eq_true rfl⟩)
(.accept ⟨1099, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1129, of_decide_eq_true rfl⟩)
(.accept ⟨1139, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1297, of_decide_eq_true rfl⟩)
(.accept ⟨1307, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1337, of_decide_eq_true rfl⟩)
(.accept ⟨1347, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨820, of_decide_eq_true rfl⟩)
(.accept ⟨830, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨860, of_decide_eq_true rfl⟩)
(.accept ⟨870, of_decide_eq_true rfl⟩)))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨900, of_decide_eq_true rfl⟩)
(.accept ⟨910, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨979, of_decide_eq_true rfl⟩)
(.accept ⟨989, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1462, of_decide_eq_true rfl⟩)
(.accept ⟨1472, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1502, of_decide_eq_true rfl⟩)
(.accept ⟨1512, of_decide_eq_true rfl⟩)))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨821, of_decide_eq_true rfl⟩)
(.accept ⟨831, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨861, of_decide_eq_true rfl⟩)
(.accept ⟨871, of_decide_eq_true rfl⟩)))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨901, of_decide_eq_true rfl⟩)
(.accept ⟨911, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨980, of_decide_eq_true rfl⟩)
(.accept ⟨990, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1463, of_decide_eq_true rfl⟩)
(.accept ⟨1473, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1503, of_decide_eq_true rfl⟩)
(.accept ⟨1513, of_decide_eq_true rfl⟩)))
(.reject ⟨674, of_decide_eq_true rfl⟩))))))
(.reject ⟨731, of_decide_eq_true rfl⟩)))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.reject ⟨52, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨426, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨612, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨68, of_decide_eq_true rfl⟩)
(.accept ⟨78, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨88, of_decide_eq_true rfl⟩)
(.accept ⟨98, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨306, of_decide_eq_true rfl⟩)
(.accept ⟨316, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨326, of_decide_eq_true rfl⟩)
(.accept ⟨336, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨544, of_decide_eq_true rfl⟩)
(.accept ⟨554, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨564, of_decide_eq_true rfl⟩)
(.accept ⟨574, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨712, of_decide_eq_true rfl⟩)
(.accept ⟨722, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨732, of_decide_eq_true rfl⟩)
(.accept ⟨742, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1148, of_decide_eq_true rfl⟩)
(.accept ⟨1158, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1168, of_decide_eq_true rfl⟩)
(.accept ⟨1178, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1356, of_decide_eq_true rfl⟩)
(.accept ⟨1366, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1376, of_decide_eq_true rfl⟩)
(.accept ⟨1386, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨69, of_decide_eq_true rfl⟩)
(.accept ⟨79, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨89, of_decide_eq_true rfl⟩)
(.accept ⟨99, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨307, of_decide_eq_true rfl⟩)
(.accept ⟨317, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨327, of_decide_eq_true rfl⟩)
(.accept ⟨337, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨545, of_decide_eq_true rfl⟩)
(.accept ⟨555, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨565, of_decide_eq_true rfl⟩)
(.accept ⟨575, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨713, of_decide_eq_true rfl⟩)
(.accept ⟨723, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨733, of_decide_eq_true rfl⟩)
(.accept ⟨743, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1149, of_decide_eq_true rfl⟩)
(.accept ⟨1159, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1169, of_decide_eq_true rfl⟩)
(.accept ⟨1179, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1357, of_decide_eq_true rfl⟩)
(.accept ⟨1367, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1377, of_decide_eq_true rfl⟩)
(.accept ⟨1387, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨732, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨936, of_decide_eq_true rfl⟩)
(.accept ⟨941, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨946, of_decide_eq_true rfl⟩)
(.accept ⟨951, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1015, of_decide_eq_true rfl⟩)
(.accept ⟨1020, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1025, of_decide_eq_true rfl⟩)
(.accept ⟨1030, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1538, of_decide_eq_true rfl⟩)
(.accept ⟨1543, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1548, of_decide_eq_true rfl⟩)
(.accept ⟨1553, of_decide_eq_true rfl⟩)))
(.reject ⟨674, of_decide_eq_true rfl⟩))))))))
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨174, of_decide_eq_true rfl⟩)
(.accept ⟨182, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨412, of_decide_eq_true rfl⟩)
(.accept ⟨420, of_decide_eq_true rfl⟩)))
(.reject ⟨49, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨30, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨206, of_decide_eq_true rfl⟩)
(.accept ⟨214, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨444, of_decide_eq_true rfl⟩)
(.accept ⟨452, of_decide_eq_true rfl⟩)))))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨175, of_decide_eq_true rfl⟩)
(.accept ⟨183, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨413, of_decide_eq_true rfl⟩)
(.accept ⟨421, of_decide_eq_true rfl⟩)))
(.reject ⟨49, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨30, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨207, of_decide_eq_true rfl⟩)
(.accept ⟨215, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨445, of_decide_eq_true rfl⟩)
(.accept ⟨453, of_decide_eq_true rfl⟩)))))))
(.reject ⟨672, of_decide_eq_true rfl⟩))
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨9, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨12, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨30, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1250, of_decide_eq_true rfl⟩)
(.accept ⟨1254, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1270, of_decide_eq_true rfl⟩)
(.accept ⟨1274, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1251, of_decide_eq_true rfl⟩)
(.accept ⟨1255, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1271, of_decide_eq_true rfl⟩)
(.accept ⟨1275, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨51, of_decide_eq_true rfl⟩))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨732, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨50, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨158, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨30, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1065, of_decide_eq_true rfl⟩)
(.accept ⟨1069, of_decide_eq_true rfl⟩))
(.reject ⟨672, of_decide_eq_true rfl⟩))
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨12, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1572, of_decide_eq_true rfl⟩)
(.accept ⟨1574, of_decide_eq_true rfl⟩)))))))))))))))))))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨176, of_decide_eq_true rfl⟩))))
(.reject ⟨57, of_decide_eq_true rfl⟩)))
(.reject ⟨157, of_decide_eq_true rfl⟩)))
(.reject ⟨595, of_decide_eq_true rfl⟩)))))))
(.reject ⟨142, of_decide_eq_true rfl⟩))))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨60, of_decide_eq_true rfl⟩)))
(.reject ⟨404, of_decide_eq_true rfl⟩)))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked45 : Certificate.checkMask projection candidates clauses 535218225049698024764588115732433356076351488 92842088115069291494729594809736186600357896 cert45 = true := by
  decide +kernel
/-- The coverage subtree at node 41; `checked41` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert41 : Certificate 149 1897 969 := .split ⟨111, of_decide_eq_true rfl⟩ cert42 cert45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked41 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 92842088115069291494729594809736186600357896 cert41 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 92842088115069291494729594809736186600357896 535218225049698024764588115732433356076351488 92842088117665439923997008624001434764967944 ⟨111, of_decide_eq_true rfl⟩ cert42 cert45 (by decide +kernel) checked42 checked45
/-- The coverage subtree at node 46; `checked46` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert46 : Certificate 149 1897 969 := (.reject ⟨736, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked46 : Certificate.checkMask projection candidates clauses 624421205841224368901463575008761553935663104 3639107320946798928586721719142740576436232 cert46 = true := by
  decide +kernel
/-- The coverage subtree at node 40; `checked40` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert40 : Certificate 149 1897 969 := .split ⟨146, of_decide_eq_true rfl⟩ cert41 cert46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked40 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 3639107320946798928586721719142740576436232 cert40 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 3639107320946798928586721719142740576436232 624421205841224368901463575008761553935663104 92842088115069291494729594809736186600357896 ⟨146, of_decide_eq_true rfl⟩ cert41 cert46 (by decide +kernel) checked41 checked46
/-- The coverage subtree at node 47; `checked47` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert47 : Certificate 149 1897 969 := (.reject ⟨641, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked47 : Certificate.checkMask projection candidates clauses 535218267582397741452628634839994036882767872 3639064785650933811278788797316811605409800 cert47 = true := by
  decide +kernel
/-- The coverage subtree at node 39; `checked39` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert39 : Certificate 149 1897 969 := .split ⟨125, of_decide_eq_true rfl⟩ cert40 cert47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked39 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 3639064785650933811278788797316811605409800 cert39 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 3639064785650933811278788797316811605409800 535218267582397741452628634839994036882767872 3639107320946798928586721719142740576436232 ⟨125, of_decide_eq_true rfl⟩ cert40 cert47 (by decide +kernel) checked40 checked47
/-- The coverage subtree at node 48; `checked48` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert48 : Certificate 149 1897 969 := (.reject ⟨338, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked48 : Certificate.checkMask projection candidates clauses 535218225047101876335320738811656255330844672 3639064785650933811278751903828664186306568 cert48 = true := by
  decide +kernel
/-- The coverage subtree at node 38; `checked38` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert38 : Certificate 149 1897 969 := .split ⟨65, of_decide_eq_true rfl⟩ cert39 cert48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked38 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 3639064785650933811278751903828664186306568 cert38 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 3639064785650933811278751903828664186306568 535218225047101876335320738811656255330844672 3639064785650933811278788797316811605409800 ⟨65, of_decide_eq_true rfl⟩ cert39 cert48 (by decide +kernel) checked39 checked48
/-- The coverage subtree at node 49; `checked49` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert49 : Certificate 149 1897 969 := (.reject ⟨727, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked49 : Certificate.checkMask projection candidates clauses 538005818196918204228012666702249153099988992 851471635834605918586787119747618998059016 cert49 = true := by
  decide +kernel
/-- The coverage subtree at node 37; `checked37` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert37 : Certificate 149 1897 969 := .split ⟨141, of_decide_eq_true rfl⟩ cert38 cert49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked37 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 851471635834605918586787119747618998059016 cert37 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 851471635834605918586787119747618998059016 538005818196918204228012666702249153099988992 3639064785650933811278751903828664186306568 ⟨141, of_decide_eq_true rfl⟩ cert38 cert49 (by decide +kernel) checked38 checked49
/-- The coverage subtree at node 50; `checked50` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert50 : Certificate 149 1897 969 := (.reject ⟨398, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked50 : Certificate.checkMask projection candidates clauses 535218225047101876336529627737782737086447616 851471635834605917377861300132989823352840 cert50 = true := by
  decide +kernel
/-- The coverage subtree at node 36; `checked36` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert36 : Certificate 149 1897 969 := .split ⟨80, of_decide_eq_true rfl⟩ cert37 cert50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked36 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 851471635834605917377861300132989823352840 cert36 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 851471635834605917377861300132989823352840 535218225047101876336529627737782737086447616 851471635834605918586787119747618998059016 ⟨80, of_decide_eq_true rfl⟩ cert37 cert50 (by decide +kernel) checked37 checked50
/-- The coverage subtree at node 51; `checked51` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert51 : Certificate 149 1897 969 := (.reject ⟨724, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked51 : Certificate.checkMask projection candidates clauses 535915123334555958308493693114188369208803328 154573348380523944204870104112728526290952 cert51 = true := by
  decide +kernel
/-- The coverage subtree at node 35; `checked35` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert35 : Certificate 149 1897 969 := .split ⟨139, of_decide_eq_true rfl⟩ cert36 cert51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked35 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 154573348380523944204870104112728526290952 cert35 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 154573348380523944204870104112728526290952 535915123334555958308493693114188369208803328 851471635834605917377861300132989823352840 ⟨139, of_decide_eq_true rfl⟩ cert36 cert51 (by decide +kernel) checked36 checked51
/-- The coverage subtree at node 52; `checked52` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert52 : Certificate 149 1897 969 := (.reject ⟨709, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked52 : Certificate.checkMask projection candidates clauses 535305337333033636581967325817670640573874176 67461062448763697558246204610195864158216 cert52 = true := by
  decide +kernel
/-- The coverage subtree at node 34; `checked34` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert34 : Certificate 149 1897 969 := .split ⟨136, of_decide_eq_true rfl⟩ cert35 cert52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked34 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 67461062448763697558246204610195864158216 cert34 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 67461062448763697558246204610195864158216 535305337333033636581967325817670640573874176 154573348380523944204870104112728526290952 ⟨136, of_decide_eq_true rfl⟩ cert35 cert52 (by decide +kernel) checked35 checked52
/-- The coverage subtree at node 53; `checked53` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert53 : Certificate 149 1897 969 := (.reject ⟨599, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked53 : Certificate.checkMask projection candidates clauses 535218225130178626071877943974656049179262976 67460979372013961001004148122254596636680 cert53 = true := by
  decide +kernel
/-- The coverage subtree at node 33; `checked33` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert33 : Certificate 149 1897 969 := .split ⟨116, of_decide_eq_true rfl⟩ cert34 cert53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked33 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 67460979372013961001004148122254596636680 cert33 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 67460979372013961001004148122254596636680 535218225130178626071877943974656049179262976 67461062448763697558246204610195864158216 ⟨116, of_decide_eq_true rfl⟩ cert34 cert53 (by decide +kernel) checked34 checked53
/-- The coverage subtree at node 54; `checked54` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert54 : Certificate 149 1897 969 := (.reject ⟨524, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked54 : Certificate.checkMask projection candidates clauses 535218225047104411636521158376971101318152192 67460979369478659800547689319261190225928 cert54 = true := by
  decide +kernel
/-- The coverage subtree at node 32; `checked32` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert32 : Certificate 149 1897 969 := .split ⟨101, of_decide_eq_true rfl⟩ cert33 cert54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked32 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 67460979369478659800547689319261190225928 cert32 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 67460979369478659800547689319261190225928 535218225047104411636521158376971101318152192 67460979372013961001004148122254596636680 ⟨101, of_decide_eq_true rfl⟩ cert33 cert54 (by decide +kernel) checked33 checked54
/-- The coverage subtree at node 55; `checked55` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert55 : Certificate 149 1897 969 := (.reject ⟨705, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked55 : Certificate.checkMask projection candidates clauses 535261781190067756458644013867919374242807808 23904836403598536477235739567994859159560 cert55 = true := by
  decide +kernel
/-- The coverage subtree at node 31; `checked31` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert31 : Certificate 149 1897 969 := .split ⟨135, of_decide_eq_true rfl⟩ cert32 cert55
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked31 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 23904836403598536477235739567994859159560 cert31 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 23904836403598536477235739567994859159560 535261781190067756458644013867919374242807808 67460979369478659800547689319261190225928 ⟨135, of_decide_eq_true rfl⟩ cert32 cert55 (by decide +kernel) checked32 checked55
/-- The coverage subtree at node 56; `checked56` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert56 : Certificate 149 1897 969 := (.reject ⟨703, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked56 : Certificate.checkMask projection candidates clauses 535240003118584816396982357893043741077274624 2126764920658474815579764692361693626376 cert56 = true := by
  decide +kernel
/-- The coverage subtree at node 30; `checked30` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert30 : Certificate 149 1897 969 := .split ⟨134, of_decide_eq_true rfl⟩ cert31 cert56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked30 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 2126764920658474815579764692361693626376 cert30 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 2126764920658474815579764692361693626376 535240003118584816396982357893043741077274624 23904836403598536477235739567994859159560 ⟨134, of_decide_eq_true rfl⟩ cert31 cert56 (by decide +kernel) checked31 checked56
/-- The coverage subtree at node 57; `checked57` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert57 : Certificate 149 1897 969 := (.reject ⟨675, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked57 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741448 2126764920658474815579764692361693626368 cert57 = true := by
  decide +kernel
/-- The coverage subtree at node 29; `checked29` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert29 : Certificate 149 1897 969 := .split ⟨3, of_decide_eq_true rfl⟩ cert30 cert57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked29 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 2126764920658474815579764692361693626368 cert29 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 2126764920658474815579764692361693626368 535218225047101876335320701918168107911741448 2126764920658474815579764692361693626376 ⟨3, of_decide_eq_true rfl⟩ cert30 cert57 (by decide +kernel) checked30 checked57
/-- The coverage subtree at node 58; `checked58` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert58 : Certificate 149 1897 969 := (.reject ⟨419, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked58 : Certificate.checkMask projection candidates clauses 535218225047101876344992108475085141309390848 2126764920658465144173207775328295976960 cert58 = true := by
  decide +kernel
/-- The coverage subtree at node 28; `checked28` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert28 : Certificate 149 1897 969 := .split ⟨83, of_decide_eq_true rfl⟩ cert29 cert58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked28 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 2126764920658465144173207775328295976960 cert28 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 2126764920658465144173207775328295976960 535218225047101876344992108475085141309390848 2126764920658474815579764692361693626368 ⟨83, of_decide_eq_true rfl⟩ cert29 cert58 (by decide +kernel) checked29 checked58
/-- The coverage subtree at node 59; `checked59` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert59 : Certificate 149 1897 969 := (.reject ⟨220, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked59 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918172505958252544 2126764920658465144173207770930249465856 cert59 = true := by
  decide +kernel
/-- The coverage subtree at node 27; `checked27` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert27 : Certificate 149 1897 969 := .split ⟨42, of_decide_eq_true rfl⟩ cert28 cert59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked27 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 2126764920658465144173207770930249465856 cert27 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 2126764920658465144173207770930249465856 535218225047101876335320701918172505958252544 2126764920658465144173207775328295976960 ⟨42, of_decide_eq_true rfl⟩ cert28 cert59 (by decide +kernel) checked28 checked59
/-- The coverage subtree at node 60; `checked60` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert60 : Certificate 149 1897 969 := (.reject ⟨695, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked60 : Certificate.checkMask projection candidates clauses 535219586176569560089174555416597834984587264 765635452974711290319709341203176620032 cert60 = true := by
  decide +kernel
/-- The coverage subtree at node 26; `checked26` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert26 : Certificate 149 1897 969 := .split ⟨130, of_decide_eq_true rfl⟩ cert27 cert60
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked26 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 765635452974711290319709341203176620032 cert26 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 765635452974711290319709341203176620032 535219586176569560089174555416597834984587264 2126764920658465144173207770930249465856 ⟨130, of_decide_eq_true rfl⟩ cert27 cert60 (by decide +kernel) checked27 checked60
/-- The coverage subtree at node 61; `checked61` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert61 : Certificate 149 1897 969 := (.reject ⟨531, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked61 : Certificate.checkMask projection candidates clauses 535218225047142441154528005259016002414313472 765635412409892083016368493308674048000 cert61 = true := by
  decide +kernel
/-- The coverage subtree at node 25; `checked25` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert25 : Certificate 149 1897 969 := .split ⟨105, of_decide_eq_true rfl⟩ cert26 cert61
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked25 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 765635412409892083016368493308674048000 cert25 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 765635412409892083016368493308674048000 535218225047142441154528005259016002414313472 765635452974711290319709341203176620032 ⟨105, of_decide_eq_true rfl⟩ cert26 cert61 (by decide +kernel) checked26 checked61
/-- The coverage subtree at node 62; `checked62` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert62 : Certificate 149 1897 969 := (.reject ⟨112, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked62 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107978850304 765635412409892083016368493308606939136 cert62 = true := by
  decide +kernel
/-- The coverage subtree at node 24; `checked24` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert24 : Certificate 149 1897 969 := .split ⟨26, of_decide_eq_true rfl⟩ cert25 cert62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked24 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 765635412409892083016368493308606939136 cert24 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 765635412409892083016368493308606939136 535218225047101876335320701918168107978850304 765635412409892083016368493308674048000 ⟨26, of_decide_eq_true rfl⟩ cert25 cert62 (by decide +kernel) checked25 checked62
/-- The coverage subtree at node 63; `checked63` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert63 : Certificate 149 1897 969 := (.reject ⟨535, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked63 : Certificate.checkMask projection candidates clauses 535218225047183005973735308599863896916885504 765635331280253668409686797519601795072 cert63 = true := by
  decide +kernel
/-- The coverage subtree at node 23; `checked23` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert23 : Certificate 149 1897 969 := .split ⟨106, of_decide_eq_true rfl⟩ cert24 cert63
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked23 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 765635331280253668409686797519601795072 cert23 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 765635331280253668409686797519601795072 535218225047183005973735308599863896916885504 765635412409892083016368493308606939136 ⟨106, of_decide_eq_true rfl⟩ cert24 cert63 (by decide +kernel) checked24 checked63
/-- The coverage subtree at node 64; `checked64` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert64 : Certificate 149 1897 969 := (.reject ⟨240, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked64 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918203292283830272 765635331280253668409686762335229706240 cert64 = true := by
  decide +kernel
/-- The coverage subtree at node 22; `checked22` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert22 : Certificate 149 1897 969 := .split ⟨45, of_decide_eq_true rfl⟩ cert23 cert64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked22 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 765635331280253668409686762335229706240 cert22 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 765635331280253668409686762335229706240 535218225047101876335320701918203292283830272 765635331280253668409686797519601795072 ⟨45, of_decide_eq_true rfl⟩ cert23 cert64 (by decide +kernel) checked23 checked64
/-- The coverage subtree at node 65; `checked65` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert65 : Certificate 149 1897 969 := (.reject ⟨106, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked65 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107928518656 765635331280253668409686762335212929024 cert65 = true := by
  decide +kernel
/-- The coverage subtree at node 21; `checked21` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert21 : Certificate 149 1897 969 := .split ⟨24, of_decide_eq_true rfl⟩ cert22 cert65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked21 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 765635331280253668409686762335212929024 cert21 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 765635331280253668409686762335212929024 535218225047101876335320701918168107928518656 765635331280253668409686762335229706240 ⟨24, of_decide_eq_true rfl⟩ cert22 cert65 (by decide +kernel) checked22 checked65
/-- The coverage subtree at node 66; `checked66` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert66 : Certificate 149 1897 969 := (.reject ⟨446, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked66 : Certificate.checkMask projection candidates clauses 535218225047101877573260741203548382810865664 765635331279015728370401382060313804800 cert66 = true := by
  decide +kernel
/-- The coverage subtree at node 20; `checked20` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert20 : Certificate 149 1897 969 := .split ⟨90, of_decide_eq_true rfl⟩ cert21 cert66
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked20 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 765635331279015728370401382060313804800 cert20 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 765635331279015728370401382060313804800 535218225047101877573260741203548382810865664 765635331280253668409686762335212929024 ⟨90, of_decide_eq_true rfl⟩ cert21 cert66 (by decide +kernel) checked21 checked66
/-- The coverage subtree at node 67; `checked67` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert67 : Certificate 149 1897 969 := (.reject ⟨520, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked67 : Certificate.checkMask projection candidates clauses 535218225047102510160620816032868856263344128 765635330645190428256286681311962202112 cert67 = true := by
  decide +kernel
/-- The coverage subtree at node 19; `checked19` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert19 : Certificate 149 1897 969 := .split ⟨99, of_decide_eq_true rfl⟩ cert20 cert67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked19 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 765635330645190428256286681311962202112 cert19 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 765635330645190428256286681311962202112 535218225047102510160620816032868856263344128 765635331279015728370401382060313804800 ⟨99, of_decide_eq_true rfl⟩ cert20 cert67 (by decide +kernel) checked20 checked67
/-- The coverage subtree at node 68; `checked68` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert68 : Certificate 149 1897 969 := (.reject ⟨525, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked68 : Certificate.checkMask projection candidates clauses 535218225047106946937721614835774094724562944 765635325574588027343369075325149380608 cert68 = true := by
  decide +kernel
/-- The coverage subtree at node 18; `checked18` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert18 : Certificate 149 1897 969 := .split ⟨102, of_decide_eq_true rfl⟩ cert19 cert68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked18 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 765635325574588027343369075325149380608 cert18 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 765635325574588027343369075325149380608 535218225047106946937721614835774094724562944 765635330645190428256286681311962202112 ⟨102, of_decide_eq_true rfl⟩ cert19 cert68 (by decide +kernel) checked19 checked68
/-- The coverage subtree at node 69; `checked69` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert69 : Certificate 149 1897 969 := (.reject ⟨334, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked69 : Certificate.checkMask projection candidates clauses 535218225047101876335320711141540144766517248 765635325574588027334145703288294604800 cert69 = true := by
  decide +kernel
/-- The coverage subtree at node 17; `checked17` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert17 : Certificate 149 1897 969 := .split ⟨63, of_decide_eq_true rfl⟩ cert18 cert69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked17 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 765635325574588027334145703288294604800 cert17 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 765635325574588027334145703288294604800 535218225047101876335320711141540144766517248 765635325574588027343369075325149380608 ⟨63, of_decide_eq_true rfl⟩ cert18 cert69 (by decide +kernel) checked18 checked69
/-- The coverage subtree at node 71; `checked71` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert71 : Certificate 149 1897 969 := (.reject ⟨685, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked71 : Certificate.checkMask projection candidates clauses 535218905611835718212247628667382971448164352 85070591732711100407396497220851204096 cert71 = true := by
  decide +kernel
/-- The coverage subtree at node 73; `checked73` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert73 : Certificate 149 1897 969 := (.reject ⟨686, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked73 : Certificate.checkMask projection candidates clauses 535218905611835718212247628667391767541186560 85070596803313501320314094411571003392 cert73 = true := by
  decide +kernel
/-- The coverage subtree at node 75; `checked75` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert75 : Certificate 149 1897 969 := (.reject ⟨687, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked75 : Certificate.checkMask projection candidates clauses 535218905611840788814648541584997754354008064 255211775193180332139083792140642287616 cert75 = true := by
  decide +kernel
/-- The coverage subtree at node 77; `checked77` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert77 : Certificate 149 1897 969 := (.reject ⟨691, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked77 : Certificate.checkMask projection candidates clauses 535219075753024249283880273272301470238113792 85070591732711100554970441014434594816 cert77 = true := by
  decide +kernel
/-- The coverage subtree at node 81; `checked81` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert81 : Certificate 149 1897 969 := (.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1580, of_decide_eq_true rfl⟩)
(.accept ⟨1590, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1620, of_decide_eq_true rfl⟩)
(.accept ⟨1630, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1581, of_decide_eq_true rfl⟩)
(.accept ⟨1591, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1621, of_decide_eq_true rfl⟩)
(.accept ⟨1631, of_decide_eq_true rfl⟩)))))
(.reject ⟨615, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨480, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1582, of_decide_eq_true rfl⟩)
(.accept ⟨1592, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1622, of_decide_eq_true rfl⟩)
(.accept ⟨1632, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1583, of_decide_eq_true rfl⟩)
(.accept ⟨1593, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1623, of_decide_eq_true rfl⟩)
(.accept ⟨1633, of_decide_eq_true rfl⟩))))))
(.reject ⟨594, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩)))))
(.reject ⟨327, of_decide_eq_true rfl⟩))))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1744, of_decide_eq_true rfl⟩)
(.accept ⟨1754, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1784, of_decide_eq_true rfl⟩)
(.accept ⟨1794, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1745, of_decide_eq_true rfl⟩)
(.accept ⟨1755, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1785, of_decide_eq_true rfl⟩)
(.accept ⟨1795, of_decide_eq_true rfl⟩)))))
(.reject ⟨615, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨480, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1746, of_decide_eq_true rfl⟩)
(.accept ⟨1756, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1786, of_decide_eq_true rfl⟩)
(.accept ⟨1796, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1747, of_decide_eq_true rfl⟩)
(.accept ⟨1757, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1787, of_decide_eq_true rfl⟩)
(.accept ⟨1797, of_decide_eq_true rfl⟩))))))
(.reject ⟨594, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩)))))
(.reject ⟨327, of_decide_eq_true rfl⟩))))
(.reject ⟨731, of_decide_eq_true rfl⟩)))
(.reject ⟨502, of_decide_eq_true rfl⟩))
(.reject ⟨22, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨397, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨398, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨399, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.accept ⟨1844, of_decide_eq_true rfl⟩)
(.accept ⟨1852, of_decide_eq_true rfl⟩))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.accept ⟨1845, of_decide_eq_true rfl⟩)
(.accept ⟨1853, of_decide_eq_true rfl⟩))))
(.reject ⟨731, of_decide_eq_true rfl⟩))
(.reject ⟨615, of_decide_eq_true rfl⟩)))
(.reject ⟨327, of_decide_eq_true rfl⟩)))))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨426, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1640, of_decide_eq_true rfl⟩)
(.accept ⟨1650, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1660, of_decide_eq_true rfl⟩)
(.accept ⟨1670, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1641, of_decide_eq_true rfl⟩)
(.accept ⟨1651, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1661, of_decide_eq_true rfl⟩)
(.accept ⟨1671, of_decide_eq_true rfl⟩)))))
(.reject ⟨615, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨480, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1642, of_decide_eq_true rfl⟩)
(.accept ⟨1652, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1662, of_decide_eq_true rfl⟩)
(.accept ⟨1672, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1643, of_decide_eq_true rfl⟩)
(.accept ⟨1653, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1663, of_decide_eq_true rfl⟩)
(.accept ⟨1673, of_decide_eq_true rfl⟩))))))
(.reject ⟨594, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩)))))
(.reject ⟨327, of_decide_eq_true rfl⟩))))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.reject ⟨399, of_decide_eq_true rfl⟩))
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨732, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.accept ⟨1824, of_decide_eq_true rfl⟩)
(.accept ⟨1829, of_decide_eq_true rfl⟩))
(.reject ⟨615, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨480, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.accept ⟨1825, of_decide_eq_true rfl⟩)
(.accept ⟨1830, of_decide_eq_true rfl⟩)))
(.reject ⟨594, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩)))))
(.reject ⟨327, of_decide_eq_true rfl⟩)))))
(.reject ⟨397, of_decide_eq_true rfl⟩))
(.reject ⟨692, of_decide_eq_true rfl⟩)))))
(.reject ⟨502, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩)))))
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨573, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨574, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨349, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.reject ⟨350, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨407, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨575, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨356, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨357, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨578, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨579, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨582, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨480, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1584, of_decide_eq_true rfl⟩)
(.accept ⟨1594, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1624, of_decide_eq_true rfl⟩)
(.accept ⟨1634, of_decide_eq_true rfl⟩)))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1585, of_decide_eq_true rfl⟩)
(.accept ⟨1595, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1625, of_decide_eq_true rfl⟩)
(.accept ⟨1635, of_decide_eq_true rfl⟩)))))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1748, of_decide_eq_true rfl⟩)
(.accept ⟨1758, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1788, of_decide_eq_true rfl⟩)
(.accept ⟨1798, of_decide_eq_true rfl⟩)))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1749, of_decide_eq_true rfl⟩)
(.accept ⟨1759, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1789, of_decide_eq_true rfl⟩)
(.accept ⟨1799, of_decide_eq_true rfl⟩)))))
(.reject ⟨731, of_decide_eq_true rfl⟩)))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨426, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨410, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨612, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1644, of_decide_eq_true rfl⟩)
(.accept ⟨1654, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1664, of_decide_eq_true rfl⟩)
(.accept ⟨1674, of_decide_eq_true rfl⟩)))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1645, of_decide_eq_true rfl⟩)
(.accept ⟨1655, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1665, of_decide_eq_true rfl⟩)
(.accept ⟨1675, of_decide_eq_true rfl⟩)))))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨732, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.accept ⟨1826, of_decide_eq_true rfl⟩)
(.accept ⟨1831, of_decide_eq_true rfl⟩)))
(.reject ⟨692, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨689, of_decide_eq_true rfl⟩))
(.reject ⟨595, of_decide_eq_true rfl⟩)))
(.reject ⟨594, of_decide_eq_true rfl⟩)))))))
(.reject ⟨142, of_decide_eq_true rfl⟩))))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨60, of_decide_eq_true rfl⟩)))
(.reject ⟨404, of_decide_eq_true rfl⟩)))))
(.reject ⟨496, of_decide_eq_true rfl⟩))
(.reject ⟨22, of_decide_eq_true rfl⟩))
(.reject ⟨398, of_decide_eq_true rfl⟩))))
(.reject ⟨327, of_decide_eq_true rfl⟩))))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨567, of_decide_eq_true rfl⟩)))
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨167, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨58, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨168, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨169, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨170, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.reject ⟨171, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨173, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨180, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨349, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨356, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨407, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨442, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1586, of_decide_eq_true rfl⟩)
(.accept ⟨1596, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1626, of_decide_eq_true rfl⟩)
(.accept ⟨1636, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1587, of_decide_eq_true rfl⟩)
(.accept ⟨1597, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1627, of_decide_eq_true rfl⟩)
(.accept ⟨1637, of_decide_eq_true rfl⟩)))
(.reject ⟨726, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨631, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.reject ⟨48, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨329, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨34, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1750, of_decide_eq_true rfl⟩)
(.accept ⟨1760, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1790, of_decide_eq_true rfl⟩)
(.accept ⟨1800, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1751, of_decide_eq_true rfl⟩)
(.accept ⟨1761, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1791, of_decide_eq_true rfl⟩)
(.accept ⟨1801, of_decide_eq_true rfl⟩)))
(.reject ⟨726, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨631, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.reject ⟨48, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨329, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨34, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))))
(.reject ⟨731, of_decide_eq_true rfl⟩)))
(.reject ⟨22, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨397, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨398, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨399, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.accept ⟨1846, of_decide_eq_true rfl⟩)
(.accept ⟨1854, of_decide_eq_true rfl⟩))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.accept ⟨1847, of_decide_eq_true rfl⟩)
(.accept ⟨1855, of_decide_eq_true rfl⟩))
(.reject ⟨726, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨631, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.reject ⟨48, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨329, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨34, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))))
(.reject ⟨731, of_decide_eq_true rfl⟩))))))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨165, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨578, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨579, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨480, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1588, of_decide_eq_true rfl⟩)
(.accept ⟨1598, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1628, of_decide_eq_true rfl⟩)
(.accept ⟨1638, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1589, of_decide_eq_true rfl⟩)
(.accept ⟨1599, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1629, of_decide_eq_true rfl⟩)
(.accept ⟨1639, of_decide_eq_true rfl⟩)))
(.reject ⟨726, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨631, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.reject ⟨48, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨329, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨34, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1752, of_decide_eq_true rfl⟩)
(.accept ⟨1762, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1792, of_decide_eq_true rfl⟩)
(.accept ⟨1802, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1753, of_decide_eq_true rfl⟩)
(.accept ⟨1763, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1793, of_decide_eq_true rfl⟩)
(.accept ⟨1803, of_decide_eq_true rfl⟩)))
(.reject ⟨726, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨631, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.reject ⟨48, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨329, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨34, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))))
(.reject ⟨731, of_decide_eq_true rfl⟩))))
(.reject ⟨594, of_decide_eq_true rfl⟩))))
(.reject ⟨22, of_decide_eq_true rfl⟩))
(.reject ⟨398, of_decide_eq_true rfl⟩))))
(.reject ⟨327, of_decide_eq_true rfl⟩)))))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨426, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨612, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1646, of_decide_eq_true rfl⟩)
(.accept ⟨1656, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1666, of_decide_eq_true rfl⟩)
(.accept ⟨1676, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1647, of_decide_eq_true rfl⟩)
(.accept ⟨1657, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1667, of_decide_eq_true rfl⟩)
(.accept ⟨1677, of_decide_eq_true rfl⟩)))
(.reject ⟨726, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨631, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.reject ⟨48, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨329, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨34, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨165, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨578, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨579, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨480, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1648, of_decide_eq_true rfl⟩)
(.accept ⟨1658, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1668, of_decide_eq_true rfl⟩)
(.accept ⟨1678, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1649, of_decide_eq_true rfl⟩)
(.accept ⟨1659, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1669, of_decide_eq_true rfl⟩)
(.accept ⟨1679, of_decide_eq_true rfl⟩)))
(.reject ⟨726, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨631, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.reject ⟨48, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨329, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨34, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩))))))
(.reject ⟨594, of_decide_eq_true rfl⟩))))))
(.reject ⟨327, of_decide_eq_true rfl⟩)))))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.reject ⟨399, of_decide_eq_true rfl⟩))
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨732, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.accept ⟨1827, of_decide_eq_true rfl⟩)
(.accept ⟨1832, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨165, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨578, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨579, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨480, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.accept ⟨1828, of_decide_eq_true rfl⟩)
(.accept ⟨1833, of_decide_eq_true rfl⟩)))
(.reject ⟨594, of_decide_eq_true rfl⟩))))))
(.reject ⟨327, of_decide_eq_true rfl⟩))))))
(.reject ⟨726, of_decide_eq_true rfl⟩))
(.reject ⟨397, of_decide_eq_true rfl⟩))
(.reject ⟨692, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨631, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.reject ⟨48, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨329, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨34, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))))))
(.reject ⟨24, of_decide_eq_true rfl⟩)))))
(.reject ⟨620, of_decide_eq_true rfl⟩))
(.reject ⟨146, of_decide_eq_true rfl⟩))
(.reject ⟨707, of_decide_eq_true rfl⟩))
(.reject ⟨706, of_decide_eq_true rfl⟩))
(.reject ⟨689, of_decide_eq_true rfl⟩))
(.reject ⟨595, of_decide_eq_true rfl⟩))
(.reject ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨488, of_decide_eq_true rfl⟩)))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨60, of_decide_eq_true rfl⟩)))
(.reject ⟨404, of_decide_eq_true rfl⟩))))
(.reject ⟨291, of_decide_eq_true rfl⟩))))
(.reject ⟨176, of_decide_eq_true rfl⟩))))))))
(.reject ⟨140, of_decide_eq_true rfl⟩))))
(.reject ⟨57, of_decide_eq_true rfl⟩)))
(.reject ⟨157, of_decide_eq_true rfl⟩)))
(.reject ⟨736, of_decide_eq_true rfl⟩))
(.reject ⟨680, of_decide_eq_true rfl⟩))
(.reject ⟨641, of_decide_eq_true rfl⟩))
(.reject ⟨518, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨336, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.reject ⟨109, of_decide_eq_true rfl⟩))
(.reject ⟨478, of_decide_eq_true rfl⟩))
(.reject ⟨113, of_decide_eq_true rfl⟩))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨727, of_decide_eq_true rfl⟩))
(.reject ⟨709, of_decide_eq_true rfl⟩))
(.reject ⟨675, of_decide_eq_true rfl⟩))
(.reject ⟨674, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.reject ⟨672, of_decide_eq_true rfl⟩))
(.reject ⟨532, of_decide_eq_true rfl⟩))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨240, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨450, of_decide_eq_true rfl⟩))
(.reject ⟨419, of_decide_eq_true rfl⟩))
(.reject ⟨220, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked81 : Certificate.checkMask projection candidates clauses 535219075753024249283880420846254059914526720 349895343786457451545478859411152124772352 cert81 = true := by
  decide +kernel
/-- The coverage subtree at node 82; `checked82` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert82 : Certificate 149 1897 969 := (.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨693, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨397, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨398, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨399, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨694, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.accept ⟨1860, of_decide_eq_true rfl⟩)
(.accept ⟨1862, of_decide_eq_true rfl⟩))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.reject ⟨105, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.accept ⟨1861, of_decide_eq_true rfl⟩)
(.accept ⟨1863, of_decide_eq_true rfl⟩))))
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨573, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨574, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨349, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.reject ⟨350, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨407, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨575, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨356, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨357, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨578, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨579, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨582, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨480, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.accept ⟨1864, of_decide_eq_true rfl⟩)
(.accept ⟨1865, of_decide_eq_true rfl⟩))
(.reject ⟨689, of_decide_eq_true rfl⟩))
(.reject ⟨595, of_decide_eq_true rfl⟩)))
(.reject ⟨295, of_decide_eq_true rfl⟩))
(.reject ⟨23, of_decide_eq_true rfl⟩))
(.reject ⟨594, of_decide_eq_true rfl⟩)))))))
(.reject ⟨142, of_decide_eq_true rfl⟩))))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨60, of_decide_eq_true rfl⟩)))
(.reject ⟨404, of_decide_eq_true rfl⟩)))))
(.reject ⟨496, of_decide_eq_true rfl⟩))))))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨567, of_decide_eq_true rfl⟩)))
(.reject ⟨627, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨426, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨134, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨699, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨547, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨113, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨338, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.accept ⟨1880, of_decide_eq_true rfl⟩)
(.accept ⟨1881, of_decide_eq_true rfl⟩))
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨545, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨443, of_decide_eq_true rfl⟩)
(.accept ⟨1882, of_decide_eq_true rfl⟩))))
(.reject ⟨710, of_decide_eq_true rfl⟩))
(.reject ⟨635, of_decide_eq_true rfl⟩))))))
(.reject ⟨294, of_decide_eq_true rfl⟩))))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨569, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨43, of_decide_eq_true rfl⟩))
(.reject ⟨428, of_decide_eq_true rfl⟩))
(.reject ⟨698, of_decide_eq_true rfl⟩))
(.reject ⟨502, of_decide_eq_true rfl⟩))))
(.reject ⟨24, of_decide_eq_true rfl⟩)))))
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨167, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨58, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨168, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨169, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨170, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.reject ⟨171, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨173, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨180, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨349, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨356, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨407, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨442, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.accept ⟨1866, of_decide_eq_true rfl⟩)
(.reject ⟨165, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨573, of_decide_eq_true rfl⟩)
(.accept ⟨1868, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.accept ⟨1867, of_decide_eq_true rfl⟩)
(.reject ⟨165, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨573, of_decide_eq_true rfl⟩)
(.accept ⟨1869, of_decide_eq_true rfl⟩)))
(.reject ⟨726, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨631, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨8, of_decide_eq_true rfl⟩))
(.reject ⟨48, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨329, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨34, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))))
(.reject ⟨614, of_decide_eq_true rfl⟩))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.reject ⟨699, of_decide_eq_true rfl⟩))
(.reject ⟨689, of_decide_eq_true rfl⟩))
(.reject ⟨627, of_decide_eq_true rfl⟩))
(.reject ⟨620, of_decide_eq_true rfl⟩))
(.reject ⟨595, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨518, of_decide_eq_true rfl⟩))
(.reject ⟨406, of_decide_eq_true rfl⟩))
(.reject ⟨510, of_decide_eq_true rfl⟩))
(.reject ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨488, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨444, of_decide_eq_true rfl⟩))
(.reject ⟨417, of_decide_eq_true rfl⟩))
(.reject ⟨351, of_decide_eq_true rfl⟩))
(.reject ⟨355, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨336, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.reject ⟨109, of_decide_eq_true rfl⟩))
(.reject ⟨478, of_decide_eq_true rfl⟩)))
(.reject ⟨219, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨60, of_decide_eq_true rfl⟩)))
(.reject ⟨404, of_decide_eq_true rfl⟩))))
(.reject ⟨146, of_decide_eq_true rfl⟩))
(.reject ⟨342, of_decide_eq_true rfl⟩))
(.reject ⟨291, of_decide_eq_true rfl⟩))))
(.reject ⟨176, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩))))))))
(.reject ⟨140, of_decide_eq_true rfl⟩))))
(.reject ⟨57, of_decide_eq_true rfl⟩)))
(.reject ⟨162, of_decide_eq_true rfl⟩))
(.reject ⟨157, of_decide_eq_true rfl⟩)))
(.reject ⟨674, of_decide_eq_true rfl⟩))
(.reject ⟨672, of_decide_eq_true rfl⟩))
(.reject ⟨30, of_decide_eq_true rfl⟩))
(.reject ⟨396, of_decide_eq_true rfl⟩))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨254, of_decide_eq_true rfl⟩))
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨736, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨113, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨338, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨737, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨710, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨700, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨702, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨524, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.accept ⟨1870, of_decide_eq_true rfl⟩)
(.accept ⟨1871, of_decide_eq_true rfl⟩))
(.reject ⟨544, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨443, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨480, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.accept ⟨1872, of_decide_eq_true rfl⟩)
(.accept ⟨1873, of_decide_eq_true rfl⟩))
(.reject ⟨298, of_decide_eq_true rfl⟩)))
(.reject ⟨295, of_decide_eq_true rfl⟩))
(.reject ⟨23, of_decide_eq_true rfl⟩))
(.reject ⟨594, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩)))
(.reject ⟨496, of_decide_eq_true rfl⟩))))))
(.reject ⟨674, of_decide_eq_true rfl⟩))
(.reject ⟨627, of_decide_eq_true rfl⟩))
(.reject ⟨614, of_decide_eq_true rfl⟩))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.reject ⟨548, of_decide_eq_true rfl⟩))
(.reject ⟨422, of_decide_eq_true rfl⟩))
(.reject ⟨438, of_decide_eq_true rfl⟩))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))
(.reject ⟨434, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.reject ⟨52, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨426, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨739, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨1883, of_decide_eq_true rfl⟩)
(.reject ⟨674, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.reject ⟨672, of_decide_eq_true rfl⟩))
(.reject ⟨544, of_decide_eq_true rfl⟩))
(.reject ⟨502, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨443, of_decide_eq_true rfl⟩))
(.reject ⟨422, of_decide_eq_true rfl⟩))
(.reject ⟨438, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))
(.reject ⟨434, of_decide_eq_true rfl⟩))
(.reject ⟨10, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨480, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨1884, of_decide_eq_true rfl⟩)
(.reject ⟨674, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.reject ⟨672, of_decide_eq_true rfl⟩))
(.reject ⟨298, of_decide_eq_true rfl⟩)))
(.reject ⟨295, of_decide_eq_true rfl⟩))
(.reject ⟨594, of_decide_eq_true rfl⟩))
(.reject ⟨496, of_decide_eq_true rfl⟩))
(.reject ⟨422, of_decide_eq_true rfl⟩))
(.reject ⟨438, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))
(.reject ⟨434, of_decide_eq_true rfl⟩))
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨9, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨12, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨29, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨50, of_decide_eq_true rfl⟩)
(.accept ⟨1894, of_decide_eq_true rfl⟩)))
(.reject ⟨17, of_decide_eq_true rfl⟩))))))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))))))))
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨166, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨167, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨58, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨169, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨170, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.reject ⟨171, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨114, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨173, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨349, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨351, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.reject ⟨354, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨109, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨182, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨356, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨407, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨442, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨473, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨589, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨602, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨229, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.accept ⟨1876, of_decide_eq_true rfl⟩)
(.accept ⟨1877, of_decide_eq_true rfl⟩))
(.reject ⟨689, of_decide_eq_true rfl⟩))
(.reject ⟨674, of_decide_eq_true rfl⟩))
(.reject ⟨627, of_decide_eq_true rfl⟩))
(.reject ⟨614, of_decide_eq_true rfl⟩))))
(.reject ⟨595, of_decide_eq_true rfl⟩)))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.reject ⟨548, of_decide_eq_true rfl⟩))
(.reject ⟨523, of_decide_eq_true rfl⟩))
(.reject ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨488, of_decide_eq_true rfl⟩)))))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨443, of_decide_eq_true rfl⟩)))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨219, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨411, of_decide_eq_true rfl⟩)))
(.reject ⟨395, of_decide_eq_true rfl⟩)))
(.reject ⟨188, of_decide_eq_true rfl⟩)))))))
(.reject ⟨176, of_decide_eq_true rfl⟩))
(.reject ⟨250, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.reject ⟨174, of_decide_eq_true rfl⟩))))))))
(.reject ⟨140, of_decide_eq_true rfl⟩))))
(.reject ⟨57, of_decide_eq_true rfl⟩))))
(.reject ⟨165, of_decide_eq_true rfl⟩))
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.reject ⟨159, of_decide_eq_true rfl⟩)))
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨545, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨443, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨444, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.reject ⟨354, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨109, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨164, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨446, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨448, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨449, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨335, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨192, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨507, of_decide_eq_true rfl⟩)
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨574, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨349, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.reject ⟨350, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨114, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨407, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨575, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨356, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨579, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨582, of_decide_eq_true rfl⟩)
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨738, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨229, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨740, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨480, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.accept ⟨1874, of_decide_eq_true rfl⟩)
(.accept ⟨1875, of_decide_eq_true rfl⟩))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨352, of_decide_eq_true rfl⟩))
(.reject ⟨15, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨167, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨173, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.accept ⟨1878, of_decide_eq_true rfl⟩)
(.accept ⟨1879, of_decide_eq_true rfl⟩))
(.reject ⟨176, of_decide_eq_true rfl⟩)))
(.reject ⟨57, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩))
(.reject ⟨627, of_decide_eq_true rfl⟩))
(.reject ⟨614, of_decide_eq_true rfl⟩)))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩))
(.reject ⟨23, of_decide_eq_true rfl⟩))
(.reject ⟨594, of_decide_eq_true rfl⟩))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.reject ⟨548, of_decide_eq_true rfl⟩))
(.reject ⟨496, of_decide_eq_true rfl⟩))
(.reject ⟨422, of_decide_eq_true rfl⟩))
(.reject ⟨438, of_decide_eq_true rfl⟩))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))
(.reject ⟨432, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.reject ⟨52, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨426, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨410, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨452, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨612, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨739, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨480, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨1885, of_decide_eq_true rfl⟩)
(.reject ⟨674, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.reject ⟨672, of_decide_eq_true rfl⟩)))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩))
(.reject ⟨594, of_decide_eq_true rfl⟩))
(.reject ⟨496, of_decide_eq_true rfl⟩))
(.reject ⟨422, of_decide_eq_true rfl⟩))
(.reject ⟨438, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))
(.reject ⟨430, of_decide_eq_true rfl⟩))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨352, of_decide_eq_true rfl⟩))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨160, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨15, of_decide_eq_true rfl⟩))
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨104, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨167, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨480, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨1886, of_decide_eq_true rfl⟩)
(.reject ⟨674, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.reject ⟨672, of_decide_eq_true rfl⟩))
(.reject ⟨631, of_decide_eq_true rfl⟩)))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩))
(.reject ⟨594, of_decide_eq_true rfl⟩))
(.reject ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨8, of_decide_eq_true rfl⟩))
(.reject ⟨48, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩))
(.reject ⟨176, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨246, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))
(.reject ⟨434, of_decide_eq_true rfl⟩))
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨9, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨12, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨29, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨50, of_decide_eq_true rfl⟩)
(.accept ⟨1895, of_decide_eq_true rfl⟩)))
(.reject ⟨17, of_decide_eq_true rfl⟩))))))
(.reject ⟨571, of_decide_eq_true rfl⟩)))
(.reject ⟨57, of_decide_eq_true rfl⟩)))))))
(.reject ⟨609, of_decide_eq_true rfl⟩))))))))))))))
(.reject ⟨689, of_decide_eq_true rfl⟩))))))))
(.reject ⟨60, of_decide_eq_true rfl⟩)))))))
(.reject ⟨523, of_decide_eq_true rfl⟩)))
(.reject ⟨488, of_decide_eq_true rfl⟩)))))
(.reject ⟨184, of_decide_eq_true rfl⟩)))
(.reject ⟨451, of_decide_eq_true rfl⟩))))))
(.reject ⟨141, of_decide_eq_true rfl⟩)))))))))))))))))))))))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨617, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨25, of_decide_eq_true rfl⟩))
(.reject ⟨514, of_decide_eq_true rfl⟩))
(.reject ⟨329, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨144, of_decide_eq_true rfl⟩))
(.reject ⟨34, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨139, of_decide_eq_true rfl⟩))))))))
(.reject ⟨379, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked82 : Certificate.checkMask projection candidates clauses 535220436882491933037734274344683786987372544 348534214318773697691625360981425051926528 cert82 = true := by
  decide +kernel
/-- The coverage subtree at node 80; `checked80` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert80 : Certificate 149 1897 969 := .split ⟨130, of_decide_eq_true rfl⟩ cert81 cert82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked80 : Certificate.checkMask projection candidates clauses 535219075753024249283880420846254059914526720 348534214318773697691625360981425051926528 cert80 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535219075753024249283880420846254059914526720 348534214318773697691625360981425051926528 535220436882491933037734274344683786987372544 349895343786457451545478859411152124772352 ⟨130, of_decide_eq_true rfl⟩ cert81 cert82 (by decide +kernel) checked81 checked82
/-- The coverage subtree at node 83; `checked83` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert83 : Certificate 149 1897 969 := (.reject ⟨348, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked83 : Certificate.checkMask projection candidates clauses 535219075753024249283885143212736929559740416 348534214318773697686902994498555406712832 cert83 = true := by
  decide +kernel
/-- The coverage subtree at node 79; `checked79` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert79 : Certificate 149 1897 969 := .split ⟨72, of_decide_eq_true rfl⟩ cert80 cert83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked79 : Certificate.checkMask projection candidates clauses 535219075753024249283880420846254059914526720 348534214318773697686902994498555406712832 cert79 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535219075753024249283880420846254059914526720 348534214318773697686902994498555406712832 535219075753024249283885143212736929559740416 348534214318773697691625360981425051926528 ⟨72, of_decide_eq_true rfl⟩ cert80 cert83 (by decide +kernel) checked80 checked83
/-- The coverage subtree at node 84; `checked84` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert84 : Certificate 149 1897 969 := (.reject ⟨716, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked84 : Certificate.checkMask projection candidates clauses 535567524896751290270466916444264190563057664 85070591732711100407396488424758181888 cert84 = true := by
  decide +kernel
/-- The coverage subtree at node 78; `checked78` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert78 : Certificate 149 1897 969 := .split ⟨138, of_decide_eq_true rfl⟩ cert79 cert84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked78 : Certificate.checkMask projection candidates clauses 535219075753024249283880420846254059914526720 85070591732711100407396488424758181888 cert78 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535219075753024249283880420846254059914526720 85070591732711100407396488424758181888 535567524896751290270466916444264190563057664 348534214318773697686902994498555406712832 ⟨138, of_decide_eq_true rfl⟩ cert79 cert84 (by decide +kernel) checked79 checked84
/-- The coverage subtree at node 76; `checked76` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert76 : Certificate 149 1897 969 := .split ⟨67, of_decide_eq_true rfl⟩ cert77 cert78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked76 : Certificate.checkMask projection candidates clauses 535219075753024249283880273272301470238113792 85070591732711100407396488424758181888 cert76 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535219075753024249283880273272301470238113792 85070591732711100407396488424758181888 535219075753024249283880420846254059914526720 85070591732711100554970441014434594816 ⟨67, of_decide_eq_true rfl⟩ cert77 cert78 (by decide +kernel) checked77 checked78
/-- The coverage subtree at node 74; `checked74` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert74 : Certificate 149 1897 969 := .split ⟨127, of_decide_eq_true rfl⟩ cert75 cert76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked74 : Certificate.checkMask projection candidates clauses 535218905611840788814648541584997754354008064 85070591732711100407396488424758181888 cert74 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218905611840788814648541584997754354008064 85070591732711100407396488424758181888 535219075753024249283880273272301470238113792 255211775193180332139083792140642287616 ⟨127, of_decide_eq_true rfl⟩ cert75 cert76 (by decide +kernel) checked75 checked76
/-- The coverage subtree at node 72; `checked72` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert72 : Certificate 149 1897 969 := .split ⟨102, of_decide_eq_true rfl⟩ cert73 cert74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked72 : Certificate.checkMask projection candidates clauses 535218905611835718212247628667391767541186560 85070591732711100407396488424758181888 cert72 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218905611835718212247628667391767541186560 85070591732711100407396488424758181888 535218905611840788814648541584997754354008064 85070596803313501320314094411571003392 ⟨102, of_decide_eq_true rfl⟩ cert73 cert74 (by decide +kernel) checked73 checked74
/-- The coverage subtree at node 70; `checked70` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert70 : Certificate 149 1897 969 := .split ⟨43, of_decide_eq_true rfl⟩ cert71 cert72
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked70 : Certificate.checkMask projection candidates clauses 535218905611835718212247628667382971448164352 85070591732711100407396488424758181888 cert70 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218905611835718212247628667382971448164352 85070591732711100407396488424758181888 535218905611835718212247628667391767541186560 85070591732711100407396497220851204096 ⟨43, of_decide_eq_true rfl⟩ cert71 cert72 (by decide +kernel) checked71 checked72
/-- The coverage subtree at node 16; `checked16` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert16 : Certificate 149 1897 969 := .split ⟨129, of_decide_eq_true rfl⟩ cert17 cert70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked16 : Certificate.checkMask projection candidates clauses 535218225047101876335320701918168107911741440 85070591732711100407396488424758181888 cert16 = true := by
  exact Certificate.checkMask_split projection candidates clauses 535218225047101876335320701918168107911741440 85070591732711100407396488424758181888 535218905611835718212247628667382971448164352 765635325574588027334145703288294604800 ⟨129, of_decide_eq_true rfl⟩ cert17 cert70 (by decide +kernel) checked17 checked70
/-- The coverage subtree at node 14; `checked14` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert14 : Certificate 149 1897 969 := .split ⟨148, of_decide_eq_true rfl⟩ cert15 cert16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked14 : Certificate.checkMask projection candidates clauses 178406301870611906070749209555794323816054784 85070591732711100407396488424758181888 cert14 = true := by
  exact Certificate.checkMask_split projection candidates clauses 178406301870611906070749209555794323816054784 85070591732711100407396488424758181888 535218225047101876335320701918168107911741440 356812008247081702975671899758862208853868544 ⟨148, of_decide_eq_true rfl⟩ cert15 cert16 (by decide +kernel) checked15 checked16
/-- The coverage subtree at node 12; `checked12` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert12 : Certificate 149 1897 969 := .split ⟨147, of_decide_eq_true rfl⟩ cert13 cert14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked12 : Certificate.checkMask projection candidates clauses 340282366920938463463374607431768211456 85070591732711100407396488424758181888 cert12 = true := by
  exact Certificate.checkMask_split projection candidates clauses 340282366920938463463374607431768211456 85070591732711100407396488424758181888 178406301870611906070749209555794323816054784 178406046658836717843386153577675316806025216 ⟨147, of_decide_eq_true rfl⟩ cert13 cert14 (by decide +kernel) checked13 checked14
/-- The coverage subtree at node 85; `checked85` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert85 : Certificate 149 1897 969 := (.reject ⟨657, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked85 : Certificate.checkMask projection candidates clauses 425352958651173079329218259289710264320 2476484541552836566816129024 cert85 = true := by
  decide +kernel
/-- The coverage subtree at node 11; `checked11` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert11 : Certificate 149 1897 969 := .split ⟨126, of_decide_eq_true rfl⟩ cert12 cert85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked11 : Certificate.checkMask projection candidates clauses 340282366920938463463374607431768211456 2476484541552836566816129024 cert11 = true := by
  exact Certificate.checkMask_split projection candidates clauses 340282366920938463463374607431768211456 2476484541552836566816129024 425352958651173079329218259289710264320 85070591732711100407396488424758181888 ⟨126, of_decide_eq_true rfl⟩ cert12 cert85 (by decide +kernel) checked12 checked85
/-- The coverage subtree at node 86; `checked86` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert86 : Certificate 149 1897 969 := (.reject ⟨460, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked86 : Certificate.checkMask projection candidates clauses 340282366923414343541945367981566459904 604462982076017017880576 cert86 = true := by
  decide +kernel
/-- The coverage subtree at node 10; `checked10` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert10 : Certificate 149 1897 969 := .split ⟨91, of_decide_eq_true rfl⟩ cert11 cert86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked10 : Certificate.checkMask projection candidates clauses 340282366920938463463374607431768211456 604462982076017017880576 cert10 = true := by
  exact Certificate.checkMask_split projection candidates clauses 340282366920938463463374607431768211456 604462982076017017880576 340282366923414343541945367981566459904 2476484541552836566816129024 ⟨91, of_decide_eq_true rfl⟩ cert11 cert86 (by decide +kernel) checked11 checked86
/-- The coverage subtree at node 87; `checked87` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert87 : Certificate 149 1897 969 := (.reject ⟨382, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked87 : Certificate.checkMask projection candidates clauses 340282366920939067926284414746355564544 72268702430527488 cert87 = true := by
  decide +kernel
/-- The coverage subtree at node 9; `checked9` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert9 : Certificate 149 1897 969 := .split ⟨79, of_decide_eq_true rfl⟩ cert10 cert87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked9 : Certificate.checkMask projection candidates clauses 340282366920938463463374607431768211456 72268702430527488 cert9 = true := by
  exact Certificate.checkMask_split projection candidates clauses 340282366920938463463374607431768211456 72268702430527488 340282366920939067926284414746355564544 604462982076017017880576 ⟨79, of_decide_eq_true rfl⟩ cert10 cert87 (by decide +kernel) checked10 checked87
/-- The coverage subtree at node 88; `checked88` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert88 : Certificate 149 1897 969 := (.reject ⟨307, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked88 : Certificate.checkMask projection candidates clauses 340282366920938463463446665025806139392 211108392599552 cert88 = true := by
  decide +kernel
/-- The coverage subtree at node 8; `checked8` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert8 : Certificate 149 1897 969 := .split ⟨56, of_decide_eq_true rfl⟩ cert9 cert88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked8 : Certificate.checkMask projection candidates clauses 340282366920938463463374607431768211456 211108392599552 cert8 = true := by
  exact Certificate.checkMask_split projection candidates clauses 340282366920938463463374607431768211456 211108392599552 340282366920938463463446665025806139392 72268702430527488 ⟨56, of_decide_eq_true rfl⟩ cert9 cert88 (by decide +kernel) checked9 checked88
/-- The coverage subtree at node 89; `checked89` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert89 : Certificate 149 1897 969 := (.reject ⟨277, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked89 : Certificate.checkMask projection candidates clauses 340282366920938463463374748169256566784 70370904244224 cert89 = true := by
  decide +kernel
/-- The coverage subtree at node 7; `checked7` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert7 : Certificate 149 1897 969 := .split ⟨47, of_decide_eq_true rfl⟩ cert8 cert89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked7 : Certificate.checkMask projection candidates clauses 340282366920938463463374607431768211456 70370904244224 cert7 = true := by
  exact Certificate.checkMask_split projection candidates clauses 340282366920938463463374607431768211456 70370904244224 340282366920938463463374748169256566784 211108392599552 ⟨47, of_decide_eq_true rfl⟩ cert8 cert89 (by decide +kernel) checked8 checked89
/-- The coverage subtree at node 90; `checked90` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert90 : Certificate 149 1897 969 := (.reject ⟨269, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked90 : Certificate.checkMask projection candidates clauses 340282366920938463463374677800512389120 2160066560 cert90 = true := by
  decide +kernel
/-- The coverage subtree at node 6; `checked6` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert6 : Certificate 149 1897 969 := .split ⟨46, of_decide_eq_true rfl⟩ cert7 cert90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked6 : Certificate.checkMask projection candidates clauses 340282366920938463463374607431768211456 2160066560 cert6 = true := by
  exact Certificate.checkMask_split projection candidates clauses 340282366920938463463374607431768211456 2160066560 340282366920938463463374677800512389120 70370904244224 ⟨46, of_decide_eq_true rfl⟩ cert7 cert90 (by decide +kernel) checked7 checked90
/-- The coverage subtree at node 91; `checked91` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert91 : Certificate 149 1897 969 := (.reject ⟨150, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked91 : Certificate.checkMask projection candidates clauses 340282366920938463463374607433915695104 12582912 cert91 = true := by
  decide +kernel
/-- The coverage subtree at node 5; `checked5` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert5 : Certificate 149 1897 969 := .split ⟨31, of_decide_eq_true rfl⟩ cert6 cert91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked5 : Certificate.checkMask projection candidates clauses 340282366920938463463374607431768211456 12582912 cert5 = true := by
  exact Certificate.checkMask_split projection candidates clauses 340282366920938463463374607431768211456 12582912 340282366920938463463374607433915695104 2160066560 ⟨31, of_decide_eq_true rfl⟩ cert6 cert91 (by decide +kernel) checked6 checked91
/-- The coverage subtree at node 92; `checked92` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert92 : Certificate 149 1897 969 := (.reject ⟨102, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked92 : Certificate.checkMask projection candidates clauses 340282366920938463463374607431776600064 4194304 cert92 = true := by
  decide +kernel
/-- The coverage subtree at node 4; `checked4` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert4 : Certificate 149 1897 969 := .split ⟨23, of_decide_eq_true rfl⟩ cert5 cert92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked4 : Certificate.checkMask projection candidates clauses 340282366920938463463374607431768211456 4194304 cert4 = true := by
  exact Certificate.checkMask_split projection candidates clauses 340282366920938463463374607431768211456 4194304 340282366920938463463374607431776600064 12582912 ⟨23, of_decide_eq_true rfl⟩ cert5 cert92 (by decide +kernel) checked5 checked92
/-- The coverage subtree at node 94; `checked94` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert94 : Certificate 149 1897 969 := (.reject ⟨67, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked94 : Certificate.checkMask projection candidates clauses 340282366920938463463374607431772405760 549755813888 cert94 = true := by
  decide +kernel
/-- The coverage subtree at node 96; `checked96` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert96 : Certificate 149 1897 969 := (.reject ⟨68, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked96 : Certificate.checkMask projection candidates clauses 340282366920938463463374607981528219648 309485009821345068724781056 cert96 = true := by
  decide +kernel
/-- The coverage subtree at node 98; `checked98` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert98 : Certificate 149 1897 969 := (.reject ⟨69, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked98 : Certificate.checkMask projection candidates clauses 340282366921247948473195953050253000704 158456325028528675187087900672 cert98 = true := by
  decide +kernel
/-- The coverage subtree at node 100; `checked100` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert100 : Certificate 149 1897 969 := (.reject ⟨70, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked100 : Certificate.checkMask projection candidates clauses 340282367079704273501724628237340901376 166153499473114484112975882535043072 cert100 = true := by
  decide +kernel
/-- The coverage subtree at node 102; `checked102` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert102 : Certificate 149 1897 969 := (.reject ⟨71, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked102 : Certificate.checkMask projection candidates clauses 340448520579177387985837604119875944448 11150372599265311570767859136324180752990208 cert102 = true := by
  decide +kernel
/-- The coverage subtree at node 104; `checked104` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert104 : Certificate 149 1897 969 := (.reject ⟨185, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked104 : Certificate.checkMask projection candidates clauses 11150713047785890748155844973928300628934656 2199023255552 cert104 = true := by
  decide +kernel
/-- The coverage subtree at node 106; `checked106` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert106 : Certificate 149 1897 969 := (.reject ⟨186, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked106 : Certificate.checkMask projection candidates clauses 11150713047785890748155844973930499652190208 2417851639229258349412352 cert106 = true := by
  decide +kernel
/-- The coverage subtree at node 108; `checked108` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert108 : Certificate 149 1897 969 := (.reject ⟨187, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked108 : Certificate.checkMask projection candidates clauses 11150713047785890750573696613159758001602560 1267650600228229401496703205376 cert108 = true := by
  decide +kernel
/-- The coverage subtree at node 110; `checked110` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert110 : Certificate 149 1897 969 := (.reject ⟨192, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked110 : Certificate.checkMask projection candidates clauses 11150713047787158401173924842561254704807936 1099511627776 cert110 = true := by
  decide +kernel
/-- The coverage subtree at node 112; `checked112` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert112 : Certificate 149 1897 969 := (.reject ⟨403, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked112 : Certificate.checkMask projection candidates clauses 11150713047787158401173924842562354216435712 34359738368 cert112 = true := by
  decide +kernel
/-- The coverage subtree at node 115; `checked115` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert115 : Certificate 149 1897 969 := (.reject ⟨507, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked115 : Certificate.checkMask projection candidates clauses 11150713047787158401173924842562388576174080 618970019642690137449824256 cert115 = true := by
  decide +kernel
/-- The coverage subtree at node 117; `checked117` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert117 : Certificate 149 1897 969 := (.reject ⟨601, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked117 : Certificate.checkMask projection candidates clauses 11150713047787159020143944485252526025736192 4835703278458516699086848 cert117 = true := by
  decide +kernel
/-- The coverage subtree at node 119; `checked119` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert119 : Certificate 149 1897 969 := (.reject ⟨612, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked119 : Certificate.checkMask projection candidates clauses 11150713047787159024979647763711042724560896 332306998946228968225951765070348288 cert119 = true := by
  decide +kernel
/-- The coverage subtree at node 143; `checked143` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert143 : Certificate 149 1897 969 := (.reject ⟨877, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked143 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807794647040 270485136553592540649382715887940049586880520 cert143 = true := by
  decide +kernel
/-- The coverage subtree at node 145; `checked145` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert145 : Certificate 149 1897 969 := (.reject ⟨79, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked145 : Certificate.checkMask projection candidates clauses 189556674968339143103494362170849699842490368 92079174965347555517097117280705747215450120 cert145 = true := by
  decide +kernel
/-- The coverage subtree at node 147; `checked147` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert147 : Certificate 149 1897 969 := (.reject ⟨925, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked147 : Certificate.checkMask projection candidates clauses 189556674968339143103494509744802289518903296 448891098141837525781668462069126941634723848 cert147 = true := by
  decide +kernel
/-- The coverage subtree at node 165; `checked165` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert165 : Certificate 149 1897 969 := (.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨20, of_decide_eq_true rfl⟩)
(.accept ⟨30, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨100, of_decide_eq_true rfl⟩)
(.accept ⟨110, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨258, of_decide_eq_true rfl⟩)
(.accept ⟨268, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨338, of_decide_eq_true rfl⟩)
(.accept ⟨348, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨496, of_decide_eq_true rfl⟩)
(.accept ⟨506, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨576, of_decide_eq_true rfl⟩)
(.accept ⟨586, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨664, of_decide_eq_true rfl⟩)
(.accept ⟨674, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨744, of_decide_eq_true rfl⟩)
(.accept ⟨754, of_decide_eq_true rfl⟩)))))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨22, of_decide_eq_true rfl⟩)
(.accept ⟨32, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨102, of_decide_eq_true rfl⟩)
(.accept ⟨112, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨260, of_decide_eq_true rfl⟩)
(.accept ⟨270, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨340, of_decide_eq_true rfl⟩)
(.accept ⟨350, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨498, of_decide_eq_true rfl⟩)
(.accept ⟨508, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨578, of_decide_eq_true rfl⟩)
(.accept ⟨588, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨666, of_decide_eq_true rfl⟩)
(.accept ⟨676, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨746, of_decide_eq_true rfl⟩)
(.accept ⟨756, of_decide_eq_true rfl⟩))))))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1100, of_decide_eq_true rfl⟩)
(.accept ⟨1110, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1180, of_decide_eq_true rfl⟩)
(.accept ⟨1190, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1308, of_decide_eq_true rfl⟩)
(.accept ⟨1318, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1388, of_decide_eq_true rfl⟩)
(.accept ⟨1398, of_decide_eq_true rfl⟩))))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1102, of_decide_eq_true rfl⟩)
(.accept ⟨1112, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1182, of_decide_eq_true rfl⟩)
(.accept ⟨1192, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1310, of_decide_eq_true rfl⟩)
(.accept ⟨1320, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1390, of_decide_eq_true rfl⟩)
(.accept ⟨1400, of_decide_eq_true rfl⟩)))))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨120, of_decide_eq_true rfl⟩)
(.accept ⟨130, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨140, of_decide_eq_true rfl⟩)
(.accept ⟨150, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨358, of_decide_eq_true rfl⟩)
(.accept ⟨368, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨378, of_decide_eq_true rfl⟩)
(.accept ⟨388, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨596, of_decide_eq_true rfl⟩)
(.accept ⟨606, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨616, of_decide_eq_true rfl⟩)
(.accept ⟨626, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨764, of_decide_eq_true rfl⟩)
(.accept ⟨774, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨784, of_decide_eq_true rfl⟩)
(.accept ⟨794, of_decide_eq_true rfl⟩)))))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨122, of_decide_eq_true rfl⟩)
(.accept ⟨132, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨142, of_decide_eq_true rfl⟩)
(.accept ⟨152, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨360, of_decide_eq_true rfl⟩)
(.accept ⟨370, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨380, of_decide_eq_true rfl⟩)
(.accept ⟨390, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨598, of_decide_eq_true rfl⟩)
(.accept ⟨608, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨618, of_decide_eq_true rfl⟩)
(.accept ⟨628, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨766, of_decide_eq_true rfl⟩)
(.accept ⟨776, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨786, of_decide_eq_true rfl⟩)
(.accept ⟨796, of_decide_eq_true rfl⟩))))))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1200, of_decide_eq_true rfl⟩)
(.accept ⟨1210, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1220, of_decide_eq_true rfl⟩)
(.accept ⟨1230, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1408, of_decide_eq_true rfl⟩)
(.accept ⟨1418, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1428, of_decide_eq_true rfl⟩)
(.accept ⟨1438, of_decide_eq_true rfl⟩))))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1202, of_decide_eq_true rfl⟩)
(.accept ⟨1212, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1222, of_decide_eq_true rfl⟩)
(.accept ⟨1232, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1410, of_decide_eq_true rfl⟩)
(.accept ⟨1420, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1430, of_decide_eq_true rfl⟩)
(.accept ⟨1440, of_decide_eq_true rfl⟩)))))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨21, of_decide_eq_true rfl⟩)
(.accept ⟨31, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨101, of_decide_eq_true rfl⟩)
(.accept ⟨111, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨259, of_decide_eq_true rfl⟩)
(.accept ⟨269, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨339, of_decide_eq_true rfl⟩)
(.accept ⟨349, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨497, of_decide_eq_true rfl⟩)
(.accept ⟨507, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨577, of_decide_eq_true rfl⟩)
(.accept ⟨587, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨665, of_decide_eq_true rfl⟩)
(.accept ⟨675, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨745, of_decide_eq_true rfl⟩)
(.accept ⟨755, of_decide_eq_true rfl⟩)))))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨23, of_decide_eq_true rfl⟩)
(.accept ⟨33, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨103, of_decide_eq_true rfl⟩)
(.accept ⟨113, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨261, of_decide_eq_true rfl⟩)
(.accept ⟨271, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨341, of_decide_eq_true rfl⟩)
(.accept ⟨351, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨499, of_decide_eq_true rfl⟩)
(.accept ⟨509, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨579, of_decide_eq_true rfl⟩)
(.accept ⟨589, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨667, of_decide_eq_true rfl⟩)
(.accept ⟨677, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨747, of_decide_eq_true rfl⟩)
(.accept ⟨757, of_decide_eq_true rfl⟩))))))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1101, of_decide_eq_true rfl⟩)
(.accept ⟨1111, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1181, of_decide_eq_true rfl⟩)
(.accept ⟨1191, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1309, of_decide_eq_true rfl⟩)
(.accept ⟨1319, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1389, of_decide_eq_true rfl⟩)
(.accept ⟨1399, of_decide_eq_true rfl⟩))))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1103, of_decide_eq_true rfl⟩)
(.accept ⟨1113, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1183, of_decide_eq_true rfl⟩)
(.accept ⟨1193, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1311, of_decide_eq_true rfl⟩)
(.accept ⟨1321, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1391, of_decide_eq_true rfl⟩)
(.accept ⟨1401, of_decide_eq_true rfl⟩)))))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨121, of_decide_eq_true rfl⟩)
(.accept ⟨131, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨141, of_decide_eq_true rfl⟩)
(.accept ⟨151, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨359, of_decide_eq_true rfl⟩)
(.accept ⟨369, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨379, of_decide_eq_true rfl⟩)
(.accept ⟨389, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨597, of_decide_eq_true rfl⟩)
(.accept ⟨607, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨617, of_decide_eq_true rfl⟩)
(.accept ⟨627, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨765, of_decide_eq_true rfl⟩)
(.accept ⟨775, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨785, of_decide_eq_true rfl⟩)
(.accept ⟨795, of_decide_eq_true rfl⟩)))))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨123, of_decide_eq_true rfl⟩)
(.accept ⟨133, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨143, of_decide_eq_true rfl⟩)
(.accept ⟨153, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨361, of_decide_eq_true rfl⟩)
(.accept ⟨371, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨381, of_decide_eq_true rfl⟩)
(.accept ⟨391, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨599, of_decide_eq_true rfl⟩)
(.accept ⟨609, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨619, of_decide_eq_true rfl⟩)
(.accept ⟨629, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨767, of_decide_eq_true rfl⟩)
(.accept ⟨777, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨787, of_decide_eq_true rfl⟩)
(.accept ⟨797, of_decide_eq_true rfl⟩))))))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1201, of_decide_eq_true rfl⟩)
(.accept ⟨1211, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1221, of_decide_eq_true rfl⟩)
(.accept ⟨1231, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1409, of_decide_eq_true rfl⟩)
(.accept ⟨1419, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1429, of_decide_eq_true rfl⟩)
(.accept ⟨1439, of_decide_eq_true rfl⟩))))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1203, of_decide_eq_true rfl⟩)
(.accept ⟨1213, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1223, of_decide_eq_true rfl⟩)
(.accept ⟨1233, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1411, of_decide_eq_true rfl⟩)
(.accept ⟨1421, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1431, of_decide_eq_true rfl⟩)
(.accept ⟨1441, of_decide_eq_true rfl⟩)))))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))))))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨458, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨459, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨78, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨160, of_decide_eq_true rfl⟩)
(.accept ⟨398, of_decide_eq_true rfl⟩))
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨636, of_decide_eq_true rfl⟩)
(.accept ⟨804, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨162, of_decide_eq_true rfl⟩)
(.accept ⟨400, of_decide_eq_true rfl⟩))
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨638, of_decide_eq_true rfl⟩)
(.accept ⟨806, of_decide_eq_true rfl⟩))))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.accept ⟨1240, of_decide_eq_true rfl⟩)
(.accept ⟨1448, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.accept ⟨1242, of_decide_eq_true rfl⟩)
(.reject ⟨465, of_decide_eq_true rfl⟩))))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨161, of_decide_eq_true rfl⟩)
(.accept ⟨399, of_decide_eq_true rfl⟩))
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨637, of_decide_eq_true rfl⟩)
(.accept ⟨805, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨163, of_decide_eq_true rfl⟩)
(.accept ⟨401, of_decide_eq_true rfl⟩))
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨639, of_decide_eq_true rfl⟩)
(.accept ⟨807, of_decide_eq_true rfl⟩))))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.accept ⟨1241, of_decide_eq_true rfl⟩)
(.accept ⟨1449, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.accept ⟨1243, of_decide_eq_true rfl⟩)
(.reject ⟨465, of_decide_eq_true rfl⟩))))))
(.reject ⟨674, of_decide_eq_true rfl⟩))))))))))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨832, of_decide_eq_true rfl⟩)
(.accept ⟨842, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨872, of_decide_eq_true rfl⟩)
(.accept ⟨882, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨834, of_decide_eq_true rfl⟩)
(.accept ⟨844, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨874, of_decide_eq_true rfl⟩)
(.accept ⟨884, of_decide_eq_true rfl⟩))))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1474, of_decide_eq_true rfl⟩)
(.accept ⟨1484, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1476, of_decide_eq_true rfl⟩)
(.accept ⟨1486, of_decide_eq_true rfl⟩)))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨833, of_decide_eq_true rfl⟩)
(.accept ⟨843, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨873, of_decide_eq_true rfl⟩)
(.accept ⟨883, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨835, of_decide_eq_true rfl⟩)
(.accept ⟨845, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨875, of_decide_eq_true rfl⟩)
(.accept ⟨885, of_decide_eq_true rfl⟩))))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1475, of_decide_eq_true rfl⟩)
(.accept ⟨1485, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1477, of_decide_eq_true rfl⟩)
(.accept ⟨1487, of_decide_eq_true rfl⟩)))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))
(.reject ⟨674, of_decide_eq_true rfl⟩))))))
(.reject ⟨459, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.reject ⟨425, of_decide_eq_true rfl⟩))
(.reject ⟨732, of_decide_eq_true rfl⟩)))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨52, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨184, of_decide_eq_true rfl⟩)
(.accept ⟨192, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨422, of_decide_eq_true rfl⟩)
(.accept ⟨430, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨186, of_decide_eq_true rfl⟩)
(.accept ⟨194, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨424, of_decide_eq_true rfl⟩)
(.accept ⟨432, of_decide_eq_true rfl⟩))))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨185, of_decide_eq_true rfl⟩)
(.accept ⟨193, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨423, of_decide_eq_true rfl⟩)
(.accept ⟨431, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨187, of_decide_eq_true rfl⟩)
(.accept ⟨195, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨425, of_decide_eq_true rfl⟩)
(.accept ⟨433, of_decide_eq_true rfl⟩))))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨457, of_decide_eq_true rfl⟩))
(.reject ⟨49, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨30, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨216, of_decide_eq_true rfl⟩)
(.accept ⟨454, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨218, of_decide_eq_true rfl⟩)
(.accept ⟨456, of_decide_eq_true rfl⟩)))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))
(.reject ⟨458, of_decide_eq_true rfl⟩))
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.accept ⟨224, of_decide_eq_true rfl⟩)
(.accept ⟨232, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.accept ⟨462, of_decide_eq_true rfl⟩)
(.accept ⟨470, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.accept ⟨226, of_decide_eq_true rfl⟩)
(.accept ⟨234, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.accept ⟨464, of_decide_eq_true rfl⟩)
(.accept ⟨472, of_decide_eq_true rfl⟩))))
(.reject ⟨142, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨217, of_decide_eq_true rfl⟩)
(.accept ⟨455, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨219, of_decide_eq_true rfl⟩)
(.accept ⟨457, of_decide_eq_true rfl⟩)))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))
(.reject ⟨458, of_decide_eq_true rfl⟩))
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.accept ⟨225, of_decide_eq_true rfl⟩)
(.accept ⟨233, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.accept ⟨463, of_decide_eq_true rfl⟩)
(.accept ⟨471, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.accept ⟨227, of_decide_eq_true rfl⟩)
(.accept ⟨235, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.accept ⟨465, of_decide_eq_true rfl⟩)
(.accept ⟨473, of_decide_eq_true rfl⟩))))
(.reject ⟨142, of_decide_eq_true rfl⟩)))))))))))))
(.reject ⟨732, of_decide_eq_true rfl⟩))
(.reject ⟨672, of_decide_eq_true rfl⟩))))
(.reject ⟨51, of_decide_eq_true rfl⟩)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked165 : Certificate.checkMask projection candidates clauses 546368598144829113368066002107176073614589952 92842091440735426910406612313040285518266456 cert165 = true := by
  decide +kernel
/-- The coverage subtree at node 166; `checked166` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert166 : Certificate 149 1897 969 := (.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨629, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨912, of_decide_eq_true rfl⟩)
(.accept ⟨922, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨991, of_decide_eq_true rfl⟩)
(.accept ⟨1001, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨914, of_decide_eq_true rfl⟩)
(.accept ⟨924, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨993, of_decide_eq_true rfl⟩)
(.accept ⟨1003, of_decide_eq_true rfl⟩))))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1514, of_decide_eq_true rfl⟩)
(.accept ⟨1524, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1516, of_decide_eq_true rfl⟩)
(.accept ⟨1526, of_decide_eq_true rfl⟩)))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨913, of_decide_eq_true rfl⟩)
(.accept ⟨923, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨992, of_decide_eq_true rfl⟩)
(.accept ⟨1002, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨915, of_decide_eq_true rfl⟩)
(.accept ⟨925, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨994, of_decide_eq_true rfl⟩)
(.accept ⟨1004, of_decide_eq_true rfl⟩))))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1515, of_decide_eq_true rfl⟩)
(.accept ⟨1525, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1517, of_decide_eq_true rfl⟩)
(.accept ⟨1527, of_decide_eq_true rfl⟩)))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))))
(.reject ⟨627, of_decide_eq_true rfl⟩))
(.reject ⟨459, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨952, of_decide_eq_true rfl⟩)
(.accept ⟨957, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨960, of_decide_eq_true rfl⟩)
(.accept ⟨965, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1031, of_decide_eq_true rfl⟩)
(.accept ⟨1036, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1039, of_decide_eq_true rfl⟩)
(.accept ⟨1044, of_decide_eq_true rfl⟩))))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨953, of_decide_eq_true rfl⟩)
(.accept ⟨958, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨961, of_decide_eq_true rfl⟩)
(.accept ⟨966, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1032, of_decide_eq_true rfl⟩)
(.accept ⟨1037, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1040, of_decide_eq_true rfl⟩)
(.accept ⟨1045, of_decide_eq_true rfl⟩)))))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1554, of_decide_eq_true rfl⟩)
(.accept ⟨1559, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1562, of_decide_eq_true rfl⟩)
(.accept ⟨1567, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1555, of_decide_eq_true rfl⟩)
(.accept ⟨1560, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1563, of_decide_eq_true rfl⟩)
(.accept ⟨1568, of_decide_eq_true rfl⟩))))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨458, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨459, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨969, of_decide_eq_true rfl⟩)
(.accept ⟨1048, of_decide_eq_true rfl⟩))
(.reject ⟨464, of_decide_eq_true rfl⟩))
(.reject ⟨463, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨50, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨52, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1056, of_decide_eq_true rfl⟩)
(.accept ⟨1059, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1057, of_decide_eq_true rfl⟩)
(.accept ⟨1060, of_decide_eq_true rfl⟩)))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))
(.reject ⟨49, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨30, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1070, of_decide_eq_true rfl⟩)
(.accept ⟨1074, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1071, of_decide_eq_true rfl⟩)
(.accept ⟨1075, of_decide_eq_true rfl⟩)))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))))
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨457, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨30, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨458, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.accept ⟨1078, of_decide_eq_true rfl⟩)
(.reject ⟨463, of_decide_eq_true rfl⟩))))))
(.reject ⟨672, of_decide_eq_true rfl⟩))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked166 : Certificate.checkMask projection candidates clauses 546368600803285104937897747914790194175279104 92842088782279435340574866505426164957577304 cert166 = true := by
  decide +kernel
/-- The coverage subtree at node 164; `checked164` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert164 : Certificate 149 1897 969 := .split ⟨121, of_decide_eq_true rfl⟩ cert165 cert166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked164 : Certificate.checkMask projection candidates clauses 546368598144829113368066002107176073614589952 92842088782279435340574866505426164957577304 cert164 = true := by
  exact Certificate.checkMask_split projection candidates clauses 546368598144829113368066002107176073614589952 92842088782279435340574866505426164957577304 546368600803285104937897747914790194175279104 92842091440735426910406612313040285518266456 ⟨121, of_decide_eq_true rfl⟩ cert165 cert166 (by decide +kernel) checked165 checked166
/-- The coverage subtree at node 167; `checked167` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert167 : Certificate 149 1897 969 := (.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨9, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨11, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨12, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨29, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨30, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨1256, of_decide_eq_true rfl⟩)
(.accept ⟨1276, of_decide_eq_true rfl⟩))
(.reject ⟨458, of_decide_eq_true rfl⟩))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.accept ⟨1260, of_decide_eq_true rfl⟩)
(.accept ⟨1264, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.accept ⟨1280, of_decide_eq_true rfl⟩)
(.accept ⟨1284, of_decide_eq_true rfl⟩))))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨1257, of_decide_eq_true rfl⟩)
(.accept ⟨1277, of_decide_eq_true rfl⟩))
(.reject ⟨458, of_decide_eq_true rfl⟩))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.accept ⟨1261, of_decide_eq_true rfl⟩)
(.accept ⟨1265, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.accept ⟨1281, of_decide_eq_true rfl⟩)
(.accept ⟨1285, of_decide_eq_true rfl⟩))))))
(.reject ⟨732, of_decide_eq_true rfl⟩))
(.reject ⟨51, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨629, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨50, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1575, of_decide_eq_true rfl⟩)
(.accept ⟨1577, of_decide_eq_true rfl⟩)))))))
(.reject ⟨463, of_decide_eq_true rfl⟩))))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked167 : Certificate.checkMask projection candidates clauses 546368598144829113368066002107176073614589968 92842088782279435340574866505426164957577288 cert167 = true := by
  decide +kernel
/-- The coverage subtree at node 163; `checked163` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert163 : Certificate 149 1897 969 := .split ⟨4, of_decide_eq_true rfl⟩ cert164 cert167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked163 : Certificate.checkMask projection candidates clauses 546368598144829113368066002107176073614589952 92842088782279435340574866505426164957577288 cert163 = true := by
  exact Certificate.checkMask_split projection candidates clauses 546368598144829113368066002107176073614589952 92842088782279435340574866505426164957577288 546368598144829113368066002107176073614589968 92842088782279435340574866505426164957577304 ⟨4, of_decide_eq_true rfl⟩ cert164 cert167 (by decide +kernel) checked164 checked167
/-- The coverage subtree at node 168; `checked168` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert168 : Certificate 149 1897 969 := (.reject ⟨190, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked168 : Certificate.checkMask projection candidates clauses 546368598809443111260523938559079603754762240 92842088117665437448116930053522634817405000 cert168 = true := by
  decide +kernel
/-- The coverage subtree at node 162; `checked162` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert162 : Certificate 149 1897 969 := .split ⟨119, of_decide_eq_true rfl⟩ cert163 cert168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked162 : Certificate.checkMask projection candidates clauses 546368598144829113368066002107176073614589952 92842088117665437448116930053522634817405000 cert162 = true := by
  exact Certificate.checkMask_split projection candidates clauses 546368598144829113368066002107176073614589952 92842088117665437448116930053522634817405000 546368598809443111260523938559079603754762240 92842088782279435340574866505426164957577288 ⟨119, of_decide_eq_true rfl⟩ cert163 cert168 (by decide +kernel) checked163 checked168
/-- The coverage subtree at node 169; `checked169` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert169 : Certificate 149 1897 969 := (.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨573, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨574, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨349, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨575, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨356, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨357, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨578, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨579, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨582, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨24, of_decide_eq_true rfl⟩)
(.accept ⟨34, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨104, of_decide_eq_true rfl⟩)
(.accept ⟨114, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨262, of_decide_eq_true rfl⟩)
(.accept ⟨272, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨342, of_decide_eq_true rfl⟩)
(.accept ⟨352, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨500, of_decide_eq_true rfl⟩)
(.accept ⟨510, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨580, of_decide_eq_true rfl⟩)
(.accept ⟨590, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨668, of_decide_eq_true rfl⟩)
(.accept ⟨678, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨748, of_decide_eq_true rfl⟩)
(.accept ⟨758, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1104, of_decide_eq_true rfl⟩)
(.accept ⟨1114, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1184, of_decide_eq_true rfl⟩)
(.accept ⟨1194, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1312, of_decide_eq_true rfl⟩)
(.accept ⟨1322, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1392, of_decide_eq_true rfl⟩)
(.accept ⟨1402, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨25, of_decide_eq_true rfl⟩)
(.accept ⟨35, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨105, of_decide_eq_true rfl⟩)
(.accept ⟨115, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨263, of_decide_eq_true rfl⟩)
(.accept ⟨273, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨343, of_decide_eq_true rfl⟩)
(.accept ⟨353, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨501, of_decide_eq_true rfl⟩)
(.accept ⟨511, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨581, of_decide_eq_true rfl⟩)
(.accept ⟨591, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨669, of_decide_eq_true rfl⟩)
(.accept ⟨679, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨749, of_decide_eq_true rfl⟩)
(.accept ⟨759, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1105, of_decide_eq_true rfl⟩)
(.accept ⟨1115, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1185, of_decide_eq_true rfl⟩)
(.accept ⟨1195, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1313, of_decide_eq_true rfl⟩)
(.accept ⟨1323, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1393, of_decide_eq_true rfl⟩)
(.accept ⟨1403, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨836, of_decide_eq_true rfl⟩)
(.accept ⟨846, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨876, of_decide_eq_true rfl⟩)
(.accept ⟨886, of_decide_eq_true rfl⟩)))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨916, of_decide_eq_true rfl⟩)
(.accept ⟨926, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨995, of_decide_eq_true rfl⟩)
(.accept ⟨1005, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1478, of_decide_eq_true rfl⟩)
(.accept ⟨1488, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1518, of_decide_eq_true rfl⟩)
(.accept ⟨1528, of_decide_eq_true rfl⟩)))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨837, of_decide_eq_true rfl⟩)
(.accept ⟨847, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨877, of_decide_eq_true rfl⟩)
(.accept ⟨887, of_decide_eq_true rfl⟩)))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨917, of_decide_eq_true rfl⟩)
(.accept ⟨927, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨996, of_decide_eq_true rfl⟩)
(.accept ⟨1006, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1479, of_decide_eq_true rfl⟩)
(.accept ⟨1489, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1519, of_decide_eq_true rfl⟩)
(.accept ⟨1529, of_decide_eq_true rfl⟩)))
(.reject ⟨674, of_decide_eq_true rfl⟩))))))
(.reject ⟨731, of_decide_eq_true rfl⟩)))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.reject ⟨52, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨124, of_decide_eq_true rfl⟩)
(.accept ⟨134, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨144, of_decide_eq_true rfl⟩)
(.accept ⟨154, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨362, of_decide_eq_true rfl⟩)
(.accept ⟨372, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨382, of_decide_eq_true rfl⟩)
(.accept ⟨392, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨600, of_decide_eq_true rfl⟩)
(.accept ⟨610, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨620, of_decide_eq_true rfl⟩)
(.accept ⟨630, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨768, of_decide_eq_true rfl⟩)
(.accept ⟨778, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨788, of_decide_eq_true rfl⟩)
(.accept ⟨798, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1204, of_decide_eq_true rfl⟩)
(.accept ⟨1214, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1224, of_decide_eq_true rfl⟩)
(.accept ⟨1234, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1412, of_decide_eq_true rfl⟩)
(.accept ⟨1422, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1432, of_decide_eq_true rfl⟩)
(.accept ⟨1442, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨125, of_decide_eq_true rfl⟩)
(.accept ⟨135, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨145, of_decide_eq_true rfl⟩)
(.accept ⟨155, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨363, of_decide_eq_true rfl⟩)
(.accept ⟨373, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨383, of_decide_eq_true rfl⟩)
(.accept ⟨393, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨601, of_decide_eq_true rfl⟩)
(.accept ⟨611, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨621, of_decide_eq_true rfl⟩)
(.accept ⟨631, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨769, of_decide_eq_true rfl⟩)
(.accept ⟨779, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨789, of_decide_eq_true rfl⟩)
(.accept ⟨799, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1205, of_decide_eq_true rfl⟩)
(.accept ⟨1215, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1225, of_decide_eq_true rfl⟩)
(.accept ⟨1235, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1413, of_decide_eq_true rfl⟩)
(.accept ⟨1423, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1433, of_decide_eq_true rfl⟩)
(.accept ⟨1443, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨188, of_decide_eq_true rfl⟩)
(.accept ⟨196, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨426, of_decide_eq_true rfl⟩)
(.accept ⟨434, of_decide_eq_true rfl⟩)))
(.reject ⟨49, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨30, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨220, of_decide_eq_true rfl⟩)
(.accept ⟨228, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨458, of_decide_eq_true rfl⟩)
(.accept ⟨466, of_decide_eq_true rfl⟩)))))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨189, of_decide_eq_true rfl⟩)
(.accept ⟨197, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨427, of_decide_eq_true rfl⟩)
(.accept ⟨435, of_decide_eq_true rfl⟩)))
(.reject ⟨49, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨30, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨221, of_decide_eq_true rfl⟩)
(.accept ⟨229, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨459, of_decide_eq_true rfl⟩)
(.accept ⟨467, of_decide_eq_true rfl⟩)))))))
(.reject ⟨672, of_decide_eq_true rfl⟩))
(.reject ⟨51, of_decide_eq_true rfl⟩)))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨732, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨954, of_decide_eq_true rfl⟩)
(.accept ⟨959, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨962, of_decide_eq_true rfl⟩)
(.accept ⟨967, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1033, of_decide_eq_true rfl⟩)
(.accept ⟨1038, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1041, of_decide_eq_true rfl⟩)
(.accept ⟨1046, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1556, of_decide_eq_true rfl⟩)
(.accept ⟨1561, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1564, of_decide_eq_true rfl⟩)
(.accept ⟨1569, of_decide_eq_true rfl⟩)))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨50, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1058, of_decide_eq_true rfl⟩)
(.accept ⟨1061, of_decide_eq_true rfl⟩))
(.reject ⟨49, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨30, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1072, of_decide_eq_true rfl⟩)
(.accept ⟨1076, of_decide_eq_true rfl⟩))))
(.reject ⟨672, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨676, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨567, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked169 : Certificate.checkMask projection candidates clauses 546368598147425261797333415921441321779200000 92842088115069289018849516239257386652794952 cert169 = true := by
  decide +kernel
/-- The coverage subtree at node 161; `checked161` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert161 : Certificate 149 1897 969 := .split ⟨111, of_decide_eq_true rfl⟩ cert162 cert169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked161 : Certificate.checkMask projection candidates clauses 546368598144829113368066002107176073614589952 92842088115069289018849516239257386652794952 cert161 = true := by
  exact Certificate.checkMask_split projection candidates clauses 546368598144829113368066002107176073614589952 92842088115069289018849516239257386652794952 546368598147425261797333415921441321779200000 92842088117665437448116930053522634817405000 ⟨111, of_decide_eq_true rfl⟩ cert162 cert169 (by decide +kernel) checked162 checked169
/-- The coverage subtree at node 170; `checked170` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert170 : Certificate 149 1897 969 := (.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨167, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨58, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨168, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨169, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨170, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨349, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨356, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨26, of_decide_eq_true rfl⟩)
(.accept ⟨36, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨106, of_decide_eq_true rfl⟩)
(.accept ⟨116, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨264, of_decide_eq_true rfl⟩)
(.accept ⟨274, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨344, of_decide_eq_true rfl⟩)
(.accept ⟨354, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨502, of_decide_eq_true rfl⟩)
(.accept ⟨512, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨582, of_decide_eq_true rfl⟩)
(.accept ⟨592, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨670, of_decide_eq_true rfl⟩)
(.accept ⟨680, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨750, of_decide_eq_true rfl⟩)
(.accept ⟨760, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1106, of_decide_eq_true rfl⟩)
(.accept ⟨1116, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1186, of_decide_eq_true rfl⟩)
(.accept ⟨1196, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1314, of_decide_eq_true rfl⟩)
(.accept ⟨1324, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1394, of_decide_eq_true rfl⟩)
(.accept ⟨1404, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨27, of_decide_eq_true rfl⟩)
(.accept ⟨37, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨107, of_decide_eq_true rfl⟩)
(.accept ⟨117, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨265, of_decide_eq_true rfl⟩)
(.accept ⟨275, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨345, of_decide_eq_true rfl⟩)
(.accept ⟨355, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨503, of_decide_eq_true rfl⟩)
(.accept ⟨513, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨583, of_decide_eq_true rfl⟩)
(.accept ⟨593, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨671, of_decide_eq_true rfl⟩)
(.accept ⟨681, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨751, of_decide_eq_true rfl⟩)
(.accept ⟨761, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1107, of_decide_eq_true rfl⟩)
(.accept ⟨1117, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1187, of_decide_eq_true rfl⟩)
(.accept ⟨1197, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1315, of_decide_eq_true rfl⟩)
(.accept ⟨1325, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1395, of_decide_eq_true rfl⟩)
(.accept ⟨1405, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨838, of_decide_eq_true rfl⟩)
(.accept ⟨848, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨878, of_decide_eq_true rfl⟩)
(.accept ⟨888, of_decide_eq_true rfl⟩)))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨918, of_decide_eq_true rfl⟩)
(.accept ⟨928, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨997, of_decide_eq_true rfl⟩)
(.accept ⟨1007, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1480, of_decide_eq_true rfl⟩)
(.accept ⟨1490, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1520, of_decide_eq_true rfl⟩)
(.accept ⟨1530, of_decide_eq_true rfl⟩)))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨839, of_decide_eq_true rfl⟩)
(.accept ⟨849, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨879, of_decide_eq_true rfl⟩)
(.accept ⟨889, of_decide_eq_true rfl⟩)))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨919, of_decide_eq_true rfl⟩)
(.accept ⟨929, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨998, of_decide_eq_true rfl⟩)
(.accept ⟨1008, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1481, of_decide_eq_true rfl⟩)
(.accept ⟨1491, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1521, of_decide_eq_true rfl⟩)
(.accept ⟨1531, of_decide_eq_true rfl⟩)))
(.reject ⟨674, of_decide_eq_true rfl⟩))))))
(.reject ⟨731, of_decide_eq_true rfl⟩)))
(.reject ⟨165, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨573, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨578, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨579, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨28, of_decide_eq_true rfl⟩)
(.accept ⟨38, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨108, of_decide_eq_true rfl⟩)
(.accept ⟨118, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨266, of_decide_eq_true rfl⟩)
(.accept ⟨276, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨346, of_decide_eq_true rfl⟩)
(.accept ⟨356, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨504, of_decide_eq_true rfl⟩)
(.accept ⟨514, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨584, of_decide_eq_true rfl⟩)
(.accept ⟨594, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨672, of_decide_eq_true rfl⟩)
(.accept ⟨682, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨752, of_decide_eq_true rfl⟩)
(.accept ⟨762, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1108, of_decide_eq_true rfl⟩)
(.accept ⟨1118, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1188, of_decide_eq_true rfl⟩)
(.accept ⟨1198, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1316, of_decide_eq_true rfl⟩)
(.accept ⟨1326, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1396, of_decide_eq_true rfl⟩)
(.accept ⟨1406, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨29, of_decide_eq_true rfl⟩)
(.accept ⟨39, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨109, of_decide_eq_true rfl⟩)
(.accept ⟨119, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨267, of_decide_eq_true rfl⟩)
(.accept ⟨277, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨347, of_decide_eq_true rfl⟩)
(.accept ⟨357, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨505, of_decide_eq_true rfl⟩)
(.accept ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨585, of_decide_eq_true rfl⟩)
(.accept ⟨595, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨673, of_decide_eq_true rfl⟩)
(.accept ⟨683, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨753, of_decide_eq_true rfl⟩)
(.accept ⟨763, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1109, of_decide_eq_true rfl⟩)
(.accept ⟨1119, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1189, of_decide_eq_true rfl⟩)
(.accept ⟨1199, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1317, of_decide_eq_true rfl⟩)
(.accept ⟨1327, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1397, of_decide_eq_true rfl⟩)
(.accept ⟨1407, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨840, of_decide_eq_true rfl⟩)
(.accept ⟨850, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨880, of_decide_eq_true rfl⟩)
(.accept ⟨890, of_decide_eq_true rfl⟩)))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨920, of_decide_eq_true rfl⟩)
(.accept ⟨930, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨999, of_decide_eq_true rfl⟩)
(.accept ⟨1009, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1482, of_decide_eq_true rfl⟩)
(.accept ⟨1492, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1522, of_decide_eq_true rfl⟩)
(.accept ⟨1532, of_decide_eq_true rfl⟩)))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨841, of_decide_eq_true rfl⟩)
(.accept ⟨851, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨881, of_decide_eq_true rfl⟩)
(.accept ⟨891, of_decide_eq_true rfl⟩)))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨921, of_decide_eq_true rfl⟩)
(.accept ⟨931, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1000, of_decide_eq_true rfl⟩)
(.accept ⟨1010, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1483, of_decide_eq_true rfl⟩)
(.accept ⟨1493, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1523, of_decide_eq_true rfl⟩)
(.accept ⟨1533, of_decide_eq_true rfl⟩)))
(.reject ⟨674, of_decide_eq_true rfl⟩))))))
(.reject ⟨731, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨459, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.reject ⟨52, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨126, of_decide_eq_true rfl⟩)
(.accept ⟨136, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨146, of_decide_eq_true rfl⟩)
(.accept ⟨156, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨364, of_decide_eq_true rfl⟩)
(.accept ⟨374, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨384, of_decide_eq_true rfl⟩)
(.accept ⟨394, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨602, of_decide_eq_true rfl⟩)
(.accept ⟨612, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨622, of_decide_eq_true rfl⟩)
(.accept ⟨632, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨770, of_decide_eq_true rfl⟩)
(.accept ⟨780, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨790, of_decide_eq_true rfl⟩)
(.accept ⟨800, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1206, of_decide_eq_true rfl⟩)
(.accept ⟨1216, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1226, of_decide_eq_true rfl⟩)
(.accept ⟨1236, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1414, of_decide_eq_true rfl⟩)
(.accept ⟨1424, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1434, of_decide_eq_true rfl⟩)
(.accept ⟨1444, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨458, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨459, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨164, of_decide_eq_true rfl⟩)
(.accept ⟨402, of_decide_eq_true rfl⟩))
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨640, of_decide_eq_true rfl⟩)
(.accept ⟨808, of_decide_eq_true rfl⟩)))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.accept ⟨1244, of_decide_eq_true rfl⟩)
(.accept ⟨1450, of_decide_eq_true rfl⟩))
(.reject ⟨674, of_decide_eq_true rfl⟩))))))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨127, of_decide_eq_true rfl⟩)
(.accept ⟨137, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨147, of_decide_eq_true rfl⟩)
(.accept ⟨157, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨365, of_decide_eq_true rfl⟩)
(.accept ⟨375, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨385, of_decide_eq_true rfl⟩)
(.accept ⟨395, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨603, of_decide_eq_true rfl⟩)
(.accept ⟨613, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨623, of_decide_eq_true rfl⟩)
(.accept ⟨633, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨771, of_decide_eq_true rfl⟩)
(.accept ⟨781, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨791, of_decide_eq_true rfl⟩)
(.accept ⟨801, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1207, of_decide_eq_true rfl⟩)
(.accept ⟨1217, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1227, of_decide_eq_true rfl⟩)
(.accept ⟨1237, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1415, of_decide_eq_true rfl⟩)
(.accept ⟨1425, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1435, of_decide_eq_true rfl⟩)
(.accept ⟨1445, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨458, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨459, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨165, of_decide_eq_true rfl⟩)
(.accept ⟨403, of_decide_eq_true rfl⟩))
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨641, of_decide_eq_true rfl⟩)
(.accept ⟨809, of_decide_eq_true rfl⟩)))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.accept ⟨1245, of_decide_eq_true rfl⟩)
(.accept ⟨1451, of_decide_eq_true rfl⟩))
(.reject ⟨674, of_decide_eq_true rfl⟩))))))))
(.reject ⟨732, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨629, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.accept ⟨955, of_decide_eq_true rfl⟩)
(.accept ⟨963, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.accept ⟨1034, of_decide_eq_true rfl⟩)
(.accept ⟨1042, of_decide_eq_true rfl⟩)))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.accept ⟨1557, of_decide_eq_true rfl⟩)
(.accept ⟨1565, of_decide_eq_true rfl⟩))
(.reject ⟨674, of_decide_eq_true rfl⟩)))))))
(.reject ⟨458, of_decide_eq_true rfl⟩))
(.reject ⟨178, of_decide_eq_true rfl⟩)))
(.reject ⟨165, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.reject ⟨159, of_decide_eq_true rfl⟩))
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨573, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨578, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨579, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨128, of_decide_eq_true rfl⟩)
(.accept ⟨138, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨148, of_decide_eq_true rfl⟩)
(.accept ⟨158, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨366, of_decide_eq_true rfl⟩)
(.accept ⟨376, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨386, of_decide_eq_true rfl⟩)
(.accept ⟨396, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨604, of_decide_eq_true rfl⟩)
(.accept ⟨614, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨624, of_decide_eq_true rfl⟩)
(.accept ⟨634, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨772, of_decide_eq_true rfl⟩)
(.accept ⟨782, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨792, of_decide_eq_true rfl⟩)
(.accept ⟨802, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1208, of_decide_eq_true rfl⟩)
(.accept ⟨1218, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1228, of_decide_eq_true rfl⟩)
(.accept ⟨1238, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1416, of_decide_eq_true rfl⟩)
(.accept ⟨1426, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1436, of_decide_eq_true rfl⟩)
(.accept ⟨1446, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨458, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨459, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨166, of_decide_eq_true rfl⟩)
(.accept ⟨404, of_decide_eq_true rfl⟩))
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨642, of_decide_eq_true rfl⟩)
(.accept ⟨810, of_decide_eq_true rfl⟩)))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.accept ⟨1246, of_decide_eq_true rfl⟩)
(.accept ⟨1452, of_decide_eq_true rfl⟩))
(.reject ⟨674, of_decide_eq_true rfl⟩))))))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨129, of_decide_eq_true rfl⟩)
(.accept ⟨139, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨149, of_decide_eq_true rfl⟩)
(.accept ⟨159, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨367, of_decide_eq_true rfl⟩)
(.accept ⟨377, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨387, of_decide_eq_true rfl⟩)
(.accept ⟨397, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨605, of_decide_eq_true rfl⟩)
(.accept ⟨615, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨625, of_decide_eq_true rfl⟩)
(.accept ⟨635, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨773, of_decide_eq_true rfl⟩)
(.accept ⟨783, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨793, of_decide_eq_true rfl⟩)
(.accept ⟨803, of_decide_eq_true rfl⟩)))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1209, of_decide_eq_true rfl⟩)
(.accept ⟨1219, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1229, of_decide_eq_true rfl⟩)
(.accept ⟨1239, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1417, of_decide_eq_true rfl⟩)
(.accept ⟨1427, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1437, of_decide_eq_true rfl⟩)
(.accept ⟨1447, of_decide_eq_true rfl⟩))))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨458, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨459, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨167, of_decide_eq_true rfl⟩)
(.accept ⟨405, of_decide_eq_true rfl⟩))
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨643, of_decide_eq_true rfl⟩)
(.accept ⟨811, of_decide_eq_true rfl⟩)))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.accept ⟨1247, of_decide_eq_true rfl⟩)
(.accept ⟨1453, of_decide_eq_true rfl⟩))
(.reject ⟨674, of_decide_eq_true rfl⟩))))))))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨732, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨956, of_decide_eq_true rfl⟩)
(.accept ⟨1035, of_decide_eq_true rfl⟩))
(.reject ⟨177, of_decide_eq_true rfl⟩))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨964, of_decide_eq_true rfl⟩)
(.accept ⟨968, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1043, of_decide_eq_true rfl⟩)
(.accept ⟨1047, of_decide_eq_true rfl⟩))))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1558, of_decide_eq_true rfl⟩)
(.reject ⟨177, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1566, of_decide_eq_true rfl⟩)
(.accept ⟨1570, of_decide_eq_true rfl⟩)))
(.reject ⟨674, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨458, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨177, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨970, of_decide_eq_true rfl⟩)
(.accept ⟨1049, of_decide_eq_true rfl⟩))
(.reject ⟨464, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨190, of_decide_eq_true rfl⟩)
(.accept ⟨198, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨428, of_decide_eq_true rfl⟩)
(.accept ⟨436, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨191, of_decide_eq_true rfl⟩)
(.accept ⟨199, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨429, of_decide_eq_true rfl⟩)
(.accept ⟨437, of_decide_eq_true rfl⟩)))))
(.reject ⟨457, of_decide_eq_true rfl⟩))
(.reject ⟨49, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨30, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨222, of_decide_eq_true rfl⟩)
(.accept ⟨460, of_decide_eq_true rfl⟩))
(.reject ⟨458, of_decide_eq_true rfl⟩))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.accept ⟨230, of_decide_eq_true rfl⟩)
(.accept ⟨236, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.accept ⟨468, of_decide_eq_true rfl⟩)
(.accept ⟨474, of_decide_eq_true rfl⟩))))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨223, of_decide_eq_true rfl⟩)
(.accept ⟨461, of_decide_eq_true rfl⟩))
(.reject ⟨458, of_decide_eq_true rfl⟩))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.accept ⟨231, of_decide_eq_true rfl⟩)
(.accept ⟨237, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.accept ⟨469, of_decide_eq_true rfl⟩)
(.accept ⟨475, of_decide_eq_true rfl⟩))))))))
(.reject ⟨672, of_decide_eq_true rfl⟩))
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨9, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨12, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨30, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨1258, of_decide_eq_true rfl⟩)
(.accept ⟨1278, of_decide_eq_true rfl⟩))
(.reject ⟨458, of_decide_eq_true rfl⟩))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.accept ⟨1262, of_decide_eq_true rfl⟩)
(.accept ⟨1266, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.accept ⟨1282, of_decide_eq_true rfl⟩)
(.accept ⟨1286, of_decide_eq_true rfl⟩))))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨1259, of_decide_eq_true rfl⟩)
(.accept ⟨1279, of_decide_eq_true rfl⟩))
(.reject ⟨458, of_decide_eq_true rfl⟩))
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.accept ⟨1263, of_decide_eq_true rfl⟩)
(.accept ⟨1267, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.accept ⟨1283, of_decide_eq_true rfl⟩)
(.accept ⟨1287, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨732, of_decide_eq_true rfl⟩))
(.reject ⟨51, of_decide_eq_true rfl⟩))
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨629, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨50, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨158, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨30, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.accept ⟨1073, of_decide_eq_true rfl⟩)
(.reject ⟨458, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.accept ⟨1077, of_decide_eq_true rfl⟩)
(.accept ⟨1079, of_decide_eq_true rfl⟩)))
(.reject ⟨672, of_decide_eq_true rfl⟩))
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨12, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1576, of_decide_eq_true rfl⟩)
(.accept ⟨1578, of_decide_eq_true rfl⟩))
(.reject ⟨456, of_decide_eq_true rfl⟩)))))))))))))))))))))))))
(.reject ⟨423, of_decide_eq_true rfl⟩))))
(.reject ⟨176, of_decide_eq_true rfl⟩))))))
(.reject ⟨140, of_decide_eq_true rfl⟩))))
(.reject ⟨57, of_decide_eq_true rfl⟩)))
(.reject ⟨157, of_decide_eq_true rfl⟩)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked170 : Certificate.checkMask projection candidates clauses 546368598144829113368066002107176348492496896 92842088115069289018849516239257111774888008 cert170 = true := by
  decide +kernel
/-- The coverage subtree at node 160; `checked160` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert160 : Certificate 149 1897 969 := .split ⟨38, of_decide_eq_true rfl⟩ cert161 cert170
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked160 : Certificate.checkMask projection candidates clauses 546368598144829113368066002107176073614589952 92842088115069289018849516239257111774888008 cert160 = true := by
  exact Certificate.checkMask_split projection candidates clauses 546368598144829113368066002107176073614589952 92842088115069289018849516239257111774888008 546368598144829113368066002107176348492496896 92842088115069289018849516239257386652794952 ⟨38, of_decide_eq_true rfl⟩ cert161 cert170 (by decide +kernel) checked161 checked170
/-- The coverage subtree at node 171; `checked171` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert171 : Certificate 149 1897 969 := (.reject ⟨20, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked171 : Certificate.checkMask projection candidates clauses 546368598144829113368066002107176073614590016 92842088115069289018849516239257111774887944 cert171 = true := by
  decide +kernel
/-- The coverage subtree at node 159; `checked159` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert159 : Certificate 149 1897 969 := .split ⟨6, of_decide_eq_true rfl⟩ cert160 cert171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked159 : Certificate.checkMask projection candidates clauses 546368598144829113368066002107176073614589952 92842088115069289018849516239257111774887944 cert159 = true := by
  exact Certificate.checkMask_split projection candidates clauses 546368598144829113368066002107176073614589952 92842088115069289018849516239257111774887944 546368598144829113368066002107176073614590016 92842088115069289018849516239257111774888008 ⟨6, of_decide_eq_true rfl⟩ cert160 cert171 (by decide +kernel) checked160 checked171
/-- The coverage subtree at node 172; `checked172` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert172 : Certificate 149 1897 969 := (.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨306, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨9, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨11, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨12, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨29, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨30, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨308, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨159, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨167, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨58, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨168, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨169, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨170, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨309, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.reject ⟨303, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨304, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨310, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨311, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨315, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨316, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨299, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨318, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨319, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨349, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨356, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨458, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨565, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨578, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨579, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨629, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.accept ⟨1579, of_decide_eq_true rfl⟩))
(.reject ⟨726, of_decide_eq_true rfl⟩))
(.reject ⟨631, of_decide_eq_true rfl⟩)))))
(.reject ⟨340, of_decide_eq_true rfl⟩))))))))
(.reject ⟨423, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨48, of_decide_eq_true rfl⟩))
(.reject ⟨314, of_decide_eq_true rfl⟩))
(.reject ⟨312, of_decide_eq_true rfl⟩)))))))
(.reject ⟨176, of_decide_eq_true rfl⟩))))))
(.reject ⟨140, of_decide_eq_true rfl⟩))))
(.reject ⟨57, of_decide_eq_true rfl⟩))))
(.reject ⟨157, of_decide_eq_true rfl⟩))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked172 : Certificate.checkMask projection candidates clauses 546368598144829113368066002179233667652517888 92842088115069289018849516167199517736960008 cert172 = true := by
  decide +kernel
/-- The coverage subtree at node 158; `checked158` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert158 : Certificate 149 1897 969 := .split ⟨56, of_decide_eq_true rfl⟩ cert159 cert172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked158 : Certificate.checkMask projection candidates clauses 546368598144829113368066002107176073614589952 92842088115069289018849516167199517736960008 cert158 = true := by
  exact Certificate.checkMask_split projection candidates clauses 546368598144829113368066002107176073614589952 92842088115069289018849516167199517736960008 546368598144829113368066002179233667652517888 92842088115069289018849516239257111774887944 ⟨56, of_decide_eq_true rfl⟩ cert159 cert172 (by decide +kernel) checked159 checked172
/-- The coverage subtree at node 173; `checked173` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert173 : Certificate 149 1897 969 := (.reject ⟨398, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked173 : Certificate.checkMask projection candidates clauses 546368598144829113369274927926790702789296128 92842088115069289017640590347584888562253832 cert173 = true := by
  decide +kernel
/-- The coverage subtree at node 157; `checked157` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert157 : Certificate 149 1897 969 := .split ⟨80, of_decide_eq_true rfl⟩ cert158 cert173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked157 : Certificate.checkMask projection candidates clauses 546368598144829113368066002107176073614589952 92842088115069289017640590347584888562253832 cert157 = true := by
  exact Certificate.checkMask_split projection candidates clauses 546368598144829113368066002107176073614589952 92842088115069289017640590347584888562253832 546368598144829113369274927926790702789296128 92842088115069289018849516167199517736960008 ⟨80, of_decide_eq_true rfl⟩ cert158 cert173 (by decide +kernel) checked158 checked173
/-- The coverage subtree at node 174; `checked174` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert174 : Certificate 149 1897 969 := (.reject ⟨724, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked174 : Certificate.checkMask projection candidates clauses 547065496432283195341238993303196334911651840 92145189827615207044467599151564627265191944 cert174 = true := by
  decide +kernel
/-- The coverage subtree at node 156; `checked156` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert156 : Certificate 149 1897 969 := .split ⟨139, of_decide_eq_true rfl⟩ cert157 cert174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked156 : Certificate.checkMask projection candidates clauses 546368598144829113368066002107176073614589952 92145189827615207044467599151564627265191944 cert156 = true := by
  exact Certificate.checkMask_split projection candidates clauses 546368598144829113368066002107176073614589952 92145189827615207044467599151564627265191944 547065496432283195341238993303196334911651840 92842088115069289017640590347584888562253832 ⟨139, of_decide_eq_true rfl⟩ cert157 cert174 (by decide +kernel) checked157 checked174
/-- The coverage subtree at node 175; `checked175` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert175 : Certificate 149 1897 969 := (.reject ⟨599, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked175 : Certificate.checkMask projection candidates clauses 546368598227905863104623244163664014882111488 92145189744538457307910357095076685997670408 cert175 = true := by
  decide +kernel
/-- The coverage subtree at node 155; `checked155` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert155 : Certificate 149 1897 969 := .split ⟨116, of_decide_eq_true rfl⟩ cert156 cert175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked155 : Certificate.checkMask projection candidates clauses 546368598144829113368066002107176073614589952 92145189744538457307910357095076685997670408 cert155 = true := by
  exact Certificate.checkMask_split projection candidates clauses 546368598144829113368066002107176073614589952 92145189744538457307910357095076685997670408 546368598227905863104623244163664014882111488 92145189827615207044467599151564627265191944 ⟨116, of_decide_eq_true rfl⟩ cert156 cert175 (by decide +kernel) checked156 checked175
/-- The coverage subtree at node 176; `checked176` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert176 : Certificate 149 1897 969 := (.reject ⟨524, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked176 : Certificate.checkMask projection candidates clauses 546368598144831648669266458565979067021000704 92145189744535922006709900636273692591259656 cert176 = true := by
  decide +kernel
/-- The coverage subtree at node 154; `checked154` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert154 : Certificate 149 1897 969 := .split ⟨101, of_decide_eq_true rfl⟩ cert155 cert176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked154 : Certificate.checkMask projection candidates clauses 546368598144829113368066002107176073614589952 92145189744535922006709900636273692591259656 cert154 = true := by
  exact Certificate.checkMask_split projection candidates clauses 546368598144829113368066002107176073614589952 92145189744535922006709900636273692591259656 546368598144831648669266458565979067021000704 92145189744538457307910357095076685997670408 ⟨101, of_decide_eq_true rfl⟩ cert155 cert176 (by decide +kernel) checked155 checked176
/-- The coverage subtree at node 177; `checked177` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert177 : Certificate 149 1897 969 := (.reject ⟨705, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked177 : Certificate.checkMask projection candidates clauses 546412154287794993491389314056927339945656320 92101633601570041883386588686522426260193288 cert177 = true := by
  decide +kernel
/-- The coverage subtree at node 153; `checked153` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert153 : Certificate 149 1897 969 := .split ⟨135, of_decide_eq_true rfl⟩ cert154 cert177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked153 : Certificate.checkMask projection candidates clauses 546368598144829113368066002107176073614589952 92101633601570041883386588686522426260193288 cert153 = true := by
  exact Certificate.checkMask_split projection candidates clauses 546368598144829113368066002107176073614589952 92101633601570041883386588686522426260193288 546412154287794993491389314056927339945656320 92145189744535922006709900636273692591259656 ⟨135, of_decide_eq_true rfl⟩ cert154 cert177 (by decide +kernel) checked154 checked177
/-- The coverage subtree at node 178; `checked178` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert178 : Certificate 149 1897 969 := (.reject ⟨703, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked178 : Certificate.checkMask projection candidates clauses 546390376216312053429727658082051706780123136 92079855530087101821724932711646793094660104 cert178 = true := by
  decide +kernel
/-- The coverage subtree at node 152; `checked152` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert152 : Certificate 149 1897 969 := .split ⟨134, of_decide_eq_true rfl⟩ cert153 cert178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked152 : Certificate.checkMask projection candidates clauses 546368598144829113368066002107176073614589952 92079855530087101821724932711646793094660104 cert152 = true := by
  exact Certificate.checkMask_split projection candidates clauses 546368598144829113368066002107176073614589952 92079855530087101821724932711646793094660104 546390376216312053429727658082051706780123136 92101633601570041883386588686522426260193288 ⟨134, of_decide_eq_true rfl⟩ cert153 cert178 (by decide +kernel) checked153 checked178
/-- The coverage subtree at node 179; `checked179` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert179 : Certificate 149 1897 969 := (.reject ⟨520, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked179 : Certificate.checkMask projection candidates clauses 546368598144829747193366116221876821966192640 92079855530086467996424818596946044743057416 cert179 = true := by
  decide +kernel
/-- The coverage subtree at node 151; `checked151` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert151 : Certificate 149 1897 969 := .split ⟨99, of_decide_eq_true rfl⟩ cert152 cert179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked151 : Certificate.checkMask projection candidates clauses 546368598144829113368066002107176073614589952 92079855530086467996424818596946044743057416 cert151 = true := by
  exact Certificate.checkMask_split projection candidates clauses 546368598144829113368066002107176073614589952 92079855530086467996424818596946044743057416 546368598144829747193366116221876821966192640 92079855530087101821724932711646793094660104 ⟨99, of_decide_eq_true rfl⟩ cert152 cert179 (by decide +kernel) checked152 checked179
/-- The coverage subtree at node 180; `checked180` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert180 : Certificate 149 1897 969 := (.reject ⟨525, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked180 : Certificate.checkMask projection candidates clauses 546368598144834183970466915024782060427411456 92079855530081397394023905679340057930235912 cert180 = true := by
  decide +kernel
/-- The coverage subtree at node 150; `checked150` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert150 : Certificate 149 1897 969 := .split ⟨102, of_decide_eq_true rfl⟩ cert151 cert180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked150 : Certificate.checkMask projection candidates clauses 546368598144829113368066002107176073614589952 92079855530081397394023905679340057930235912 cert150 = true := by
  exact Certificate.checkMask_split projection candidates clauses 546368598144829113368066002107176073614589952 92079855530081397394023905679340057930235912 546368598144834183970466915024782060427411456 92079855530086467996424818596946044743057416 ⟨102, of_decide_eq_true rfl⟩ cert151 cert180 (by decide +kernel) checked151 checked180
/-- The coverage subtree at node 181; `checked181` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert181 : Certificate 149 1897 969 := (.reject ⟨334, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked181 : Certificate.checkMask projection candidates clauses 546368598144829113368066011330548110469365760 92079855530081397394023896455968021075460104 cert181 = true := by
  decide +kernel
/-- The coverage subtree at node 149; `checked149` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert149 : Certificate 149 1897 969 := .split ⟨63, of_decide_eq_true rfl⟩ cert150 cert181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked149 : Certificate.checkMask projection candidates clauses 546368598144829113368066002107176073614589952 92079855530081397394023896455968021075460104 cert149 = true := by
  exact Certificate.checkMask_split projection candidates clauses 546368598144829113368066002107176073614589952 92079855530081397394023896455968021075460104 546368598144829113368066011330548110469365760 92079855530081397394023905679340057930235912 ⟨63, of_decide_eq_true rfl⟩ cert150 cert181 (by decide +kernel) checked150 checked181
/-- The coverage subtree at node 182; `checked182` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert182 : Certificate 149 1897 969 := (.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨685, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨686, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨687, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1600, of_decide_eq_true rfl⟩)
(.accept ⟨1610, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1680, of_decide_eq_true rfl⟩)
(.accept ⟨1690, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨480, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1602, of_decide_eq_true rfl⟩)
(.accept ⟨1612, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1682, of_decide_eq_true rfl⟩)
(.accept ⟨1692, of_decide_eq_true rfl⟩))))
(.reject ⟨594, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))
(.reject ⟨327, of_decide_eq_true rfl⟩))))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1700, of_decide_eq_true rfl⟩)
(.accept ⟨1710, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1720, of_decide_eq_true rfl⟩)
(.accept ⟨1730, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨480, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1702, of_decide_eq_true rfl⟩)
(.accept ⟨1712, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1722, of_decide_eq_true rfl⟩)
(.accept ⟨1732, of_decide_eq_true rfl⟩))))
(.reject ⟨594, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))
(.reject ⟨327, of_decide_eq_true rfl⟩))))))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1601, of_decide_eq_true rfl⟩)
(.accept ⟨1611, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1681, of_decide_eq_true rfl⟩)
(.accept ⟨1691, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨480, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1603, of_decide_eq_true rfl⟩)
(.accept ⟨1613, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1683, of_decide_eq_true rfl⟩)
(.accept ⟨1693, of_decide_eq_true rfl⟩))))
(.reject ⟨594, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))
(.reject ⟨327, of_decide_eq_true rfl⟩))))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1701, of_decide_eq_true rfl⟩)
(.accept ⟨1711, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1721, of_decide_eq_true rfl⟩)
(.accept ⟨1731, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨480, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1703, of_decide_eq_true rfl⟩)
(.accept ⟨1713, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1723, of_decide_eq_true rfl⟩)
(.accept ⟨1733, of_decide_eq_true rfl⟩))))
(.reject ⟨594, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))
(.reject ⟨327, of_decide_eq_true rfl⟩))))))))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨458, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨459, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨78, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.accept ⟨1740, of_decide_eq_true rfl⟩)
(.accept ⟨1741, of_decide_eq_true rfl⟩))
(.reject ⟨465, of_decide_eq_true rfl⟩)))))))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.reject ⟨399, of_decide_eq_true rfl⟩))
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1764, of_decide_eq_true rfl⟩)
(.accept ⟨1774, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1804, of_decide_eq_true rfl⟩)
(.accept ⟨1814, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨480, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1766, of_decide_eq_true rfl⟩)
(.accept ⟨1776, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1806, of_decide_eq_true rfl⟩)
(.accept ⟨1816, of_decide_eq_true rfl⟩))))
(.reject ⟨594, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))
(.reject ⟨327, of_decide_eq_true rfl⟩))))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨397, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨398, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.accept ⟨1848, of_decide_eq_true rfl⟩)
(.accept ⟨1856, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩)))))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1765, of_decide_eq_true rfl⟩)
(.accept ⟨1775, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1805, of_decide_eq_true rfl⟩)
(.accept ⟨1815, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨480, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1767, of_decide_eq_true rfl⟩)
(.accept ⟨1777, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1807, of_decide_eq_true rfl⟩)
(.accept ⟨1817, of_decide_eq_true rfl⟩))))
(.reject ⟨594, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))
(.reject ⟨327, of_decide_eq_true rfl⟩))))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨397, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨398, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.accept ⟨1849, of_decide_eq_true rfl⟩)
(.accept ⟨1857, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩)))))))
(.reject ⟨731, of_decide_eq_true rfl⟩))
(.reject ⟨459, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨732, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.accept ⟨1834, of_decide_eq_true rfl⟩)
(.accept ⟨1839, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨480, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.accept ⟨1835, of_decide_eq_true rfl⟩)
(.accept ⟨1840, of_decide_eq_true rfl⟩)))
(.reject ⟨594, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))
(.reject ⟨327, of_decide_eq_true rfl⟩)))))
(.reject ⟨458, of_decide_eq_true rfl⟩))
(.reject ⟨397, of_decide_eq_true rfl⟩))
(.reject ⟨692, of_decide_eq_true rfl⟩)))))))
(.reject ⟨190, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨573, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨574, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨349, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨575, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨356, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨357, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨578, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨579, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨582, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨592, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨480, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1604, of_decide_eq_true rfl⟩)
(.accept ⟨1614, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1684, of_decide_eq_true rfl⟩)
(.accept ⟨1694, of_decide_eq_true rfl⟩)))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1605, of_decide_eq_true rfl⟩)
(.accept ⟨1615, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1685, of_decide_eq_true rfl⟩)
(.accept ⟨1695, of_decide_eq_true rfl⟩)))))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1768, of_decide_eq_true rfl⟩)
(.accept ⟨1778, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1808, of_decide_eq_true rfl⟩)
(.accept ⟨1818, of_decide_eq_true rfl⟩)))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1769, of_decide_eq_true rfl⟩)
(.accept ⟨1779, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1809, of_decide_eq_true rfl⟩)
(.accept ⟨1819, of_decide_eq_true rfl⟩)))))
(.reject ⟨731, of_decide_eq_true rfl⟩)))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1704, of_decide_eq_true rfl⟩)
(.accept ⟨1714, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1724, of_decide_eq_true rfl⟩)
(.accept ⟨1734, of_decide_eq_true rfl⟩)))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1705, of_decide_eq_true rfl⟩)
(.accept ⟨1715, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1725, of_decide_eq_true rfl⟩)
(.accept ⟨1735, of_decide_eq_true rfl⟩)))))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨732, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.accept ⟨1836, of_decide_eq_true rfl⟩)
(.accept ⟨1841, of_decide_eq_true rfl⟩)))
(.reject ⟨692, of_decide_eq_true rfl⟩))))))))
(.reject ⟨594, of_decide_eq_true rfl⟩))))))))
(.reject ⟨142, of_decide_eq_true rfl⟩))))))
(.reject ⟨398, of_decide_eq_true rfl⟩))))
(.reject ⟨327, of_decide_eq_true rfl⟩))))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨567, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩)))
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨167, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨58, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨168, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨169, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨170, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨180, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨349, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨356, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1606, of_decide_eq_true rfl⟩)
(.accept ⟨1616, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1686, of_decide_eq_true rfl⟩)
(.accept ⟨1696, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1607, of_decide_eq_true rfl⟩)
(.accept ⟨1617, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1687, of_decide_eq_true rfl⟩)
(.accept ⟨1697, of_decide_eq_true rfl⟩)))
(.reject ⟨726, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨631, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.reject ⟨48, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨329, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨34, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.reject ⟨399, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1770, of_decide_eq_true rfl⟩)
(.accept ⟨1780, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1810, of_decide_eq_true rfl⟩)
(.accept ⟨1820, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨397, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨398, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.accept ⟨1850, of_decide_eq_true rfl⟩)
(.accept ⟨1858, of_decide_eq_true rfl⟩)))))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1771, of_decide_eq_true rfl⟩)
(.accept ⟨1781, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1811, of_decide_eq_true rfl⟩)
(.accept ⟨1821, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨397, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨398, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.accept ⟨1851, of_decide_eq_true rfl⟩)
(.accept ⟨1859, of_decide_eq_true rfl⟩)))))
(.reject ⟨726, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨631, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.reject ⟨48, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨329, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨34, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))))
(.reject ⟨731, of_decide_eq_true rfl⟩)))
(.reject ⟨165, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨573, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨578, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨579, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1608, of_decide_eq_true rfl⟩)
(.accept ⟨1618, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1688, of_decide_eq_true rfl⟩)
(.accept ⟨1698, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1609, of_decide_eq_true rfl⟩)
(.accept ⟨1619, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1689, of_decide_eq_true rfl⟩)
(.accept ⟨1699, of_decide_eq_true rfl⟩)))
(.reject ⟨726, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨631, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.reject ⟨48, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨329, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨34, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1772, of_decide_eq_true rfl⟩)
(.accept ⟨1782, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1812, of_decide_eq_true rfl⟩)
(.accept ⟨1822, of_decide_eq_true rfl⟩)))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1773, of_decide_eq_true rfl⟩)
(.accept ⟨1783, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1813, of_decide_eq_true rfl⟩)
(.accept ⟨1823, of_decide_eq_true rfl⟩)))
(.reject ⟨726, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨631, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.reject ⟨48, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨329, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨34, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))))
(.reject ⟨731, of_decide_eq_true rfl⟩)))))
(.reject ⟨398, of_decide_eq_true rfl⟩))))
(.reject ⟨327, of_decide_eq_true rfl⟩)))))
(.reject ⟨459, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1706, of_decide_eq_true rfl⟩)
(.accept ⟨1716, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1726, of_decide_eq_true rfl⟩)
(.accept ⟨1736, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨458, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨459, of_decide_eq_true rfl⟩)
(.accept ⟨1742, of_decide_eq_true rfl⟩))))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1707, of_decide_eq_true rfl⟩)
(.accept ⟨1717, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1727, of_decide_eq_true rfl⟩)
(.accept ⟨1737, of_decide_eq_true rfl⟩)))
(.reject ⟨726, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨631, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.reject ⟨48, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨329, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨34, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩))))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.reject ⟨399, of_decide_eq_true rfl⟩))
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨732, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.accept ⟨1837, of_decide_eq_true rfl⟩)
(.accept ⟨1842, of_decide_eq_true rfl⟩)))
(.reject ⟨726, of_decide_eq_true rfl⟩))
(.reject ⟨397, of_decide_eq_true rfl⟩))
(.reject ⟨692, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨631, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.reject ⟨48, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨329, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨34, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))
(.reject ⟨165, of_decide_eq_true rfl⟩))
(.reject ⟨161, of_decide_eq_true rfl⟩))
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨573, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨578, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨579, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1708, of_decide_eq_true rfl⟩)
(.accept ⟨1718, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1728, of_decide_eq_true rfl⟩)
(.accept ⟨1738, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨458, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨459, of_decide_eq_true rfl⟩)
(.accept ⟨1743, of_decide_eq_true rfl⟩))))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1709, of_decide_eq_true rfl⟩)
(.accept ⟨1719, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1729, of_decide_eq_true rfl⟩)
(.accept ⟨1739, of_decide_eq_true rfl⟩)))
(.reject ⟨726, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨631, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.reject ⟨48, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨329, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨34, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩))))
(.reject ⟨629, of_decide_eq_true rfl⟩))
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨31, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨732, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.accept ⟨1838, of_decide_eq_true rfl⟩)
(.accept ⟨1843, of_decide_eq_true rfl⟩)))
(.reject ⟨726, of_decide_eq_true rfl⟩))
(.reject ⟨692, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨631, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.reject ⟨48, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨329, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨34, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))))
(.reject ⟨398, of_decide_eq_true rfl⟩))))
(.reject ⟨327, of_decide_eq_true rfl⟩)))))))
(.reject ⟨620, of_decide_eq_true rfl⟩))
(.reject ⟨146, of_decide_eq_true rfl⟩))
(.reject ⟨707, of_decide_eq_true rfl⟩))
(.reject ⟨706, of_decide_eq_true rfl⟩))
(.reject ⟨598, of_decide_eq_true rfl⟩)))
(.reject ⟨423, of_decide_eq_true rfl⟩)))))
(.reject ⟨176, of_decide_eq_true rfl⟩))))))
(.reject ⟨140, of_decide_eq_true rfl⟩))))
(.reject ⟨57, of_decide_eq_true rfl⟩)))
(.reject ⟨157, of_decide_eq_true rfl⟩))))
(.reject ⟨718, of_decide_eq_true rfl⟩))
(.reject ⟨674, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.reject ⟨672, of_decide_eq_true rfl⟩)))
(.reject ⟨518, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨336, of_decide_eq_true rfl⟩))
(.reject ⟨16, of_decide_eq_true rfl⟩))
(.reject ⟨109, of_decide_eq_true rfl⟩))
(.reject ⟨478, of_decide_eq_true rfl⟩))))
(.reject ⟨495, of_decide_eq_true rfl⟩))
(.reject ⟨306, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨14, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked182 : Certificate.checkMask projection candidates clauses 546369278709562955244992928856390937151012864 92079174965347555517096969706753157539037192 cert182 = true := by
  decide +kernel
/-- The coverage subtree at node 148; `checked148` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert148 : Certificate 149 1897 969 := .split ⟨129, of_decide_eq_true rfl⟩ cert149 cert182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked148 : Certificate.checkMask projection candidates clauses 546368598144829113368066002107176073614589952 92079174965347555517096969706753157539037192 cert148 = true := by
  exact Certificate.checkMask_split projection candidates clauses 546368598144829113368066002107176073614589952 92079174965347555517096969706753157539037192 546369278709562955244992928856390937151012864 92079855530081397394023896455968021075460104 ⟨129, of_decide_eq_true rfl⟩ cert149 cert182 (by decide +kernel) checked149 checked182
/-- The coverage subtree at node 146; `checked146` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert146 : Certificate 149 1897 969 := .split ⟨148, of_decide_eq_true rfl⟩ cert147 cert148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked146 : Certificate.checkMask projection candidates clauses 189556674968339143103494509744802289518903296 92079174965347555517096969706753157539037192 cert146 = true := by
  exact Certificate.checkMask_split projection candidates clauses 189556674968339143103494509744802289518903296 92079174965347555517096969706753157539037192 546368598144829113368066002107176073614589952 448891098141837525781668462069126941634723848 ⟨148, of_decide_eq_true rfl⟩ cert147 cert148 (by decide +kernel) checked147 checked148
/-- The coverage subtree at node 144; `checked144` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert144 : Certificate 149 1897 969 := .split ⟨67, of_decide_eq_true rfl⟩ cert145 cert146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked144 : Certificate.checkMask projection candidates clauses 189556674968339143103494362170849699842490368 92079174965347555517096969706753157539037192 cert144 = true := by
  exact Certificate.checkMask_split projection candidates clauses 189556674968339143103494362170849699842490368 92079174965347555517096969706753157539037192 189556674968339143103494509744802289518903296 92079174965347555517097117280705747215450120 ⟨67, of_decide_eq_true rfl⟩ cert145 cert146 (by decide +kernel) checked145 checked146
/-- The coverage subtree at node 142; `checked142` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert142 : Certificate 149 1897 969 := .split ⟨147, of_decide_eq_true rfl⟩ cert143 cert144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked142 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807794647040 92079174965347555517096969706753157539037192 cert142 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713380094157971208615989662807794647040 92079174965347555517096969706753157539037192 189556674968339143103494362170849699842490368 270485136553592540649382715887940049586880520 ⟨147, of_decide_eq_true rfl⟩ cert143 cert144 (by decide +kernel) checked143 checked144
/-- The coverage subtree at node 183; `checked183` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert183 : Certificate 149 1897 969 := (.reject ⟨736, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked183 : Certificate.checkMask projection candidates clauses 100353694174216650537351489080256253818568704 2876194171225062950954096616159711515115528 cert183 = true := by
  decide +kernel
/-- The coverage subtree at node 141; `checked141` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert141 : Certificate 149 1897 969 := .split ⟨146, of_decide_eq_true rfl⟩ cert142 cert183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked141 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807794647040 2876194171225062950954096616159711515115528 cert141 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713380094157971208615989662807794647040 2876194171225062950954096616159711515115528 100353694174216650537351489080256253818568704 92079174965347555517096969706753157539037192 ⟨146, of_decide_eq_true rfl⟩ cert142 cert183 (by decide +kernel) checked142 checked183
/-- The coverage subtree at node 184; `checked184` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert184 : Certificate 149 1897 969 := (.reject ⟨338, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked184 : Certificate.checkMask projection candidates clauses 11150713380094157971208652883150955213750272 2876194171225062950954059722671564096012296 cert184 = true := by
  decide +kernel
/-- The coverage subtree at node 140; `checked140` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert140 : Certificate 149 1897 969 := .split ⟨65, of_decide_eq_true rfl⟩ cert141 cert184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked140 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807794647040 2876194171225062950954059722671564096012296 cert140 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713380094157971208615989662807794647040 2876194171225062950954059722671564096012296 11150713380094157971208652883150955213750272 2876194171225062950954096616159711515115528 ⟨65, of_decide_eq_true rfl⟩ cert141 cert184 (by decide +kernel) checked141 checked184
/-- The coverage subtree at node 185; `checked185` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert185 : Certificate 149 1897 969 := (.reject ⟨727, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked185 : Certificate.checkMask projection candidates clauses 13938306529910485863900580773743852982894592 88601021408735058262094938590518907764744 cert185 = true := by
  decide +kernel
/-- The coverage subtree at node 139; `checked139` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert139 : Certificate 149 1897 969 := .split ⟨141, of_decide_eq_true rfl⟩ cert140 cert185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked139 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807794647040 88601021408735058262094938590518907764744 cert139 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713380094157971208615989662807794647040 88601021408735058262094938590518907764744 13938306529910485863900580773743852982894592 2876194171225062950954059722671564096012296 ⟨141, of_decide_eq_true rfl⟩ cert140 cert185 (by decide +kernel) checked140 checked185
/-- The coverage subtree at node 186; `checked186` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert186 : Certificate 149 1897 969 := (.reject ⟨709, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked186 : Certificate.checkMask projection candidates clauses 11237825666025918217855239889165340456779776 1488735476974811615471039087986245632008 cert186 = true := by
  decide +kernel
/-- The coverage subtree at node 138; `checked138` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert138 : Certificate 149 1897 969 := .split ⟨136, of_decide_eq_true rfl⟩ cert139 cert186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked138 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807794647040 1488735476974811615471039087986245632008 cert138 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713380094157971208615989662807794647040 1488735476974811615471039087986245632008 11237825666025918217855239889165340456779776 88601021408735058262094938590518907764744 ⟨136, of_decide_eq_true rfl⟩ cert139 cert186 (by decide +kernel) checked139 checked186
/-- The coverage subtree at node 187; `checked187` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert187 : Certificate 149 1897 969 := (.reject ⟨675, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked187 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807794647048 1488735476974811615471039087986245632000 cert187 = true := by
  decide +kernel
/-- The coverage subtree at node 137; `checked137` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert137 : Certificate 149 1897 969 := .split ⟨3, of_decide_eq_true rfl⟩ cert138 cert187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked137 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807794647040 1488735476974811615471039087986245632000 cert137 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713380094157971208615989662807794647040 1488735476974811615471039087986245632000 11150713380094157971208615989662807794647048 1488735476974811615471039087986245632008 ⟨3, of_decide_eq_true rfl⟩ cert138 cert187 (by decide +kernel) checked138 checked187
/-- The coverage subtree at node 188; `checked188` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert188 : Certificate 149 1897 969 := (.reject ⟨392, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked188 : Certificate.checkMask projection candidates clauses 11150713380094157971813078899470122382000128 1488735476974811011008129280671658278912 cert188 = true := by
  decide +kernel
/-- The coverage subtree at node 136; `checked136` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert136 : Certificate 149 1897 969 := .split ⟨79, of_decide_eq_true rfl⟩ cert137 cert188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked136 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807794647040 1488735476974811011008129280671658278912 cert136 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713380094157971208615989662807794647040 1488735476974811011008129280671658278912 11150713380094157971813078899470122382000128 1488735476974811615471039087986245632000 ⟨79, of_decide_eq_true rfl⟩ cert137 cert188 (by decide +kernel) checked137 checked188
/-- The coverage subtree at node 189; `checked189` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert189 : Certificate 149 1897 969 := (.reject ⟨654, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked189 : Certificate.checkMask projection candidates clauses 11150798450685888205824481833314665736699904 1403664885244576395142285628813716226048 cert189 = true := by
  decide +kernel
/-- The coverage subtree at node 135; `checked135` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert135 : Certificate 149 1897 969 := .split ⟨126, of_decide_eq_true rfl⟩ cert136 cert189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked135 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807794647040 1403664885244576395142285628813716226048 cert135 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713380094157971208615989662807794647040 1403664885244576395142285628813716226048 11150798450685888205824481833314665736699904 1488735476974811011008129280671658278912 ⟨126, of_decide_eq_true rfl⟩ cert136 cert189 (by decide +kernel) checked136 checked189
/-- The coverage subtree at node 190; `checked190` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert190 : Certificate 149 1897 969 := (.reject ⟨640, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked190 : Certificate.checkMask projection candidates clauses 11150755915390023088516548911488736765673472 1361129589379459087209363802884745199616 cert190 = true := by
  decide +kernel
/-- The coverage subtree at node 134; `checked134` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert134 : Certificate 149 1897 969 := .split ⟨125, of_decide_eq_true rfl⟩ cert135 cert190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked134 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807794647040 1361129589379459087209363802884745199616 cert134 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713380094157971208615989662807794647040 1361129589379459087209363802884745199616 11150755915390023088516548911488736765673472 1403664885244576395142285628813716226048 ⟨125, of_decide_eq_true rfl⟩ cert135 cert190 (by decide +kernel) checked135 checked190
/-- The coverage subtree at node 191; `checked191` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert191 : Certificate 149 1897 969 := (.reject ⟨547, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked191 : Certificate.checkMask projection candidates clauses 11150713380175287609623222671358596799791104 1361129508249820672602682107095740055552 cert191 = true := by
  decide +kernel
/-- The coverage subtree at node 133; `checked133` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert133 : Certificate 149 1897 969 := .split ⟨106, of_decide_eq_true rfl⟩ cert134 cert191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked133 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807794647040 1361129508249820672602682107095740055552 cert133 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713380094157971208615989662807794647040 1361129508249820672602682107095740055552 11150713380175287609623222671358596799791104 1361129589379459087209363802884745199616 ⟨106, of_decide_eq_true rfl⟩ cert134 cert191 (by decide +kernel) checked134 checked191
/-- The coverage subtree at node 192; `checked192` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert192 : Certificate 149 1897 969 := (.reject ⟨114, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked192 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807861755904 1361129508249820672602682107095672946688 cert192 = true := by
  decide +kernel
/-- The coverage subtree at node 132; `checked132` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert132 : Certificate 149 1897 969 := .split ⟨26, of_decide_eq_true rfl⟩ cert133 cert192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked132 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807794647040 1361129508249820672602682107095672946688 cert132 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713380094157971208615989662807794647040 1361129508249820672602682107095672946688 11150713380094157971208615989662807861755904 1361129508249820672602682107095740055552 ⟨26, of_decide_eq_true rfl⟩ cert133 cert192 (by decide +kernel) checked133 checked192
/-- The coverage subtree at node 193; `checked193` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert193 : Certificate 149 1897 969 := (.reject ⟨532, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked193 : Certificate.checkMask projection candidates clauses 11150713380134722790415919330510702297219072 1361129467685001465299341259201170374656 cert193 = true := by
  decide +kernel
/-- The coverage subtree at node 131; `checked131` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert131 : Certificate 149 1897 969 := .split ⟨105, of_decide_eq_true rfl⟩ cert132 cert193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked131 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807794647040 1361129467685001465299341259201170374656 cert131 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713380094157971208615989662807794647040 1361129467685001465299341259201170374656 11150713380134722790415919330510702297219072 1361129508249820672602682107095672946688 ⟨105, of_decide_eq_true rfl⟩ cert132 cert193 (by decide +kernel) checked132 checked193
/-- The coverage subtree at node 194; `checked194` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert194 : Certificate 149 1897 969 := (.reject ⟨103, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked194 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807803035648 1361129467685001465299341259201161986048 cert194 = true := by
  decide +kernel
/-- The coverage subtree at node 130; `checked130` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert130 : Certificate 149 1897 969 := .split ⟨23, of_decide_eq_true rfl⟩ cert131 cert194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked130 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807794647040 1361129467685001465299341259201161986048 cert130 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713380094157971208615989662807794647040 1361129467685001465299341259201161986048 11150713380094157971208615989662807803035648 1361129467685001465299341259201170374656 ⟨23, of_decide_eq_true rfl⟩ cert131 cert194 (by decide +kernel) checked131 checked194
/-- The coverage subtree at node 195; `checked195` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert195 : Certificate 149 1897 969 := (.reject ⟨65, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked195 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989944282771357696 1361129467685001465299340977726185275392 cert195 = true := by
  decide +kernel
/-- The coverage subtree at node 129; `checked129` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert129 : Certificate 149 1897 969 := .split ⟨48, of_decide_eq_true rfl⟩ cert130 cert195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked129 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807794647040 1361129467685001465299340977726185275392 cert129 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713380094157971208615989662807794647040 1361129467685001465299340977726185275392 11150713380094157971208615989944282771357696 1361129467685001465299341259201161986048 ⟨48, of_decide_eq_true rfl⟩ cert130 cert195 (by decide +kernel) checked130 checked195
/-- The coverage subtree at node 196; `checked196` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert196 : Certificate 149 1897 969 := (.reject ⟨419, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked196 : Certificate.checkMask projection candidates clauses 11150713380094157980880022546579841192296448 1361129467684991793892784060692787625984 cert196 = true := by
  decide +kernel
/-- The coverage subtree at node 128; `checked128` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert128 : Certificate 149 1897 969 := .split ⟨83, of_decide_eq_true rfl⟩ cert129 cert196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked128 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807794647040 1361129467684991793892784060692787625984 cert128 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713380094157971208615989662807794647040 1361129467684991793892784060692787625984 11150713380094157980880022546579841192296448 1361129467685001465299340977726185275392 ⟨83, of_decide_eq_true rfl⟩ cert129 cert196 (by decide +kernel) checked129 checked196
/-- The coverage subtree at node 197; `checked197` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert197 : Certificate 149 1897 969 := (.reject ⟨277, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked197 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989803545283002368 1361129467684991793892783919955299270656 cert197 = true := by
  decide +kernel
/-- The coverage subtree at node 127; `checked127` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert127 : Certificate 149 1897 969 := .split ⟨47, of_decide_eq_true rfl⟩ cert128 cert197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked127 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807794647040 1361129467684991793892783919955299270656 cert127 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713380094157971208615989662807794647040 1361129467684991793892783919955299270656 11150713380094157971208615989803545283002368 1361129467684991793892784060692787625984 ⟨47, of_decide_eq_true rfl⟩ cert128 cert197 (by decide +kernel) checked128 checked197
/-- The coverage subtree at node 198; `checked198` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert198 : Certificate 149 1897 969 := (.reject ⟨240, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked198 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989697992166735872 1361129467684991793892783884770927181824 cert198 = true := by
  decide +kernel
/-- The coverage subtree at node 126; `checked126` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert126 : Certificate 149 1897 969 := .split ⟨45, of_decide_eq_true rfl⟩ cert127 cert198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked126 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807794647040 1361129467684991793892783884770927181824 cert126 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713380094157971208615989662807794647040 1361129467684991793892783884770927181824 11150713380094157971208615989697992166735872 1361129467684991793892783919955299270656 ⟨45, of_decide_eq_true rfl⟩ cert127 cert198 (by decide +kernel) checked127 checked198
/-- The coverage subtree at node 199; `checked199` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert199 : Certificate 149 1897 969 := (.reject ⟨106, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked199 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807811424256 1361129467684991793892783884770910404608 cert199 = true := by
  decide +kernel
/-- The coverage subtree at node 125; `checked125` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert125 : Certificate 149 1897 969 := .split ⟨24, of_decide_eq_true rfl⟩ cert126 cert199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked125 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807794647040 1361129467684991793892783884770910404608 cert125 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713380094157971208615989662807794647040 1361129467684991793892783884770910404608 11150713380094157971208615989662807811424256 1361129467684991793892783884770927181824 ⟨24, of_decide_eq_true rfl⟩ cert126 cert199 (by decide +kernel) checked126 checked199
/-- The coverage subtree at node 200; `checked200` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert200 : Certificate 149 1897 969 := (.reject ⟨75, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked200 : Certificate.checkMask projection candidates clauses 11150713380094159209148655275043082693771264 1361129467683753853853498504496011280384 cert200 = true := by
  decide +kernel
/-- The coverage subtree at node 124; `checked124` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert124 : Certificate 149 1897 969 := .split ⟨90, of_decide_eq_true rfl⟩ cert125 cert200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked124 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807794647040 1361129467683753853853498504496011280384 cert124 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713380094157971208615989662807794647040 1361129467683753853853498504496011280384 11150713380094159209148655275043082693771264 1361129467684991793892783884770910404608 ⟨90, of_decide_eq_true rfl⟩ cert125 cert200 (by decide +kernel) checked125 checked200
/-- The coverage subtree at node 201; `checked201` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert201 : Certificate 149 1897 969 := (.reject ⟨270, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked201 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989733176538824704 1361129467683753853853498434127267102720 cert201 = true := by
  decide +kernel
/-- The coverage subtree at node 123; `checked123` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert123 : Certificate 149 1897 969 := .split ⟨46, of_decide_eq_true rfl⟩ cert124 cert201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked123 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807794647040 1361129467683753853853498434127267102720 cert123 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713380094157971208615989662807794647040 1361129467683753853853498434127267102720 11150713380094157971208615989733176538824704 1361129467683753853853498504496011280384 ⟨46, of_decide_eq_true rfl⟩ cert124 cert201 (by decide +kernel) checked124 checked201
/-- The coverage subtree at node 202; `checked202` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert202 : Certificate 149 1897 969 := (.reject ⟨220, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked202 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989667205841158144 1361129467683753853853498429729220591616 cert202 = true := by
  decide +kernel
/-- The coverage subtree at node 122; `checked122` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert122 : Certificate 149 1897 969 := .split ⟨42, of_decide_eq_true rfl⟩ cert123 cert202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked122 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807794647040 1361129467683753853853498429729220591616 cert122 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713380094157971208615989662807794647040 1361129467683753853853498429729220591616 11150713380094157971208615989667205841158144 1361129467683753853853498434127267102720 ⟨42, of_decide_eq_true rfl⟩ cert123 cert202 (by decide +kernel) checked123 checked202
/-- The coverage subtree at node 203; `checked203` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert203 : Certificate 149 1897 969 := (.reject ⟨152, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked203 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662809942130688 1361129467683753853853498429727073107968 cert203 = true := by
  decide +kernel
/-- The coverage subtree at node 121; `checked121` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert121 : Certificate 149 1897 969 := .split ⟨31, of_decide_eq_true rfl⟩ cert122 cert203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked121 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807794647040 1361129467683753853853498429727073107968 cert121 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713380094157971208615989662807794647040 1361129467683753853853498429727073107968 11150713380094157971208615989662809942130688 1361129467683753853853498429729220591616 ⟨31, of_decide_eq_true rfl⟩ cert122 cert203 (by decide +kernel) checked122 checked203
/-- The coverage subtree at node 204; `checked204` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert204 : Certificate 149 1897 969 := (.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨66, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨90, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨91, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨531, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨113, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨338, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨525, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨548, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨685, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨687, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨693, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨397, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨398, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨399, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨694, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨901, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨79, of_decide_eq_true rfl⟩)
(.split ⟨148, of_decide_eq_true rfl⟩
(.reject ⟨949, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨134, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.accept ⟨1887, of_decide_eq_true rfl⟩)
(.accept ⟨1888, of_decide_eq_true rfl⟩))
(.reject ⟨640, of_decide_eq_true rfl⟩))
(.reject ⟨210, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨448, of_decide_eq_true rfl⟩))
(.reject ⟨190, of_decide_eq_true rfl⟩))
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨545, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨75, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨76, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨268, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨271, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨277, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨151, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨86, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨81, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨275, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨443, of_decide_eq_true rfl⟩)
(.accept ⟨1889, of_decide_eq_true rfl⟩)))))
(.reject ⟨140, of_decide_eq_true rfl⟩))))))))
(.reject ⟨111, of_decide_eq_true rfl⟩)))))))
(.reject ⟨710, of_decide_eq_true rfl⟩))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨18, of_decide_eq_true rfl⟩))
(.reject ⟨511, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨396, of_decide_eq_true rfl⟩))
(.reject ⟨294, of_decide_eq_true rfl⟩))
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨737, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨738, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨229, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨739, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨710, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨700, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨702, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨524, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.accept ⟨1890, of_decide_eq_true rfl⟩)
(.accept ⟨1891, of_decide_eq_true rfl⟩))
(.reject ⟨640, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨448, of_decide_eq_true rfl⟩))
(.reject ⟨190, of_decide_eq_true rfl⟩))
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨545, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨75, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨76, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨74, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨268, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨271, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨277, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨151, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨86, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨53, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨81, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨275, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨411, of_decide_eq_true rfl⟩)
(.accept ⟨1892, of_decide_eq_true rfl⟩))))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨293, of_decide_eq_true rfl⟩))
(.reject ⟨297, of_decide_eq_true rfl⟩)))
(.reject ⟨140, of_decide_eq_true rfl⟩)))))))
(.reject ⟨274, of_decide_eq_true rfl⟩)))
(.reject ⟨15, of_decide_eq_true rfl⟩))))))))))))))))))
(.reject ⟨617, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨25, of_decide_eq_true rfl⟩))
(.reject ⟨514, of_decide_eq_true rfl⟩))
(.reject ⟨422, of_decide_eq_true rfl⟩))
(.reject ⟨438, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))
(.reject ⟨434, of_decide_eq_true rfl⟩))
(.reject ⟨329, of_decide_eq_true rfl⟩))
(.reject ⟨144, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨139, of_decide_eq_true rfl⟩))))))
(.reject ⟨720, of_decide_eq_true rfl⟩))
(.reject ⟨674, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.reject ⟨672, of_decide_eq_true rfl⟩))
(.reject ⟨635, of_decide_eq_true rfl⟩))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨379, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨80, of_decide_eq_true rfl⟩)))
(.reject ⟨654, of_decide_eq_true rfl⟩))
(.reject ⟨495, of_decide_eq_true rfl⟩))
(.reject ⟨461, of_decide_eq_true rfl⟩))
(.reject ⟨306, of_decide_eq_true rfl⟩))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨234, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨84, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨162, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨166, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨167, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨58, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨81, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨168, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨169, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨170, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨174, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨177, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨180, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨182, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨188, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨325, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨331, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨349, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨351, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨88, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨276, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨75, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨277, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨355, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨356, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨448, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨452, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨569, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨580, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨164, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨285, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨229, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨702, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨742, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨271, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.accept ⟨1893, of_decide_eq_true rfl⟩)
(.reject ⟨674, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.reject ⟨672, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))))
(.reject ⟨649, of_decide_eq_true rfl⟩))
(.reject ⟨635, of_decide_eq_true rfl⟩))
(.reject ⟨631, of_decide_eq_true rfl⟩))
(.reject ⟨617, of_decide_eq_true rfl⟩))
(.reject ⟨594, of_decide_eq_true rfl⟩))
(.reject ⟨570, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨25, of_decide_eq_true rfl⟩))
(.reject ⟨420, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))
(.reject ⟨107, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨381, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨8, of_decide_eq_true rfl⟩))
(.reject ⟨48, of_decide_eq_true rfl⟩))
(.reject ⟨366, of_decide_eq_true rfl⟩))
(.reject ⟨329, of_decide_eq_true rfl⟩))
(.reject ⟨293, of_decide_eq_true rfl⟩))
(.reject ⟨297, of_decide_eq_true rfl⟩)))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨176, of_decide_eq_true rfl⟩))
(.reject ⟨144, of_decide_eq_true rfl⟩))
(.reject ⟨34, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨137, of_decide_eq_true rfl⟩))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨232, of_decide_eq_true rfl⟩))
(.reject ⟨181, of_decide_eq_true rfl⟩))
(.reject ⟨20, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨306, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨9, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨12, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨29, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨50, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨243, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨245, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨246, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨248, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨252, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨293, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨309, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.reject ⟨303, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨304, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨310, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨311, of_decide_eq_true rfl⟩)
(.accept ⟨1896, of_decide_eq_true rfl⟩))))))
(.reject ⟨298, of_decide_eq_true rfl⟩))))))))))))))
(.reject ⟨17, of_decide_eq_true rfl⟩)))))))))))))))))))))))))))))))))))))))))
(.reject ⟨57, of_decide_eq_true rfl⟩)))))
(.reject ⟨143, of_decide_eq_true rfl⟩)))))))))))))))))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked204 : Certificate.checkMask projection candidates clauses 11152074509561841725062469488092534867492864 262144 cert204 = true := by
  decide +kernel
/-- The coverage subtree at node 120; `checked120` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert120 : Certificate 149 1897 969 := .split ⟨130, of_decide_eq_true rfl⟩ cert121 cert204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked120 : Certificate.checkMask projection candidates clauses 11150713380094157971208615989662807794647040 262144 cert120 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713380094157971208615989662807794647040 262144 11152074509561841725062469488092534867492864 1361129467683753853853498429727073107968 ⟨130, of_decide_eq_true rfl⟩ cert121 cert204 (by decide +kernel) checked121 checked204
/-- The coverage subtree at node 118; `checked118` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert118 : Certificate 149 1897 969 := .split ⟨118, of_decide_eq_true rfl⟩ cert119 cert120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked118 : Certificate.checkMask projection candidates clauses 11150713047787159024979647763711042724560896 262144 cert118 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713047787159024979647763711042724560896 262144 11150713380094157971208615989662807794647040 332306998946228968225951765070348288 ⟨118, of_decide_eq_true rfl⟩ cert119 cert120 (by decide +kernel) checked119 checked120
/-- The coverage subtree at node 116; `checked116` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert116 : Certificate 149 1897 969 := .split ⟨82, of_decide_eq_true rfl⟩ cert117 cert118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked116 : Certificate.checkMask projection candidates clauses 11150713047787159020143944485252526025736192 262144 cert116 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713047787159020143944485252526025736192 262144 11150713047787159024979647763711042724560896 4835703278458516699086848 ⟨82, of_decide_eq_true rfl⟩ cert117 cert118 (by decide +kernel) checked117 checked118
/-- The coverage subtree at node 114; `checked114` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert114 : Certificate 149 1897 969 := .split ⟨89, of_decide_eq_true rfl⟩ cert115 cert116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked114 : Certificate.checkMask projection candidates clauses 11150713047787158401173924842562388576174080 262144 cert114 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713047787158401173924842562388576174080 262144 11150713047787159020143944485252526025736192 618970019642690137449824256 ⟨89, of_decide_eq_true rfl⟩ cert115 cert116 (by decide +kernel) checked115 checked116
/-- The coverage subtree at node 205; `checked205` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert205 : Certificate 149 1897 969 := (.reject ⟨60, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked205 : Certificate.checkMask projection candidates clauses 11150713047787158401173924842562388576436224 0 cert205 = true := by
  decide +kernel
/-- The coverage subtree at node 113; `checked113` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert113 : Certificate 149 1897 969 := .split ⟨18, of_decide_eq_true rfl⟩ cert114 cert205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked113 : Certificate.checkMask projection candidates clauses 11150713047787158401173924842562388576174080 0 cert113 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713047787158401173924842562388576174080 0 11150713047787158401173924842562388576436224 262144 ⟨18, of_decide_eq_true rfl⟩ cert114 cert205 (by decide +kernel) checked114 checked205
/-- The coverage subtree at node 111; `checked111` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert111 : Certificate 149 1897 969 := .split ⟨35, of_decide_eq_true rfl⟩ cert112 cert113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked111 : Certificate.checkMask projection candidates clauses 11150713047787158401173924842562354216435712 0 cert111 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713047787158401173924842562354216435712 0 11150713047787158401173924842562388576174080 34359738368 ⟨35, of_decide_eq_true rfl⟩ cert112 cert113 (by decide +kernel) checked112 checked113
/-- The coverage subtree at node 109; `checked109` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert109 : Certificate 149 1897 969 := .split ⟨40, of_decide_eq_true rfl⟩ cert110 cert111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked109 : Certificate.checkMask projection candidates clauses 11150713047787158401173924842561254704807936 0 cert109 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713047787158401173924842561254704807936 0 11150713047787158401173924842562354216435712 1099511627776 ⟨40, of_decide_eq_true rfl⟩ cert110 cert111 (by decide +kernel) checked110 checked111
/-- The coverage subtree at node 107; `checked107` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert107 : Certificate 149 1897 969 := .split ⟨100, of_decide_eq_true rfl⟩ cert108 cert109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked107 : Certificate.checkMask projection candidates clauses 11150713047785890750573696613159758001602560 0 cert107 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713047785890750573696613159758001602560 0 11150713047787158401173924842561254704807936 1267650600228229401496703205376 ⟨100, of_decide_eq_true rfl⟩ cert108 cert109 (by decide +kernel) checked108 checked109
/-- The coverage subtree at node 105; `checked105` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert105 : Certificate 149 1897 969 := .split ⟨81, of_decide_eq_true rfl⟩ cert106 cert107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked105 : Certificate.checkMask projection candidates clauses 11150713047785890748155844973930499652190208 0 cert105 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713047785890748155844973930499652190208 0 11150713047785890750573696613159758001602560 2417851639229258349412352 ⟨81, of_decide_eq_true rfl⟩ cert106 cert107 (by decide +kernel) checked106 checked107
/-- The coverage subtree at node 103; `checked103` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert103 : Certificate 149 1897 969 := .split ⟨41, of_decide_eq_true rfl⟩ cert104 cert105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked103 : Certificate.checkMask projection candidates clauses 11150713047785890748155844973928300628934656 0 cert103 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150713047785890748155844973928300628934656 0 11150713047785890748155844973930499652190208 2199023255552 ⟨41, of_decide_eq_true rfl⟩ cert104 cert105 (by decide +kernel) checked104 checked105
/-- The coverage subtree at node 101; `checked101` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert101 : Certificate 149 1897 969 := .split ⟨143, of_decide_eq_true rfl⟩ cert102 cert103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked101 : Certificate.checkMask projection candidates clauses 340448520579177387985837604119875944448 0 cert101 = true := by
  exact Certificate.checkMask_split projection candidates clauses 340448520579177387985837604119875944448 0 11150713047785890748155844973928300628934656 11150372599265311570767859136324180752990208 ⟨143, of_decide_eq_true rfl⟩ cert102 cert103 (by decide +kernel) checked102 checked103
/-- The coverage subtree at node 99; `checked99` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert99 : Certificate 149 1897 969 := .split ⟨117, of_decide_eq_true rfl⟩ cert100 cert101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked99 : Certificate.checkMask projection candidates clauses 340282367079704273501724628237340901376 0 cert99 = true := by
  exact Certificate.checkMask_split projection candidates clauses 340282367079704273501724628237340901376 0 340448520579177387985837604119875944448 166153499473114484112975882535043072 ⟨117, of_decide_eq_true rfl⟩ cert100 cert101 (by decide +kernel) checked100 checked101
/-- The coverage subtree at node 97; `checked97` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert97 : Certificate 149 1897 969 := .split ⟨97, of_decide_eq_true rfl⟩ cert98 cert99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked97 : Certificate.checkMask projection candidates clauses 340282366921247948473195953050253000704 0 cert97 = true := by
  exact Certificate.checkMask_split projection candidates clauses 340282366921247948473195953050253000704 0 340282367079704273501724628237340901376 158456325028528675187087900672 ⟨97, of_decide_eq_true rfl⟩ cert98 cert99 (by decide +kernel) checked98 checked99
/-- The coverage subtree at node 95; `checked95` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert95 : Certificate 149 1897 969 := .split ⟨88, of_decide_eq_true rfl⟩ cert96 cert97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked95 : Certificate.checkMask projection candidates clauses 340282366920938463463374607981528219648 0 cert95 = true := by
  exact Certificate.checkMask_split projection candidates clauses 340282366920938463463374607981528219648 0 340282366921247948473195953050253000704 309485009821345068724781056 ⟨88, of_decide_eq_true rfl⟩ cert96 cert97 (by decide +kernel) checked96 checked97
/-- The coverage subtree at node 93; `checked93` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert93 : Certificate 149 1897 969 := .split ⟨39, of_decide_eq_true rfl⟩ cert94 cert95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked93 : Certificate.checkMask projection candidates clauses 340282366920938463463374607431772405760 0 cert93 = true := by
  exact Certificate.checkMask_split projection candidates clauses 340282366920938463463374607431772405760 0 340282366920938463463374607981528219648 549755813888 ⟨39, of_decide_eq_true rfl⟩ cert94 cert95 (by decide +kernel) checked94 checked95
/-- The coverage subtree at node 3; `checked3` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert3 : Certificate 149 1897 969 := .split ⟨22, of_decide_eq_true rfl⟩ cert4 cert93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked3 : Certificate.checkMask projection candidates clauses 340282366920938463463374607431768211456 0 cert3 = true := by
  exact Certificate.checkMask_split projection candidates clauses 340282366920938463463374607431768211456 0 340282366920938463463374607431772405760 4194304 ⟨22, of_decide_eq_true rfl⟩ cert4 cert93 (by decide +kernel) checked4 checked93
/-- The coverage subtree at node 1; `checked1` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert1 : Certificate 149 1897 969 := .split ⟨128, of_decide_eq_true rfl⟩ cert2 cert3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked1 : Certificate.checkMask projection candidates clauses 0 0 cert1 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 0 340282366920938463463374607431768211456 340282366920938463463374607431768211456 ⟨128, of_decide_eq_true rfl⟩ cert2 cert3 (by decide +kernel) checked2 checked3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem coverage (r : Row 149) (h : ∀ i, Satisfies (clauses i) r) :
    ∃ j, (fun i ↦ r (projection i)) = candidates j :=
  Certificate.coversMask projection candidates clauses cert1 checked1 r h
universe u
open Set Filter Topology Cardinal
-- Coordinate 0: abelian-fundamental-group
-- Coordinate 1: abelian-homeomorphism-group
-- Coordinate 2: acyclic
-- Coordinate 3: admits-topological-group-structure
-- Coordinate 4: alexandrov
-- Coordinate 5: almost-discrete
-- Coordinate 6: anticompact
-- Coordinate 7: arc-connected
-- Coordinate 8: aspherical
-- Coordinate 9: b-space
-- Coordinate 10: baire
-- Coordinate 11: biconnected
-- Coordinate 12: bihomogeneous
-- Coordinate 13: c-space
-- Coordinate 14: cardinality-at-most-2-to-c
-- Coordinate 15: cardinality-at-most-c
-- Coordinate 16: cardinality-c
-- Coordinate 17: cardinality-less-than-c
-- Coordinate 18: closed-discrete-continuum
-- Coordinate 19: coherent
-- Coordinate 20: compact-open-basis
-- Coordinate 21: compact-open-homeo-group
-- Coordinate 22: compact
-- Coordinate 23: complete-linearly-orderable
-- Coordinate 24: completely-metrizable
-- Coordinate 25: completely-normal
-- Coordinate 26: completely-regular
-- Coordinate 27: connected
-- Coordinate 28: contains-beta-nat
-- Coordinate 29: contractible
-- Coordinate 30: core-compact
-- Coordinate 31: corson-compact
-- Coordinate 32: countable-chain-condition
-- Coordinate 33: countable-dense-homogeneous
-- Coordinate 34: countable-dimensional
-- Coordinate 35: countable-extent
-- Coordinate 36: countable-homeomorphism-group
-- Coordinate 37: countable-tightness
-- Coordinate 38: countable
-- Coordinate 39: countably-compact
-- Coordinate 40: countably-metacompact
-- Coordinate 41: countably-paracompact
-- Coordinate 42: cw-complex
-- Coordinate 43: d-space
-- Coordinate 44: dim-at-most-one
-- Coordinate 45: discrete
-- Coordinate 46: dyadic
-- Coordinate 47: eberlein-compact
-- Coordinate 48: embeddable-in-real-line
-- Coordinate 49: euler-characteristic-zero
-- Coordinate 50: extremally-disconnected
-- Coordinate 51: f-space
-- Coordinate 52: finite-cantor-bendixson-rank
-- Coordinate 53: finite-dimensional
-- Coordinate 54: finite-fundamental-group
-- Coordinate 55: finite-homeomorphism-group
-- Coordinate 56: finite
-- Coordinate 57: finitely-generated-fundamental-group
-- Coordinate 58: finitely-generated-homology
-- Coordinate 59: finitely-many-orbits
-- Coordinate 60: first-countable
-- Coordinate 61: fixed-point-property
-- Coordinate 62: frechet-urysohn
-- Coordinate 63: fully-normal
-- Coordinate 64: fully-t4
-- Coordinate 65: functionally-hausdorff
-- Coordinate 66: h-space
-- Coordinate 67: has-closed-point
-- Coordinate 68: has-countable-dispersion-set
-- Coordinate 69: has-dispersion-point
-- Coordinate 70: has-isolated-point
-- Coordinate 71: has-nontrivial-convergent-sequence
-- Coordinate 72: hereditarily-connected
-- Coordinate 73: hereditarily-lindelof
-- Coordinate 74: hereditarily-paracompact
-- Coordinate 75: hereditarily-separable
-- Coordinate 76: homeomorphism-fixed-point-property
-- Coordinate 77: homogeneous
-- Coordinate 78: hyperconnected
-- Coordinate 79: indiscrete
-- Coordinate 80: kc-space
-- Coordinate 81: limit-point-compact
-- Coordinate 82: lindelof
-- Coordinate 83: linearly-orderable
-- Coordinate 84: locally-arc-connected
-- Coordinate 85: locally-compact
-- Coordinate 86: locally-connected
-- Coordinate 87: locally-path-connected
-- Coordinate 88: locally-relatively-compact
-- Coordinate 89: metacompact
-- Coordinate 90: metrizable
-- Coordinate 91: noetherian
-- Coordinate 92: normal
-- Coordinate 93: nowhere-locally-compact
-- Coordinate 94: omega-bounded
-- Coordinate 95: open-orbits
-- Coordinate 96: p-space
-- Coordinate 97: paracompact
-- Coordinate 98: path-connected
-- Coordinate 99: perfectly-normal
-- Coordinate 100: pseudocompact
-- Coordinate 101: punctiform
-- Coordinate 102: r0
-- Coordinate 103: radial
-- Coordinate 104: rationally-acyclic
-- Coordinate 105: realcompact
-- Coordinate 106: regular
-- Coordinate 107: rigid
-- Coordinate 108: scattered
-- Coordinate 109: scott
-- Coordinate 110: second-category
-- Coordinate 111: second-countable
-- Coordinate 112: semiregular
-- Coordinate 113: separable
-- Coordinate 114: sequential
-- Coordinate 115: sequentially-compact
-- Coordinate 116: sequentially-discrete
-- Coordinate 117: sigma-compact
-- Coordinate 118: sigma-locally-compact
-- Coordinate 119: sigma-locally-finite-base
-- Coordinate 120: simply-connected
-- Coordinate 121: sober
-- Coordinate 122: strongly-2-homogeneous
-- Coordinate 123: strongly-connected
-- Coordinate 124: strongly-locally-homogeneous
-- Coordinate 125: submetrizable
-- Coordinate 126: subsingleton
-- Coordinate 127: t-d
-- Coordinate 128: t0
-- Coordinate 129: t1
-- Coordinate 130: t2
-- Coordinate 131: torsion-free-fundamental-group
-- Coordinate 132: torsion-free-homology
-- Coordinate 133: torsion-homeomorphism-group
-- Coordinate 134: totally-disconnected
-- Coordinate 135: totally-path-disconnected
-- Coordinate 136: totally-separated
-- Coordinate 137: trivial-first-homology
-- Coordinate 138: ultraconnected
-- Coordinate 139: unique-sequential-limits
-- Coordinate 140: uniquely-homogeneous
-- Coordinate 141: urysohn
-- Coordinate 142: weakly-infinite-dimensional
-- Coordinate 143: weakly-locally-compact
-- Coordinate 144: weight-at-most-c
-- Coordinate 145: well-filtered
-- Coordinate 146: zero-dimensional
-- Coordinate 147: ?nonempty
-- Coordinate 148: ?nontrivial
@[expose] section
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The topological proposition represented by each coordinate of the full Boolean theory. -/
def proposition (X : Type u) [TopologicalSpace X] (i : Fin 149) : Prop := TopologyByExample.Generated.StudyTheory.proposition X i
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The truth values of the full Boolean theory on a topological space. -/
noncomputable def topologyRow (X : Type u) [TopologicalSpace X] : Row 149 := TopologyByExample.Generated.StudyTheory.topologyRow X
end
private theorem satisfies968 (X : Type u) [TopologicalSpace X] (h_amb : T0Space X) : Satisfies [(⟨128, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.singleton_true (P := proposition X) (h_amb)
private theorem topology_satisfies_chunk0 (X : Type u) [TopologicalSpace X] (i : Fin 969) (hlo : 0 ≤ i.val) (hhi : i.val < 128) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 64 then if h1 : i.val < 32 then if h2 : i.val < 16 then if h3 : i.val < 8 then if h4 : i.val < 4 then if h5 : i.val < 2 then if h6 : i.val < 1 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨0, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies0 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies1 X) else if h6 : i.val < 3 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies2 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨3, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies3 X) else if h5 : i.val < 6 then if h6 : i.val < 5 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨4, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies4 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨5, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies5 X) else if h6 : i.val < 7 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨6, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies6 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨7, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies7 X) else if h4 : i.val < 12 then if h5 : i.val < 10 then if h6 : i.val < 9 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨8, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies8 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨9, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies9 X) else if h6 : i.val < 11 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨10, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies10 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨11, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies11 X) else if h5 : i.val < 14 then if h6 : i.val < 13 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨12, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies12 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨13, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies13 X) else if h6 : i.val < 15 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨14, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies14 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨15, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies15 X) else if h3 : i.val < 24 then if h4 : i.val < 20 then if h5 : i.val < 18 then if h6 : i.val < 17 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨16, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies16 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨17, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies17 X) else if h6 : i.val < 19 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨18, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies18 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨19, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies19 X) else if h5 : i.val < 22 then if h6 : i.val < 21 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨20, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies20 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨21, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies21 X) else if h6 : i.val < 23 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨22, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies22 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨23, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies23 X) else if h4 : i.val < 28 then if h5 : i.val < 26 then if h6 : i.val < 25 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨24, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies24 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨25, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies25 X) else if h6 : i.val < 27 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨26, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies26 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨27, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies27 X) else if h5 : i.val < 30 then if h6 : i.val < 29 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨28, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies28 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨29, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies29 X) else if h6 : i.val < 31 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨30, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies30 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨31, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies31 X) else if h2 : i.val < 48 then if h3 : i.val < 40 then if h4 : i.val < 36 then if h5 : i.val < 34 then if h6 : i.val < 33 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨32, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies32 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨33, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies33 X) else if h6 : i.val < 35 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨34, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies34 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨35, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies35 X) else if h5 : i.val < 38 then if h6 : i.val < 37 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨36, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies36 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨37, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies37 X) else if h6 : i.val < 39 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨38, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies38 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨39, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies39 X) else if h4 : i.val < 44 then if h5 : i.val < 42 then if h6 : i.val < 41 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨40, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies40 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨41, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies41 X) else if h6 : i.val < 43 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨42, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies42 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨43, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies43 X) else if h5 : i.val < 46 then if h6 : i.val < 45 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨44, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies44 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨45, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies45 X) else if h6 : i.val < 47 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨46, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies46 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨47, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies47 X) else if h3 : i.val < 56 then if h4 : i.val < 52 then if h5 : i.val < 50 then if h6 : i.val < 49 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨48, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies48 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨49, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies49 X) else if h6 : i.val < 51 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨50, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies50 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨51, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies51 X) else if h5 : i.val < 54 then if h6 : i.val < 53 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨52, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies52 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨53, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies53 X) else if h6 : i.val < 55 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨54, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies54 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨55, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies55 X) else if h4 : i.val < 60 then if h5 : i.val < 58 then if h6 : i.val < 57 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨56, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies56 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨57, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies57 X) else if h6 : i.val < 59 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨58, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies58 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨59, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies59 X) else if h5 : i.val < 62 then if h6 : i.val < 61 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨60, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies60 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨61, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies61 X) else if h6 : i.val < 63 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨62, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies62 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨63, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies63 X) else if h1 : i.val < 96 then if h2 : i.val < 80 then if h3 : i.val < 72 then if h4 : i.val < 68 then if h5 : i.val < 66 then if h6 : i.val < 65 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨64, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies64 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨65, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies65 X) else if h6 : i.val < 67 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨66, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies66 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨67, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies67 X) else if h5 : i.val < 70 then if h6 : i.val < 69 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨68, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies68 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨69, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies69 X) else if h6 : i.val < 71 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨70, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies70 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨71, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies71 X) else if h4 : i.val < 76 then if h5 : i.val < 74 then if h6 : i.val < 73 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨72, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies72 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨73, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies73 X) else if h6 : i.val < 75 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨74, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies74 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨75, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies75 X) else if h5 : i.val < 78 then if h6 : i.val < 77 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨76, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies76 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨77, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies77 X) else if h6 : i.val < 79 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨78, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies78 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨79, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies79 X) else if h3 : i.val < 88 then if h4 : i.val < 84 then if h5 : i.val < 82 then if h6 : i.val < 81 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨80, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies80 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨81, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies81 X) else if h6 : i.val < 83 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨82, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies82 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨83, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies83 X) else if h5 : i.val < 86 then if h6 : i.val < 85 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨84, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies84 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨85, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies85 X) else if h6 : i.val < 87 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨86, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies86 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨87, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies87 X) else if h4 : i.val < 92 then if h5 : i.val < 90 then if h6 : i.val < 89 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨88, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies88 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨89, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies89 X) else if h6 : i.val < 91 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨90, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies90 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨91, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies91 X) else if h5 : i.val < 94 then if h6 : i.val < 93 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨92, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies92 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨93, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies93 X) else if h6 : i.val < 95 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨94, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies94 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨95, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies95 X) else if h2 : i.val < 112 then if h3 : i.val < 104 then if h4 : i.val < 100 then if h5 : i.val < 98 then if h6 : i.val < 97 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨96, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies96 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨97, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies97 X) else if h6 : i.val < 99 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨98, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies98 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨99, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies99 X) else if h5 : i.val < 102 then if h6 : i.val < 101 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨100, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies100 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨101, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies101 X) else if h6 : i.val < 103 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨102, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies102 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨103, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies103 X) else if h4 : i.val < 108 then if h5 : i.val < 106 then if h6 : i.val < 105 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨104, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies104 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨105, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies105 X) else if h6 : i.val < 107 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨106, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies106 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨107, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies107 X) else if h5 : i.val < 110 then if h6 : i.val < 109 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨108, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies108 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨109, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies109 X) else if h6 : i.val < 111 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨110, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies110 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨111, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies111 X) else if h3 : i.val < 120 then if h4 : i.val < 116 then if h5 : i.val < 114 then if h6 : i.val < 113 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨112, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies112 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨113, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies113 X) else if h6 : i.val < 115 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨114, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies114 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨115, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies115 X) else if h5 : i.val < 118 then if h6 : i.val < 117 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨116, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies116 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨117, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies117 X) else if h6 : i.val < 119 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨118, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies118 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨119, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies119 X) else if h4 : i.val < 124 then if h5 : i.val < 122 then if h6 : i.val < 121 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨120, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies120 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨121, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies121 X) else if h6 : i.val < 123 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨122, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies122 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨123, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies123 X) else if h5 : i.val < 126 then if h6 : i.val < 125 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨124, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies124 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨125, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies125 X) else if h6 : i.val < 127 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨126, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies126 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨127, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies127 X)
private theorem topology_satisfies_chunk1 (X : Type u) [TopologicalSpace X] (i : Fin 969) (hlo : 128 ≤ i.val) (hhi : i.val < 256) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 192 then if h1 : i.val < 160 then if h2 : i.val < 144 then if h3 : i.val < 136 then if h4 : i.val < 132 then if h5 : i.val < 130 then if h6 : i.val < 129 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨128, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies128 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨129, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies129 X) else if h6 : i.val < 131 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨130, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies130 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨131, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies131 X) else if h5 : i.val < 134 then if h6 : i.val < 133 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨132, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies132 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨133, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies133 X) else if h6 : i.val < 135 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨134, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies134 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨135, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies135 X) else if h4 : i.val < 140 then if h5 : i.val < 138 then if h6 : i.val < 137 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨136, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies136 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨137, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies137 X) else if h6 : i.val < 139 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨138, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies138 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨139, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies139 X) else if h5 : i.val < 142 then if h6 : i.val < 141 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨140, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies140 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨141, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies141 X) else if h6 : i.val < 143 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨142, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies142 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨143, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies143 X) else if h3 : i.val < 152 then if h4 : i.val < 148 then if h5 : i.val < 146 then if h6 : i.val < 145 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨144, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies144 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨145, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies145 X) else if h6 : i.val < 147 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨146, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies146 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨147, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies147 X) else if h5 : i.val < 150 then if h6 : i.val < 149 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨148, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies148 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨149, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies149 X) else if h6 : i.val < 151 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨150, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies150 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨151, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies151 X) else if h4 : i.val < 156 then if h5 : i.val < 154 then if h6 : i.val < 153 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨152, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies152 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨153, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies153 X) else if h6 : i.val < 155 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨154, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies154 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨155, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies155 X) else if h5 : i.val < 158 then if h6 : i.val < 157 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨156, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies156 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨157, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies157 X) else if h6 : i.val < 159 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨158, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies158 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨159, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies159 X) else if h2 : i.val < 176 then if h3 : i.val < 168 then if h4 : i.val < 164 then if h5 : i.val < 162 then if h6 : i.val < 161 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨160, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies160 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨161, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies161 X) else if h6 : i.val < 163 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨162, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies162 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨163, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies163 X) else if h5 : i.val < 166 then if h6 : i.val < 165 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨164, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies164 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨165, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies165 X) else if h6 : i.val < 167 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨166, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies166 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨167, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies167 X) else if h4 : i.val < 172 then if h5 : i.val < 170 then if h6 : i.val < 169 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨168, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies168 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨169, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies169 X) else if h6 : i.val < 171 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨170, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies170 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨171, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies171 X) else if h5 : i.val < 174 then if h6 : i.val < 173 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨172, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies172 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨173, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies173 X) else if h6 : i.val < 175 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨174, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies174 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨175, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies175 X) else if h3 : i.val < 184 then if h4 : i.val < 180 then if h5 : i.val < 178 then if h6 : i.val < 177 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨176, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies176 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨177, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies177 X) else if h6 : i.val < 179 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨178, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies178 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨179, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies179 X) else if h5 : i.val < 182 then if h6 : i.val < 181 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨180, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies180 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨181, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies181 X) else if h6 : i.val < 183 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨182, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies182 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨183, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies183 X) else if h4 : i.val < 188 then if h5 : i.val < 186 then if h6 : i.val < 185 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨184, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies184 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨185, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies185 X) else if h6 : i.val < 187 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨186, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies186 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨187, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies187 X) else if h5 : i.val < 190 then if h6 : i.val < 189 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨188, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies188 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨189, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies189 X) else if h6 : i.val < 191 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨190, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies190 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨191, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies191 X) else if h1 : i.val < 224 then if h2 : i.val < 208 then if h3 : i.val < 200 then if h4 : i.val < 196 then if h5 : i.val < 194 then if h6 : i.val < 193 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨192, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies192 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨193, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies193 X) else if h6 : i.val < 195 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨194, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies194 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨195, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies195 X) else if h5 : i.val < 198 then if h6 : i.val < 197 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨196, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies196 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨197, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies197 X) else if h6 : i.val < 199 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨198, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies198 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨199, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies199 X) else if h4 : i.val < 204 then if h5 : i.val < 202 then if h6 : i.val < 201 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨200, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies200 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨201, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies201 X) else if h6 : i.val < 203 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨202, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies202 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨203, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies203 X) else if h5 : i.val < 206 then if h6 : i.val < 205 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨204, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies204 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨205, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies205 X) else if h6 : i.val < 207 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨206, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies206 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨207, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies207 X) else if h3 : i.val < 216 then if h4 : i.val < 212 then if h5 : i.val < 210 then if h6 : i.val < 209 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨208, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies208 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨209, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies209 X) else if h6 : i.val < 211 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨210, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies210 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨211, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies211 X) else if h5 : i.val < 214 then if h6 : i.val < 213 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨212, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies212 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨213, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies213 X) else if h6 : i.val < 215 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨214, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies214 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨215, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies215 X) else if h4 : i.val < 220 then if h5 : i.val < 218 then if h6 : i.val < 217 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨216, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies216 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨217, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies217 X) else if h6 : i.val < 219 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨218, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies218 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨219, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies219 X) else if h5 : i.val < 222 then if h6 : i.val < 221 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨220, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies220 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨221, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies221 X) else if h6 : i.val < 223 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨222, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies222 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨223, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies223 X) else if h2 : i.val < 240 then if h3 : i.val < 232 then if h4 : i.val < 228 then if h5 : i.val < 226 then if h6 : i.val < 225 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨224, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies224 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨225, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies225 X) else if h6 : i.val < 227 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨226, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies226 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨227, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies227 X) else if h5 : i.val < 230 then if h6 : i.val < 229 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨228, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies228 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨229, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies229 X) else if h6 : i.val < 231 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨230, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies230 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨231, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies231 X) else if h4 : i.val < 236 then if h5 : i.val < 234 then if h6 : i.val < 233 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨232, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies232 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨233, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies233 X) else if h6 : i.val < 235 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨234, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies234 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨235, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies235 X) else if h5 : i.val < 238 then if h6 : i.val < 237 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨236, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies236 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨237, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies237 X) else if h6 : i.val < 239 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨238, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies238 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨239, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies239 X) else if h3 : i.val < 248 then if h4 : i.val < 244 then if h5 : i.val < 242 then if h6 : i.val < 241 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨240, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies240 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨241, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies241 X) else if h6 : i.val < 243 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨242, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies242 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨243, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies243 X) else if h5 : i.val < 246 then if h6 : i.val < 245 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨244, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies244 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨245, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies245 X) else if h6 : i.val < 247 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨246, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies246 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨247, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies247 X) else if h4 : i.val < 252 then if h5 : i.val < 250 then if h6 : i.val < 249 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨248, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies248 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨249, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies249 X) else if h6 : i.val < 251 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨250, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies250 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨251, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies251 X) else if h5 : i.val < 254 then if h6 : i.val < 253 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨252, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies252 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨253, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies253 X) else if h6 : i.val < 255 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨254, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies254 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨255, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies255 X)
private theorem topology_satisfies_chunk2 (X : Type u) [TopologicalSpace X] (i : Fin 969) (hlo : 256 ≤ i.val) (hhi : i.val < 384) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 320 then if h1 : i.val < 288 then if h2 : i.val < 272 then if h3 : i.val < 264 then if h4 : i.val < 260 then if h5 : i.val < 258 then if h6 : i.val < 257 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨256, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies256 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨257, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies257 X) else if h6 : i.val < 259 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨258, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies258 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨259, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies259 X) else if h5 : i.val < 262 then if h6 : i.val < 261 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨260, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies260 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨261, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies261 X) else if h6 : i.val < 263 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨262, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies262 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨263, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies263 X) else if h4 : i.val < 268 then if h5 : i.val < 266 then if h6 : i.val < 265 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨264, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies264 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨265, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies265 X) else if h6 : i.val < 267 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨266, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies266 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨267, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies267 X) else if h5 : i.val < 270 then if h6 : i.val < 269 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨268, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies268 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨269, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies269 X) else if h6 : i.val < 271 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨270, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies270 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨271, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies271 X) else if h3 : i.val < 280 then if h4 : i.val < 276 then if h5 : i.val < 274 then if h6 : i.val < 273 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨272, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies272 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨273, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies273 X) else if h6 : i.val < 275 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨274, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies274 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨275, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies275 X) else if h5 : i.val < 278 then if h6 : i.val < 277 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨276, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies276 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨277, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies277 X) else if h6 : i.val < 279 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨278, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies278 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨279, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies279 X) else if h4 : i.val < 284 then if h5 : i.val < 282 then if h6 : i.val < 281 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨280, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies280 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨281, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies281 X) else if h6 : i.val < 283 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨282, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies282 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨283, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies283 X) else if h5 : i.val < 286 then if h6 : i.val < 285 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨284, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies284 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨285, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies285 X) else if h6 : i.val < 287 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨286, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies286 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨287, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies287 X) else if h2 : i.val < 304 then if h3 : i.val < 296 then if h4 : i.val < 292 then if h5 : i.val < 290 then if h6 : i.val < 289 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨288, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies288 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨289, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies289 X) else if h6 : i.val < 291 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨290, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies290 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨291, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies291 X) else if h5 : i.val < 294 then if h6 : i.val < 293 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨292, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies292 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨293, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies293 X) else if h6 : i.val < 295 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨294, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies294 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨295, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies295 X) else if h4 : i.val < 300 then if h5 : i.val < 298 then if h6 : i.val < 297 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨296, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies296 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨297, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies297 X) else if h6 : i.val < 299 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨298, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies298 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨299, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies299 X) else if h5 : i.val < 302 then if h6 : i.val < 301 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨300, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies300 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨301, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies301 X) else if h6 : i.val < 303 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨302, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies302 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨303, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies303 X) else if h3 : i.val < 312 then if h4 : i.val < 308 then if h5 : i.val < 306 then if h6 : i.val < 305 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨304, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies304 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨305, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies305 X) else if h6 : i.val < 307 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨306, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies306 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨307, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies307 X) else if h5 : i.val < 310 then if h6 : i.val < 309 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨308, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies308 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨309, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies309 X) else if h6 : i.val < 311 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨310, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies310 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨311, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies311 X) else if h4 : i.val < 316 then if h5 : i.val < 314 then if h6 : i.val < 313 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨312, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies312 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨313, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies313 X) else if h6 : i.val < 315 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨314, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies314 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨315, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies315 X) else if h5 : i.val < 318 then if h6 : i.val < 317 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨316, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies316 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨317, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies317 X) else if h6 : i.val < 319 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨318, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies318 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨319, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies319 X) else if h1 : i.val < 352 then if h2 : i.val < 336 then if h3 : i.val < 328 then if h4 : i.val < 324 then if h5 : i.val < 322 then if h6 : i.val < 321 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨320, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies320 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨321, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies321 X) else if h6 : i.val < 323 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨322, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies322 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨323, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies323 X) else if h5 : i.val < 326 then if h6 : i.val < 325 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨324, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies324 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨325, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies325 X) else if h6 : i.val < 327 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨326, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies326 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨327, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies327 X) else if h4 : i.val < 332 then if h5 : i.val < 330 then if h6 : i.val < 329 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨328, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies328 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨329, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies329 X) else if h6 : i.val < 331 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨330, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies330 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨331, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies331 X) else if h5 : i.val < 334 then if h6 : i.val < 333 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨332, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies332 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨333, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies333 X) else if h6 : i.val < 335 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨334, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies334 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨335, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies335 X) else if h3 : i.val < 344 then if h4 : i.val < 340 then if h5 : i.val < 338 then if h6 : i.val < 337 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨336, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies336 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨337, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies337 X) else if h6 : i.val < 339 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨338, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies338 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨339, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies339 X) else if h5 : i.val < 342 then if h6 : i.val < 341 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨340, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies340 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨341, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies341 X) else if h6 : i.val < 343 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨342, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies342 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨343, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies343 X) else if h4 : i.val < 348 then if h5 : i.val < 346 then if h6 : i.val < 345 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨344, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies344 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨345, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies345 X) else if h6 : i.val < 347 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨346, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies346 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨347, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies347 X) else if h5 : i.val < 350 then if h6 : i.val < 349 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨348, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies348 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨349, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies349 X) else if h6 : i.val < 351 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨350, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies350 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨351, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies351 X) else if h2 : i.val < 368 then if h3 : i.val < 360 then if h4 : i.val < 356 then if h5 : i.val < 354 then if h6 : i.val < 353 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨352, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies352 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨353, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies353 X) else if h6 : i.val < 355 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨354, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies354 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨355, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies355 X) else if h5 : i.val < 358 then if h6 : i.val < 357 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨356, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies356 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨357, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies357 X) else if h6 : i.val < 359 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨358, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies358 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨359, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies359 X) else if h4 : i.val < 364 then if h5 : i.val < 362 then if h6 : i.val < 361 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨360, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies360 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨361, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies361 X) else if h6 : i.val < 363 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨362, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies362 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨363, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies363 X) else if h5 : i.val < 366 then if h6 : i.val < 365 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨364, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies364 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨365, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies365 X) else if h6 : i.val < 367 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨366, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies366 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨367, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies367 X) else if h3 : i.val < 376 then if h4 : i.val < 372 then if h5 : i.val < 370 then if h6 : i.val < 369 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨368, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies368 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨369, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies369 X) else if h6 : i.val < 371 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨370, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies370 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨371, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies371 X) else if h5 : i.val < 374 then if h6 : i.val < 373 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨372, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies372 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨373, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies373 X) else if h6 : i.val < 375 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨374, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies374 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨375, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies375 X) else if h4 : i.val < 380 then if h5 : i.val < 378 then if h6 : i.val < 377 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨376, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies376 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨377, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies377 X) else if h6 : i.val < 379 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨378, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies378 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨379, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies379 X) else if h5 : i.val < 382 then if h6 : i.val < 381 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨380, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies380 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨381, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies381 X) else if h6 : i.val < 383 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨382, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies382 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨383, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies383 X)
private theorem topology_satisfies_chunk3 (X : Type u) [TopologicalSpace X] (i : Fin 969) (hlo : 384 ≤ i.val) (hhi : i.val < 512) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 448 then if h1 : i.val < 416 then if h2 : i.val < 400 then if h3 : i.val < 392 then if h4 : i.val < 388 then if h5 : i.val < 386 then if h6 : i.val < 385 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨384, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies384 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨385, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies385 X) else if h6 : i.val < 387 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨386, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies386 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨387, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies387 X) else if h5 : i.val < 390 then if h6 : i.val < 389 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨388, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies388 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨389, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies389 X) else if h6 : i.val < 391 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨390, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies390 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨391, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies391 X) else if h4 : i.val < 396 then if h5 : i.val < 394 then if h6 : i.val < 393 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨392, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies392 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨393, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies393 X) else if h6 : i.val < 395 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨394, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies394 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨395, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies395 X) else if h5 : i.val < 398 then if h6 : i.val < 397 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨396, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies396 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨397, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies397 X) else if h6 : i.val < 399 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨398, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies398 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨399, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies399 X) else if h3 : i.val < 408 then if h4 : i.val < 404 then if h5 : i.val < 402 then if h6 : i.val < 401 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨400, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies400 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨401, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies401 X) else if h6 : i.val < 403 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨402, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies402 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨403, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies403 X) else if h5 : i.val < 406 then if h6 : i.val < 405 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨404, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies404 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨405, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies405 X) else if h6 : i.val < 407 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨406, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies406 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨407, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies407 X) else if h4 : i.val < 412 then if h5 : i.val < 410 then if h6 : i.val < 409 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨408, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies408 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨409, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies409 X) else if h6 : i.val < 411 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨410, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies410 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨411, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies411 X) else if h5 : i.val < 414 then if h6 : i.val < 413 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨412, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies412 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨413, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies413 X) else if h6 : i.val < 415 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨414, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies414 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨415, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies415 X) else if h2 : i.val < 432 then if h3 : i.val < 424 then if h4 : i.val < 420 then if h5 : i.val < 418 then if h6 : i.val < 417 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨416, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies416 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨417, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies417 X) else if h6 : i.val < 419 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨418, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies418 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨419, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies419 X) else if h5 : i.val < 422 then if h6 : i.val < 421 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨420, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies420 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨421, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies421 X) else if h6 : i.val < 423 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨422, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies422 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨423, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies423 X) else if h4 : i.val < 428 then if h5 : i.val < 426 then if h6 : i.val < 425 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨424, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies424 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨425, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies425 X) else if h6 : i.val < 427 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨426, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies426 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨427, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies427 X) else if h5 : i.val < 430 then if h6 : i.val < 429 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨428, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies428 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨429, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies429 X) else if h6 : i.val < 431 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨430, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies430 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨431, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies431 X) else if h3 : i.val < 440 then if h4 : i.val < 436 then if h5 : i.val < 434 then if h6 : i.val < 433 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨432, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies432 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨433, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies433 X) else if h6 : i.val < 435 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨434, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies434 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨435, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies435 X) else if h5 : i.val < 438 then if h6 : i.val < 437 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨436, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies436 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨437, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies437 X) else if h6 : i.val < 439 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨438, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies438 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨439, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies439 X) else if h4 : i.val < 444 then if h5 : i.val < 442 then if h6 : i.val < 441 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨440, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies440 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨441, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies441 X) else if h6 : i.val < 443 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨442, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies442 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨443, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies443 X) else if h5 : i.val < 446 then if h6 : i.val < 445 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨444, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies444 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨445, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies445 X) else if h6 : i.val < 447 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨446, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies446 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨447, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies447 X) else if h1 : i.val < 480 then if h2 : i.val < 464 then if h3 : i.val < 456 then if h4 : i.val < 452 then if h5 : i.val < 450 then if h6 : i.val < 449 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨448, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies448 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨449, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies449 X) else if h6 : i.val < 451 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨450, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies450 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨451, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies451 X) else if h5 : i.val < 454 then if h6 : i.val < 453 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨452, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies452 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨453, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies453 X) else if h6 : i.val < 455 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨454, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies454 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨455, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies455 X) else if h4 : i.val < 460 then if h5 : i.val < 458 then if h6 : i.val < 457 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨456, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies456 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨457, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies457 X) else if h6 : i.val < 459 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨458, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies458 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨459, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies459 X) else if h5 : i.val < 462 then if h6 : i.val < 461 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨460, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies460 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨461, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies461 X) else if h6 : i.val < 463 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨462, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies462 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨463, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies463 X) else if h3 : i.val < 472 then if h4 : i.val < 468 then if h5 : i.val < 466 then if h6 : i.val < 465 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨464, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies464 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨465, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies465 X) else if h6 : i.val < 467 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨466, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies466 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨467, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies467 X) else if h5 : i.val < 470 then if h6 : i.val < 469 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨468, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies468 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨469, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies469 X) else if h6 : i.val < 471 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨470, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies470 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨471, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies471 X) else if h4 : i.val < 476 then if h5 : i.val < 474 then if h6 : i.val < 473 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨472, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies472 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨473, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies473 X) else if h6 : i.val < 475 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨474, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies474 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨475, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies475 X) else if h5 : i.val < 478 then if h6 : i.val < 477 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨476, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies476 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨477, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies477 X) else if h6 : i.val < 479 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨478, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies478 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨479, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies479 X) else if h2 : i.val < 496 then if h3 : i.val < 488 then if h4 : i.val < 484 then if h5 : i.val < 482 then if h6 : i.val < 481 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨480, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies480 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨481, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies481 X) else if h6 : i.val < 483 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨482, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies482 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨483, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies483 X) else if h5 : i.val < 486 then if h6 : i.val < 485 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨484, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies484 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨485, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies485 X) else if h6 : i.val < 487 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨486, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies486 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨487, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies487 X) else if h4 : i.val < 492 then if h5 : i.val < 490 then if h6 : i.val < 489 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨488, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies488 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨489, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies489 X) else if h6 : i.val < 491 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨490, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies490 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨491, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies491 X) else if h5 : i.val < 494 then if h6 : i.val < 493 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨492, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies492 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨493, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies493 X) else if h6 : i.val < 495 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨494, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies494 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨495, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies495 X) else if h3 : i.val < 504 then if h4 : i.val < 500 then if h5 : i.val < 498 then if h6 : i.val < 497 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨496, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies496 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨497, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies497 X) else if h6 : i.val < 499 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨498, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies498 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨499, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies499 X) else if h5 : i.val < 502 then if h6 : i.val < 501 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨500, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies500 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨501, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies501 X) else if h6 : i.val < 503 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨502, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies502 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨503, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies503 X) else if h4 : i.val < 508 then if h5 : i.val < 506 then if h6 : i.val < 505 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨504, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies504 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨505, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies505 X) else if h6 : i.val < 507 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨506, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies506 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨507, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies507 X) else if h5 : i.val < 510 then if h6 : i.val < 509 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨508, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies508 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨509, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies509 X) else if h6 : i.val < 511 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨510, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies510 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨511, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies511 X)
private theorem topology_satisfies_chunk4 (X : Type u) [TopologicalSpace X] (i : Fin 969) (hlo : 512 ≤ i.val) (hhi : i.val < 640) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 576 then if h1 : i.val < 544 then if h2 : i.val < 528 then if h3 : i.val < 520 then if h4 : i.val < 516 then if h5 : i.val < 514 then if h6 : i.val < 513 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨512, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies512 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨513, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies513 X) else if h6 : i.val < 515 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨514, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies514 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨515, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies515 X) else if h5 : i.val < 518 then if h6 : i.val < 517 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨516, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies516 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨517, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies517 X) else if h6 : i.val < 519 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨518, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies518 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨519, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies519 X) else if h4 : i.val < 524 then if h5 : i.val < 522 then if h6 : i.val < 521 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨520, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies520 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨521, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies521 X) else if h6 : i.val < 523 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨522, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies522 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨523, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies523 X) else if h5 : i.val < 526 then if h6 : i.val < 525 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨524, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies524 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨525, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies525 X) else if h6 : i.val < 527 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨526, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies526 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨527, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies527 X) else if h3 : i.val < 536 then if h4 : i.val < 532 then if h5 : i.val < 530 then if h6 : i.val < 529 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨528, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies528 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨529, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies529 X) else if h6 : i.val < 531 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨530, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies530 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨531, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies531 X) else if h5 : i.val < 534 then if h6 : i.val < 533 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨532, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies532 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨533, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies533 X) else if h6 : i.val < 535 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨534, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies534 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨535, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies535 X) else if h4 : i.val < 540 then if h5 : i.val < 538 then if h6 : i.val < 537 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨536, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies536 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨537, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies537 X) else if h6 : i.val < 539 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨538, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies538 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨539, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies539 X) else if h5 : i.val < 542 then if h6 : i.val < 541 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨540, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies540 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨541, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies541 X) else if h6 : i.val < 543 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨542, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies542 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨543, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies543 X) else if h2 : i.val < 560 then if h3 : i.val < 552 then if h4 : i.val < 548 then if h5 : i.val < 546 then if h6 : i.val < 545 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨544, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies544 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨545, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies545 X) else if h6 : i.val < 547 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨546, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies546 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨547, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies547 X) else if h5 : i.val < 550 then if h6 : i.val < 549 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨548, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies548 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨549, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies549 X) else if h6 : i.val < 551 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨550, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies550 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨551, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies551 X) else if h4 : i.val < 556 then if h5 : i.val < 554 then if h6 : i.val < 553 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨552, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies552 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨553, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies553 X) else if h6 : i.val < 555 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨554, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies554 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨555, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies555 X) else if h5 : i.val < 558 then if h6 : i.val < 557 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨556, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies556 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨557, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies557 X) else if h6 : i.val < 559 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨558, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies558 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨559, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies559 X) else if h3 : i.val < 568 then if h4 : i.val < 564 then if h5 : i.val < 562 then if h6 : i.val < 561 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨560, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies560 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨561, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies561 X) else if h6 : i.val < 563 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨562, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies562 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨563, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies563 X) else if h5 : i.val < 566 then if h6 : i.val < 565 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨564, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies564 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨565, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies565 X) else if h6 : i.val < 567 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨566, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies566 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨567, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies567 X) else if h4 : i.val < 572 then if h5 : i.val < 570 then if h6 : i.val < 569 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨568, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies568 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨569, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies569 X) else if h6 : i.val < 571 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨570, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies570 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨571, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies571 X) else if h5 : i.val < 574 then if h6 : i.val < 573 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨572, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies572 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨573, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies573 X) else if h6 : i.val < 575 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨574, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies574 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨575, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies575 X) else if h1 : i.val < 608 then if h2 : i.val < 592 then if h3 : i.val < 584 then if h4 : i.val < 580 then if h5 : i.val < 578 then if h6 : i.val < 577 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨576, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies576 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨577, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies577 X) else if h6 : i.val < 579 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨578, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies578 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨579, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies579 X) else if h5 : i.val < 582 then if h6 : i.val < 581 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨580, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies580 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨581, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies581 X) else if h6 : i.val < 583 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨582, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies582 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨583, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies583 X) else if h4 : i.val < 588 then if h5 : i.val < 586 then if h6 : i.val < 585 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨584, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies584 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨585, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies585 X) else if h6 : i.val < 587 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨586, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies586 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨587, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies587 X) else if h5 : i.val < 590 then if h6 : i.val < 589 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨588, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies588 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨589, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies589 X) else if h6 : i.val < 591 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨590, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies590 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨591, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies591 X) else if h3 : i.val < 600 then if h4 : i.val < 596 then if h5 : i.val < 594 then if h6 : i.val < 593 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨592, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies592 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨593, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies593 X) else if h6 : i.val < 595 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨594, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies594 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨595, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies595 X) else if h5 : i.val < 598 then if h6 : i.val < 597 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨596, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies596 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨597, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies597 X) else if h6 : i.val < 599 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨598, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies598 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨599, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies599 X) else if h4 : i.val < 604 then if h5 : i.val < 602 then if h6 : i.val < 601 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨600, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies600 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨601, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies601 X) else if h6 : i.val < 603 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨602, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies602 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨603, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies603 X) else if h5 : i.val < 606 then if h6 : i.val < 605 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨604, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies604 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨605, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies605 X) else if h6 : i.val < 607 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨606, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies606 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨607, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies607 X) else if h2 : i.val < 624 then if h3 : i.val < 616 then if h4 : i.val < 612 then if h5 : i.val < 610 then if h6 : i.val < 609 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨608, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies608 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨609, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies609 X) else if h6 : i.val < 611 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨610, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies610 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨611, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies611 X) else if h5 : i.val < 614 then if h6 : i.val < 613 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨612, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies612 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨613, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies613 X) else if h6 : i.val < 615 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨614, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies614 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨615, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies615 X) else if h4 : i.val < 620 then if h5 : i.val < 618 then if h6 : i.val < 617 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨616, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies616 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨617, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies617 X) else if h6 : i.val < 619 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨618, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies618 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨619, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies619 X) else if h5 : i.val < 622 then if h6 : i.val < 621 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨620, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies620 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨621, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies621 X) else if h6 : i.val < 623 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨622, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies622 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨623, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies623 X) else if h3 : i.val < 632 then if h4 : i.val < 628 then if h5 : i.val < 626 then if h6 : i.val < 625 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨624, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies624 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨625, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies625 X) else if h6 : i.val < 627 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨626, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies626 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨627, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies627 X) else if h5 : i.val < 630 then if h6 : i.val < 629 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨628, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies628 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨629, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies629 X) else if h6 : i.val < 631 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨630, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies630 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨631, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies631 X) else if h4 : i.val < 636 then if h5 : i.val < 634 then if h6 : i.val < 633 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨632, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies632 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨633, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies633 X) else if h6 : i.val < 635 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨634, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies634 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨635, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies635 X) else if h5 : i.val < 638 then if h6 : i.val < 637 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨636, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies636 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨637, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies637 X) else if h6 : i.val < 639 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨638, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies638 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨639, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies639 X)
private theorem topology_satisfies_chunk5 (X : Type u) [TopologicalSpace X] (i : Fin 969) (hlo : 640 ≤ i.val) (hhi : i.val < 768) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 704 then if h1 : i.val < 672 then if h2 : i.val < 656 then if h3 : i.val < 648 then if h4 : i.val < 644 then if h5 : i.val < 642 then if h6 : i.val < 641 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨640, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies640 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨641, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies641 X) else if h6 : i.val < 643 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨642, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies642 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨643, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies643 X) else if h5 : i.val < 646 then if h6 : i.val < 645 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨644, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies644 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨645, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies645 X) else if h6 : i.val < 647 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨646, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies646 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨647, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies647 X) else if h4 : i.val < 652 then if h5 : i.val < 650 then if h6 : i.val < 649 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨648, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies648 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨649, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies649 X) else if h6 : i.val < 651 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨650, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies650 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨651, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies651 X) else if h5 : i.val < 654 then if h6 : i.val < 653 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨652, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies652 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨653, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies653 X) else if h6 : i.val < 655 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨654, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies654 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨655, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies655 X) else if h3 : i.val < 664 then if h4 : i.val < 660 then if h5 : i.val < 658 then if h6 : i.val < 657 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨656, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies656 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨657, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies657 X) else if h6 : i.val < 659 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨658, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies658 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨659, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies659 X) else if h5 : i.val < 662 then if h6 : i.val < 661 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨660, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies660 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨661, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies661 X) else if h6 : i.val < 663 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨662, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies662 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨663, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies663 X) else if h4 : i.val < 668 then if h5 : i.val < 666 then if h6 : i.val < 665 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨664, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies664 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨665, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies665 X) else if h6 : i.val < 667 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨666, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies666 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨667, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies667 X) else if h5 : i.val < 670 then if h6 : i.val < 669 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨668, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies668 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨669, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies669 X) else if h6 : i.val < 671 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨670, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies670 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨671, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies671 X) else if h2 : i.val < 688 then if h3 : i.val < 680 then if h4 : i.val < 676 then if h5 : i.val < 674 then if h6 : i.val < 673 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨672, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies672 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨673, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies673 X) else if h6 : i.val < 675 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨674, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies674 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨675, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies675 X) else if h5 : i.val < 678 then if h6 : i.val < 677 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨676, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies676 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨677, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies677 X) else if h6 : i.val < 679 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨678, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies678 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨679, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies679 X) else if h4 : i.val < 684 then if h5 : i.val < 682 then if h6 : i.val < 681 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨680, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies680 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨681, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies681 X) else if h6 : i.val < 683 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨682, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies682 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨683, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies683 X) else if h5 : i.val < 686 then if h6 : i.val < 685 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨684, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies684 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨685, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies685 X) else if h6 : i.val < 687 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨686, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies686 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨687, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies687 X) else if h3 : i.val < 696 then if h4 : i.val < 692 then if h5 : i.val < 690 then if h6 : i.val < 689 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨688, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies688 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨689, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies689 X) else if h6 : i.val < 691 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨690, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies690 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨691, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies691 X) else if h5 : i.val < 694 then if h6 : i.val < 693 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨692, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies692 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨693, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies693 X) else if h6 : i.val < 695 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨694, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies694 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨695, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies695 X) else if h4 : i.val < 700 then if h5 : i.val < 698 then if h6 : i.val < 697 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨696, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies696 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨697, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies697 X) else if h6 : i.val < 699 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨698, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies698 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨699, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies699 X) else if h5 : i.val < 702 then if h6 : i.val < 701 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨700, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies700 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨701, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies701 X) else if h6 : i.val < 703 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨702, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies702 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨703, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies703 X) else if h1 : i.val < 736 then if h2 : i.val < 720 then if h3 : i.val < 712 then if h4 : i.val < 708 then if h5 : i.val < 706 then if h6 : i.val < 705 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨704, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies704 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨705, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies705 X) else if h6 : i.val < 707 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨706, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies706 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨707, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies707 X) else if h5 : i.val < 710 then if h6 : i.val < 709 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨708, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies708 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨709, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies709 X) else if h6 : i.val < 711 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨710, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies710 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨711, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies711 X) else if h4 : i.val < 716 then if h5 : i.val < 714 then if h6 : i.val < 713 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨712, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies712 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨713, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies713 X) else if h6 : i.val < 715 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨714, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies714 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨715, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies715 X) else if h5 : i.val < 718 then if h6 : i.val < 717 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨716, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies716 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨717, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies717 X) else if h6 : i.val < 719 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨718, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies718 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨719, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies719 X) else if h3 : i.val < 728 then if h4 : i.val < 724 then if h5 : i.val < 722 then if h6 : i.val < 721 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨720, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies720 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨721, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies721 X) else if h6 : i.val < 723 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨722, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies722 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨723, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies723 X) else if h5 : i.val < 726 then if h6 : i.val < 725 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨724, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies724 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨725, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies725 X) else if h6 : i.val < 727 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨726, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies726 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨727, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies727 X) else if h4 : i.val < 732 then if h5 : i.val < 730 then if h6 : i.val < 729 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨728, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies728 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨729, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies729 X) else if h6 : i.val < 731 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨730, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies730 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨731, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies731 X) else if h5 : i.val < 734 then if h6 : i.val < 733 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨732, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies732 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨733, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies733 X) else if h6 : i.val < 735 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨734, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies734 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨735, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies735 X) else if h2 : i.val < 752 then if h3 : i.val < 744 then if h4 : i.val < 740 then if h5 : i.val < 738 then if h6 : i.val < 737 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨736, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies736 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨737, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies737 X) else if h6 : i.val < 739 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨738, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies738 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨739, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies739 X) else if h5 : i.val < 742 then if h6 : i.val < 741 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨740, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies740 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨741, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies741 X) else if h6 : i.val < 743 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨742, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies742 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨743, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies743 X) else if h4 : i.val < 748 then if h5 : i.val < 746 then if h6 : i.val < 745 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨744, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies744 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨745, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies745 X) else if h6 : i.val < 747 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨746, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies746 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨747, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies747 X) else if h5 : i.val < 750 then if h6 : i.val < 749 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨748, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies748 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨749, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies749 X) else if h6 : i.val < 751 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨750, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies750 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨751, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies751 X) else if h3 : i.val < 760 then if h4 : i.val < 756 then if h5 : i.val < 754 then if h6 : i.val < 753 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨752, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies752 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨753, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies753 X) else if h6 : i.val < 755 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨754, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies754 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨755, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies755 X) else if h5 : i.val < 758 then if h6 : i.val < 757 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨756, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies756 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨757, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies757 X) else if h6 : i.val < 759 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨758, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies758 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨759, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies759 X) else if h4 : i.val < 764 then if h5 : i.val < 762 then if h6 : i.val < 761 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨760, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies760 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨761, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies761 X) else if h6 : i.val < 763 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨762, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies762 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨763, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies763 X) else if h5 : i.val < 766 then if h6 : i.val < 765 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨764, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies764 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨765, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies765 X) else if h6 : i.val < 767 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨766, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies766 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨767, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies767 X)
private theorem topology_satisfies_chunk6 (X : Type u) [TopologicalSpace X] (i : Fin 969) (hlo : 768 ≤ i.val) (hhi : i.val < 896) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 832 then if h1 : i.val < 800 then if h2 : i.val < 784 then if h3 : i.val < 776 then if h4 : i.val < 772 then if h5 : i.val < 770 then if h6 : i.val < 769 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨768, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies768 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨769, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies769 X) else if h6 : i.val < 771 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨770, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies770 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨771, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies771 X) else if h5 : i.val < 774 then if h6 : i.val < 773 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨772, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies772 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨773, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies773 X) else if h6 : i.val < 775 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨774, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies774 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨775, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies775 X) else if h4 : i.val < 780 then if h5 : i.val < 778 then if h6 : i.val < 777 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨776, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies776 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨777, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies777 X) else if h6 : i.val < 779 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨778, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies778 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨779, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies779 X) else if h5 : i.val < 782 then if h6 : i.val < 781 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨780, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies780 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨781, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies781 X) else if h6 : i.val < 783 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨782, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies782 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨783, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies783 X) else if h3 : i.val < 792 then if h4 : i.val < 788 then if h5 : i.val < 786 then if h6 : i.val < 785 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨784, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies784 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨785, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies785 X) else if h6 : i.val < 787 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨786, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies786 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨787, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies787 X) else if h5 : i.val < 790 then if h6 : i.val < 789 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨788, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies788 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨789, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies789 X) else if h6 : i.val < 791 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨790, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies790 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨791, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies791 X) else if h4 : i.val < 796 then if h5 : i.val < 794 then if h6 : i.val < 793 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨792, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies792 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨793, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies793 X) else if h6 : i.val < 795 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨794, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies794 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨795, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies795 X) else if h5 : i.val < 798 then if h6 : i.val < 797 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨796, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies796 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨797, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies797 X) else if h6 : i.val < 799 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨798, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies798 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨799, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies799 X) else if h2 : i.val < 816 then if h3 : i.val < 808 then if h4 : i.val < 804 then if h5 : i.val < 802 then if h6 : i.val < 801 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨800, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies800 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨801, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies801 X) else if h6 : i.val < 803 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨802, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies802 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨803, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies803 X) else if h5 : i.val < 806 then if h6 : i.val < 805 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨804, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies804 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨805, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies805 X) else if h6 : i.val < 807 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨806, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies806 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨807, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies807 X) else if h4 : i.val < 812 then if h5 : i.val < 810 then if h6 : i.val < 809 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨808, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies808 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨809, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies809 X) else if h6 : i.val < 811 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨810, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies810 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨811, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies811 X) else if h5 : i.val < 814 then if h6 : i.val < 813 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨812, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies812 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨813, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies813 X) else if h6 : i.val < 815 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨814, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies814 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨815, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies815 X) else if h3 : i.val < 824 then if h4 : i.val < 820 then if h5 : i.val < 818 then if h6 : i.val < 817 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨816, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies816 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨817, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies817 X) else if h6 : i.val < 819 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨818, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies818 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨819, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies819 X) else if h5 : i.val < 822 then if h6 : i.val < 821 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨820, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies820 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨821, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies821 X) else if h6 : i.val < 823 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨822, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies822 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨823, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies823 X) else if h4 : i.val < 828 then if h5 : i.val < 826 then if h6 : i.val < 825 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨824, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies824 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨825, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies825 X) else if h6 : i.val < 827 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨826, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies826 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨827, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies827 X) else if h5 : i.val < 830 then if h6 : i.val < 829 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨828, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies828 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨829, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies829 X) else if h6 : i.val < 831 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨830, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies830 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨831, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies831 X) else if h1 : i.val < 864 then if h2 : i.val < 848 then if h3 : i.val < 840 then if h4 : i.val < 836 then if h5 : i.val < 834 then if h6 : i.val < 833 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨832, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies832 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨833, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies833 X) else if h6 : i.val < 835 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨834, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies834 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨835, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies835 X) else if h5 : i.val < 838 then if h6 : i.val < 837 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨836, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies836 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨837, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies837 X) else if h6 : i.val < 839 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨838, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies838 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨839, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies839 X) else if h4 : i.val < 844 then if h5 : i.val < 842 then if h6 : i.val < 841 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨840, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies840 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨841, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies841 X) else if h6 : i.val < 843 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨842, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies842 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨843, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies843 X) else if h5 : i.val < 846 then if h6 : i.val < 845 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨844, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies844 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨845, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies845 X) else if h6 : i.val < 847 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨846, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies846 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨847, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies847 X) else if h3 : i.val < 856 then if h4 : i.val < 852 then if h5 : i.val < 850 then if h6 : i.val < 849 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨848, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies848 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨849, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies849 X) else if h6 : i.val < 851 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨850, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies850 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨851, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies851 X) else if h5 : i.val < 854 then if h6 : i.val < 853 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨852, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies852 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨853, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies853 X) else if h6 : i.val < 855 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨854, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies854 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨855, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies855 X) else if h4 : i.val < 860 then if h5 : i.val < 858 then if h6 : i.val < 857 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨856, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies856 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨857, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies857 X) else if h6 : i.val < 859 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨858, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies858 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨859, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies859 X) else if h5 : i.val < 862 then if h6 : i.val < 861 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨860, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies860 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨861, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies861 X) else if h6 : i.val < 863 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨862, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies862 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨863, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies863 X) else if h2 : i.val < 880 then if h3 : i.val < 872 then if h4 : i.val < 868 then if h5 : i.val < 866 then if h6 : i.val < 865 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨864, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies864 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨865, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies865 X) else if h6 : i.val < 867 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨866, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies866 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨867, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies867 X) else if h5 : i.val < 870 then if h6 : i.val < 869 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨868, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies868 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨869, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies869 X) else if h6 : i.val < 871 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨870, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies870 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨871, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies871 X) else if h4 : i.val < 876 then if h5 : i.val < 874 then if h6 : i.val < 873 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨872, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies872 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨873, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies873 X) else if h6 : i.val < 875 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨874, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies874 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨875, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies875 X) else if h5 : i.val < 878 then if h6 : i.val < 877 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨876, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies876 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨877, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies877 X) else if h6 : i.val < 879 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨878, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies878 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨879, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies879 X) else if h3 : i.val < 888 then if h4 : i.val < 884 then if h5 : i.val < 882 then if h6 : i.val < 881 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨880, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies880 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨881, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies881 X) else if h6 : i.val < 883 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨882, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies882 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨883, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies883 X) else if h5 : i.val < 886 then if h6 : i.val < 885 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨884, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies884 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨885, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies885 X) else if h6 : i.val < 887 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨886, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies886 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨887, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies887 X) else if h4 : i.val < 892 then if h5 : i.val < 890 then if h6 : i.val < 889 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨888, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies888 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨889, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies889 X) else if h6 : i.val < 891 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨890, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies890 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨891, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies891 X) else if h5 : i.val < 894 then if h6 : i.val < 893 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨892, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies892 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨893, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies893 X) else if h6 : i.val < 895 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨894, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies894 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨895, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies895 X)
private theorem topology_satisfies_chunk7 (X : Type u) [TopologicalSpace X] (h_amb_0 : T0Space X) (i : Fin 969) (hlo : 896 ≤ i.val) (hhi : i.val < 969) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 932 then if h1 : i.val < 914 then if h2 : i.val < 905 then if h3 : i.val < 900 then if h4 : i.val < 898 then if h5 : i.val < 897 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) hlo) : i = ⟨896, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies896 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨897, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies897 X) else if h5 : i.val < 899 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨898, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies898 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h5)) : i = ⟨899, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies899 X) else if h4 : i.val < 902 then if h5 : i.val < 901 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨900, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies900 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨901, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies901 X) else if h5 : i.val < 903 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨902, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies902 X) else if h6 : i.val < 904 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨903, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies903 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨904, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies904 X) else if h3 : i.val < 909 then if h4 : i.val < 907 then if h5 : i.val < 906 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨905, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies905 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨906, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies906 X) else if h5 : i.val < 908 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨907, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies907 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h5)) : i = ⟨908, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies908 X) else if h4 : i.val < 911 then if h5 : i.val < 910 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨909, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies909 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨910, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies910 X) else if h5 : i.val < 912 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨911, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies911 X) else if h6 : i.val < 913 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨912, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies912 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨913, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies913 X) else if h2 : i.val < 923 then if h3 : i.val < 918 then if h4 : i.val < 916 then if h5 : i.val < 915 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h1)) : i = ⟨914, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies914 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨915, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies915 X) else if h5 : i.val < 917 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨916, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies916 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h5)) : i = ⟨917, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies917 X) else if h4 : i.val < 920 then if h5 : i.val < 919 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨918, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies918 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨919, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies919 X) else if h5 : i.val < 921 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨920, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies920 X) else if h6 : i.val < 922 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨921, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies921 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨922, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies922 X) else if h3 : i.val < 927 then if h4 : i.val < 925 then if h5 : i.val < 924 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨923, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies923 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨924, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies924 X) else if h5 : i.val < 926 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨925, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies925 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h5)) : i = ⟨926, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies926 X) else if h4 : i.val < 929 then if h5 : i.val < 928 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨927, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies927 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨928, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies928 X) else if h5 : i.val < 930 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨929, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies929 X) else if h6 : i.val < 931 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨930, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies930 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨931, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies931 X) else if h1 : i.val < 950 then if h2 : i.val < 941 then if h3 : i.val < 936 then if h4 : i.val < 934 then if h5 : i.val < 933 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h0)) : i = ⟨932, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies932 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨933, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies933 X) else if h5 : i.val < 935 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨934, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies934 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h5)) : i = ⟨935, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies935 X) else if h4 : i.val < 938 then if h5 : i.val < 937 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨936, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies936 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨937, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies937 X) else if h5 : i.val < 939 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨938, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies938 X) else if h6 : i.val < 940 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨939, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies939 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨940, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies940 X) else if h3 : i.val < 945 then if h4 : i.val < 943 then if h5 : i.val < 942 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨941, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies941 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨942, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies942 X) else if h5 : i.val < 944 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨943, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies943 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h5)) : i = ⟨944, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies944 X) else if h4 : i.val < 947 then if h5 : i.val < 946 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨945, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies945 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨946, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies946 X) else if h5 : i.val < 948 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨947, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies947 X) else if h6 : i.val < 949 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨948, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies948 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨949, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies949 X) else if h2 : i.val < 959 then if h3 : i.val < 954 then if h4 : i.val < 952 then if h5 : i.val < 951 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h1)) : i = ⟨950, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies950 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨951, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies951 X) else if h5 : i.val < 953 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨952, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies952 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h5)) : i = ⟨953, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies953 X) else if h4 : i.val < 956 then if h5 : i.val < 955 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨954, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies954 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨955, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies955 X) else if h5 : i.val < 957 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨956, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies956 X) else if h6 : i.val < 958 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨957, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies957 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨958, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies958 X) else if h3 : i.val < 964 then if h4 : i.val < 961 then if h5 : i.val < 960 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨959, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies959 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨960, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies960 X) else if h5 : i.val < 962 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨961, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies961 X) else if h6 : i.val < 963 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨962, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies962 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨963, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies963 X) else if h4 : i.val < 966 then if h5 : i.val < 965 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨964, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies964 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨965, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies965 X) else if h5 : i.val < 967 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨966, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies966 X) else if h6 : i.val < 968 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨967, of_decide_eq_true rfl⟩).symm (TopologyByExample.Generated.StudyTheory.satisfies967 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨968, of_decide_eq_true rfl⟩).symm (satisfies968 X h_amb_0)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem topology_satisfies (X : Type u) [TopologicalSpace X] (h_amb_0 : T0Space X) : ∀ i, Satisfies (clauses i) (topologyRow X) := fun i ↦
  if h0 : i.val < 512 then if h1 : i.val < 256 then if h2 : i.val < 128 then topology_satisfies_chunk0 X i (Nat.zero_le _) h2 else topology_satisfies_chunk1 X i (Nat.not_lt.mp h2) h1 else if h2 : i.val < 384 then topology_satisfies_chunk2 X i (Nat.not_lt.mp h1) h2 else topology_satisfies_chunk3 X i (Nat.not_lt.mp h2) h0 else if h1 : i.val < 768 then if h2 : i.val < 640 then topology_satisfies_chunk4 X i (Nat.not_lt.mp h0) h2 else topology_satisfies_chunk5 X i (Nat.not_lt.mp h2) h1 else if h2 : i.val < 896 then topology_satisfies_chunk6 X i (Nat.not_lt.mp h1) h2 else topology_satisfies_chunk7 X h_amb_0 i (Nat.not_lt.mp h2) i.isLt
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem topology_coverage (X : Type u) [TopologicalSpace X] (h_amb_0 : T0Space X) : ∃ j, (fun i ↦ topologyRow X (projection i)) = candidates j :=
  coverage (topologyRow X) (topology_satisfies X h_amb_0)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
assert_standard_axioms topology_coverage
end TopologyByExample.Slices.NonHausdorffDomainTheory.Candidates
