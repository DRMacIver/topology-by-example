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
namespace TopologyByExample.Slices.NonHausdorffDomainTheory.Candidates
@[expose] section
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 0 of `rowValue` covering candidate indices `0` to `127`. -/
def rowValueChunk0 (i : Fin 1510) : Nat := (if i.val < 64 then (if i.val < 32 then (if i.val < 16 then (if i.val < 8 then (if i.val < 4 then (if i.val < 2 then (if i.val < 1 then 0 else 4194304) else (if i.val < 3 then 1048576 else 5242880)) else (if i.val < 6 then (if i.val < 5 then 3145728 else 7340032) else (if i.val < 7 then 524288 else 4718592))) else (if i.val < 12 then (if i.val < 10 then (if i.val < 9 then 3670016 else 7864320) else (if i.val < 11 then 32768 else 4227072)) else (if i.val < 14 then (if i.val < 13 then 1081344 else 5275648) else (if i.val < 15 then 3178496 else 7372800)))) else (if i.val < 24 then (if i.val < 20 then (if i.val < 18 then (if i.val < 17 then 557056 else 4751360) else (if i.val < 19 then 3702784 else 7897088)) else (if i.val < 22 then (if i.val < 21 then 4096 else 4198400) else (if i.val < 23 then 1052672 else 5246976))) else (if i.val < 28 then (if i.val < 26 then (if i.val < 25 then 3149824 else 7344128) else (if i.val < 27 then 528384 else 4722688)) else (if i.val < 30 then (if i.val < 29 then 3674112 else 7868416) else (if i.val < 31 then 36864 else 4231168))))) else (if i.val < 48 then (if i.val < 40 then (if i.val < 36 then (if i.val < 34 then (if i.val < 33 then 1085440 else 5279744) else (if i.val < 35 then 3182592 else 7376896)) else (if i.val < 38 then (if i.val < 37 then 561152 else 4755456) else (if i.val < 39 then 3706880 else 7901184))) else (if i.val < 44 then (if i.val < 42 then (if i.val < 41 then 2048 else 4196352) else (if i.val < 43 then 1050624 else 5244928)) else (if i.val < 46 then (if i.val < 45 then 3147776 else 7342080) else (if i.val < 47 then 526336 else 4720640)))) else (if i.val < 56 then (if i.val < 52 then (if i.val < 50 then (if i.val < 49 then 3672064 else 7866368) else (if i.val < 51 then 34816 else 4229120)) else (if i.val < 54 then (if i.val < 53 then 1083392 else 5277696) else (if i.val < 55 then 3180544 else 7374848))) else (if i.val < 60 then (if i.val < 58 then (if i.val < 57 then 559104 else 4753408) else (if i.val < 59 then 3704832 else 7899136)) else (if i.val < 62 then (if i.val < 61 then 10240 else 4204544) else (if i.val < 63 then 1058816 else 5253120)))))) else (if i.val < 96 then (if i.val < 80 then (if i.val < 72 then (if i.val < 68 then (if i.val < 66 then (if i.val < 65 then 3155968 else 7350272) else (if i.val < 67 then 534528 else 4728832)) else (if i.val < 70 then (if i.val < 69 then 3680256 else 7874560) else (if i.val < 71 then 43008 else 4237312))) else (if i.val < 76 then (if i.val < 74 then (if i.val < 73 then 1091584 else 5285888) else (if i.val < 75 then 3188736 else 7383040)) else (if i.val < 78 then (if i.val < 77 then 567296 else 4761600) else (if i.val < 79 then 3713024 else 7907328)))) else (if i.val < 88 then (if i.val < 84 then (if i.val < 82 then (if i.val < 81 then 26624 else 4220928) else (if i.val < 83 then 1075200 else 5269504)) else (if i.val < 86 then (if i.val < 85 then 3172352 else 7366656) else (if i.val < 87 then 550912 else 4745216))) else (if i.val < 92 then (if i.val < 90 then (if i.val < 89 then 3696640 else 7890944) else (if i.val < 91 then 59392 else 4253696)) else (if i.val < 94 then (if i.val < 93 then 1107968 else 5302272) else (if i.val < 95 then 3205120 else 7399424))))) else (if i.val < 112 then (if i.val < 104 then (if i.val < 100 then (if i.val < 98 then (if i.val < 97 then 583680 else 4777984) else (if i.val < 99 then 3729408 else 7923712)) else (if i.val < 102 then (if i.val < 101 then 6144 else 4200448) else (if i.val < 103 then 1054720 else 5249024))) else (if i.val < 108 then (if i.val < 106 then (if i.val < 105 then 3151872 else 7346176) else (if i.val < 107 then 530432 else 4724736)) else (if i.val < 110 then (if i.val < 109 then 3676160 else 7870464) else (if i.val < 111 then 38912 else 4233216)))) else (if i.val < 120 then (if i.val < 116 then (if i.val < 114 then (if i.val < 113 then 1087488 else 5281792) else (if i.val < 115 then 3184640 else 7378944)) else (if i.val < 118 then (if i.val < 117 then 563200 else 4757504) else (if i.val < 119 then 3708928 else 7903232))) else (if i.val < 124 then (if i.val < 122 then (if i.val < 121 then 14336 else 4208640) else (if i.val < 123 then 1062912 else 5257216)) else (if i.val < 126 then (if i.val < 125 then 3160064 else 7354368) else (if i.val < 127 then 538624 else 4732928)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 1 of `rowValue` covering candidate indices `128` to `255`. -/
def rowValueChunk1 (i : Fin 1510) : Nat := (if i.val < 192 then (if i.val < 160 then (if i.val < 144 then (if i.val < 136 then (if i.val < 132 then (if i.val < 130 then (if i.val < 129 then 3684352 else 7878656) else (if i.val < 131 then 47104 else 4241408)) else (if i.val < 134 then (if i.val < 133 then 1095680 else 5289984) else (if i.val < 135 then 3192832 else 7387136))) else (if i.val < 140 then (if i.val < 138 then (if i.val < 137 then 571392 else 4765696) else (if i.val < 139 then 3717120 else 7911424)) else (if i.val < 142 then (if i.val < 141 then 30720 else 4225024) else (if i.val < 143 then 1079296 else 5273600)))) else (if i.val < 152 then (if i.val < 148 then (if i.val < 146 then (if i.val < 145 then 3176448 else 7370752) else (if i.val < 147 then 555008 else 4749312)) else (if i.val < 150 then (if i.val < 149 then 3700736 else 7895040) else (if i.val < 151 then 63488 else 4257792))) else (if i.val < 156 then (if i.val < 154 then (if i.val < 153 then 1112064 else 5306368) else (if i.val < 155 then 3209216 else 7403520)) else (if i.val < 158 then (if i.val < 157 then 587776 else 4782080) else (if i.val < 159 then 3733504 else 7927808))))) else (if i.val < 176 then (if i.val < 168 then (if i.val < 164 then (if i.val < 162 then (if i.val < 161 then 129024 else 4323328) else (if i.val < 163 then 1177600 else 5371904)) else (if i.val < 166 then (if i.val < 165 then 653312 else 4847616) else (if i.val < 167 then 3799040 else 7993344))) else (if i.val < 172 then (if i.val < 170 then (if i.val < 169 then 11264 else 4205568) else (if i.val < 171 then 1059840 else 5254144)) else (if i.val < 174 then (if i.val < 173 then 3156992 else 7351296) else (if i.val < 175 then 3681280 else 7875584)))) else (if i.val < 184 then (if i.val < 180 then (if i.val < 178 then (if i.val < 177 then 44032 else 4238336) else (if i.val < 179 then 1092608 else 5286912)) else (if i.val < 182 then (if i.val < 181 then 3189760 else 7384064) else (if i.val < 183 then 3714048 else 7908352))) else (if i.val < 188 then (if i.val < 186 then (if i.val < 185 then 15360 else 4209664) else (if i.val < 187 then 1063936 else 5258240)) else (if i.val < 190 then (if i.val < 189 then 3161088 else 7355392) else (if i.val < 191 then 3685376 else 7879680)))))) else (if i.val < 224 then (if i.val < 208 then (if i.val < 200 then (if i.val < 196 then (if i.val < 194 then (if i.val < 193 then 48128 else 4242432) else (if i.val < 195 then 1096704 else 5291008)) else (if i.val < 198 then (if i.val < 197 then 3193856 else 7388160) else (if i.val < 199 then 3718144 else 7912448))) else (if i.val < 204 then (if i.val < 202 then (if i.val < 201 then 28160 else 4222464) else (if i.val < 203 then 1076736 else 5271040)) else (if i.val < 206 then (if i.val < 205 then 3173888 else 7368192) else (if i.val < 207 then 3698176 else 7892480)))) else (if i.val < 216 then (if i.val < 212 then (if i.val < 210 then (if i.val < 209 then 60928 else 4255232) else (if i.val < 211 then 1109504 else 5303808)) else (if i.val < 214 then (if i.val < 213 then 3206656 else 7400960) else (if i.val < 215 then 3730944 else 7925248))) else (if i.val < 220 then (if i.val < 218 then (if i.val < 217 then 32256 else 4226560) else (if i.val < 219 then 1080832 else 5275136)) else (if i.val < 222 then (if i.val < 221 then 3177984 else 7372288) else (if i.val < 223 then 3702272 else 7896576))))) else (if i.val < 240 then (if i.val < 232 then (if i.val < 228 then (if i.val < 226 then (if i.val < 225 then 65024 else 4259328) else (if i.val < 227 then 1113600 else 5307904)) else (if i.val < 230 then (if i.val < 229 then 3210752 else 7405056) else (if i.val < 231 then 3735040 else 7929344))) else (if i.val < 236 then (if i.val < 234 then (if i.val < 233 then 130560 else 4324864) else (if i.val < 235 then 1179136 else 5373440)) else (if i.val < 238 then (if i.val < 237 then 3800576 else 7994880) else (if i.val < 239 then 256 else 4194560)))) else (if i.val < 248 then (if i.val < 244 then (if i.val < 242 then (if i.val < 241 then 1048832 else 5243136) else (if i.val < 243 then 3145984 else 7340288)) else (if i.val < 246 then (if i.val < 245 then 524544 else 4718848) else (if i.val < 247 then 33024 else 4227328))) else (if i.val < 252 then (if i.val < 250 then (if i.val < 249 then 1081600 else 5275904) else (if i.val < 251 then 3178752 else 7373056)) else (if i.val < 254 then (if i.val < 253 then 557312 else 4751616) else (if i.val < 255 then 4352 else 4198656)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 2 of `rowValue` covering candidate indices `256` to `383`. -/
def rowValueChunk2 (i : Fin 1510) : Nat := (if i.val < 320 then (if i.val < 288 then (if i.val < 272 then (if i.val < 264 then (if i.val < 260 then (if i.val < 258 then (if i.val < 257 then 1052928 else 5247232) else (if i.val < 259 then 3150080 else 7344384)) else (if i.val < 262 then (if i.val < 261 then 528640 else 4722944) else (if i.val < 263 then 37120 else 4231424))) else (if i.val < 268 then (if i.val < 266 then (if i.val < 265 then 1085696 else 5280000) else (if i.val < 267 then 3182848 else 7377152)) else (if i.val < 270 then (if i.val < 269 then 561408 else 4755712) else (if i.val < 271 then 2304 else 4196608)))) else (if i.val < 280 then (if i.val < 276 then (if i.val < 274 then (if i.val < 273 then 1050880 else 5245184) else (if i.val < 275 then 3148032 else 7342336)) else (if i.val < 278 then (if i.val < 277 then 35072 else 4229376) else (if i.val < 279 then 1083648 else 5277952))) else (if i.val < 284 then (if i.val < 282 then (if i.val < 281 then 3180800 else 7375104) else (if i.val < 283 then 10496 else 4204800)) else (if i.val < 286 then (if i.val < 285 then 1059072 else 5253376) else (if i.val < 287 then 3156224 else 7350528))))) else (if i.val < 304 then (if i.val < 296 then (if i.val < 292 then (if i.val < 290 then (if i.val < 289 then 3680512 else 7874816) else (if i.val < 291 then 43264 else 4237568)) else (if i.val < 294 then (if i.val < 293 then 1091840 else 5286144) else (if i.val < 295 then 3188992 else 7383296))) else (if i.val < 300 then (if i.val < 298 then (if i.val < 297 then 3713280 else 7907584) else (if i.val < 299 then 26880 else 4221184)) else (if i.val < 302 then (if i.val < 301 then 1075456 else 5269760) else (if i.val < 303 then 3172608 else 7366912)))) else (if i.val < 312 then (if i.val < 308 then (if i.val < 306 then (if i.val < 305 then 3696896 else 7891200) else (if i.val < 307 then 59648 else 4253952)) else (if i.val < 310 then (if i.val < 309 then 1108224 else 5302528) else (if i.val < 311 then 3205376 else 7399680))) else (if i.val < 316 then (if i.val < 314 then (if i.val < 313 then 3729664 else 7923968) else (if i.val < 315 then 6400 else 4200704)) else (if i.val < 318 then (if i.val < 317 then 1054976 else 5249280) else (if i.val < 319 then 3152128 else 7346432)))))) else (if i.val < 352 then (if i.val < 336 then (if i.val < 328 then (if i.val < 324 then (if i.val < 322 then (if i.val < 321 then 39168 else 4233472) else (if i.val < 323 then 1087744 else 5282048)) else (if i.val < 326 then (if i.val < 325 then 3184896 else 7379200) else (if i.val < 327 then 14592 else 4208896))) else (if i.val < 332 then (if i.val < 330 then (if i.val < 329 then 1063168 else 5257472) else (if i.val < 331 then 3160320 else 7354624)) else (if i.val < 334 then (if i.val < 333 then 3684608 else 7878912) else (if i.val < 335 then 47360 else 4241664)))) else (if i.val < 344 then (if i.val < 340 then (if i.val < 338 then (if i.val < 337 then 1095936 else 5290240) else (if i.val < 339 then 3193088 else 7387392)) else (if i.val < 342 then (if i.val < 341 then 3717376 else 7911680) else (if i.val < 343 then 30976 else 4225280))) else (if i.val < 348 then (if i.val < 346 then (if i.val < 345 then 1079552 else 5273856) else (if i.val < 347 then 3176704 else 7371008)) else (if i.val < 350 then (if i.val < 349 then 3700992 else 7895296) else (if i.val < 351 then 63744 else 4258048))))) else (if i.val < 368 then (if i.val < 360 then (if i.val < 356 then (if i.val < 354 then (if i.val < 353 then 1112320 else 5306624) else (if i.val < 355 then 3209472 else 7403776)) else (if i.val < 358 then (if i.val < 357 then 3733760 else 7928064) else (if i.val < 359 then 129280 else 4323584))) else (if i.val < 364 then (if i.val < 362 then (if i.val < 361 then 1177856 else 5372160) else (if i.val < 363 then 3799296 else 7993600)) else (if i.val < 366 then (if i.val < 365 then 11520 else 4205824) else (if i.val < 367 then 1060096 else 5254400)))) else (if i.val < 376 then (if i.val < 372 then (if i.val < 370 then (if i.val < 369 then 3157248 else 7351552) else (if i.val < 371 then 3681536 else 7875840)) else (if i.val < 374 then (if i.val < 373 then 44288 else 4238592) else (if i.val < 375 then 1092864 else 5287168))) else (if i.val < 380 then (if i.val < 378 then (if i.val < 377 then 3190016 else 7384320) else (if i.val < 379 then 3714304 else 7908608)) else (if i.val < 382 then (if i.val < 381 then 15616 else 4209920) else (if i.val < 383 then 1064192 else 5258496)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 3 of `rowValue` covering candidate indices `384` to `511`. -/
def rowValueChunk3 (i : Fin 1510) : Nat := (if i.val < 448 then (if i.val < 416 then (if i.val < 400 then (if i.val < 392 then (if i.val < 388 then (if i.val < 386 then (if i.val < 385 then 3161344 else 7355648) else (if i.val < 387 then 3685632 else 7879936)) else (if i.val < 390 then (if i.val < 389 then 48384 else 4242688) else (if i.val < 391 then 1096960 else 5291264))) else (if i.val < 396 then (if i.val < 394 then (if i.val < 393 then 3194112 else 7388416) else (if i.val < 395 then 3718400 else 7912704)) else (if i.val < 398 then (if i.val < 397 then 28416 else 4222720) else (if i.val < 399 then 1076992 else 5271296)))) else (if i.val < 408 then (if i.val < 404 then (if i.val < 402 then (if i.val < 401 then 3174144 else 7368448) else (if i.val < 403 then 3698432 else 7892736)) else (if i.val < 406 then (if i.val < 405 then 61184 else 4255488) else (if i.val < 407 then 1109760 else 5304064))) else (if i.val < 412 then (if i.val < 410 then (if i.val < 409 then 3206912 else 7401216) else (if i.val < 411 then 3731200 else 7925504)) else (if i.val < 414 then (if i.val < 413 then 32512 else 4226816) else (if i.val < 415 then 1081088 else 5275392))))) else (if i.val < 432 then (if i.val < 424 then (if i.val < 420 then (if i.val < 418 then (if i.val < 417 then 3178240 else 7372544) else (if i.val < 419 then 3702528 else 7896832)) else (if i.val < 422 then (if i.val < 421 then 65280 else 4259584) else (if i.val < 423 then 1113856 else 5308160))) else (if i.val < 428 then (if i.val < 426 then (if i.val < 425 then 3211008 else 7405312) else (if i.val < 427 then 3735296 else 7929600)) else (if i.val < 430 then (if i.val < 429 then 130816 else 4325120) else (if i.val < 431 then 1179392 else 5373696)))) else (if i.val < 440 then (if i.val < 436 then (if i.val < 434 then (if i.val < 433 then 3800832 else 7995136) else (if i.val < 435 then 16 else 4194320)) else (if i.val < 438 then (if i.val < 437 then 1048592 else 5242896) else (if i.val < 439 then 3145744 else 7340048))) else (if i.val < 444 then (if i.val < 442 then (if i.val < 441 then 524304 else 4718608) else (if i.val < 443 then 3670032 else 7864336)) else (if i.val < 446 then (if i.val < 445 then 32784 else 4227088) else (if i.val < 447 then 1081360 else 5275664)))))) else (if i.val < 480 then (if i.val < 464 then (if i.val < 456 then (if i.val < 452 then (if i.val < 450 then (if i.val < 449 then 3178512 else 7372816) else (if i.val < 451 then 557072 else 4751376)) else (if i.val < 454 then (if i.val < 453 then 3702800 else 7897104) else (if i.val < 455 then 4112 else 4198416))) else (if i.val < 460 then (if i.val < 458 then (if i.val < 457 then 1052688 else 5246992) else (if i.val < 459 then 3149840 else 7344144)) else (if i.val < 462 then (if i.val < 461 then 528400 else 4722704) else (if i.val < 463 then 3674128 else 7868432)))) else (if i.val < 472 then (if i.val < 468 then (if i.val < 466 then (if i.val < 465 then 36880 else 4231184) else (if i.val < 467 then 1085456 else 5279760)) else (if i.val < 470 then (if i.val < 469 then 3182608 else 7376912) else (if i.val < 471 then 561168 else 4755472))) else (if i.val < 476 then (if i.val < 474 then (if i.val < 473 then 3706896 else 7901200) else (if i.val < 475 then 2064 else 4196368)) else (if i.val < 478 then (if i.val < 477 then 1050640 else 5244944) else (if i.val < 479 then 3147792 else 7342096))))) else (if i.val < 496 then (if i.val < 488 then (if i.val < 484 then (if i.val < 482 then (if i.val < 481 then 526352 else 4720656) else (if i.val < 483 then 3672080 else 7866384)) else (if i.val < 486 then (if i.val < 485 then 34832 else 4229136) else (if i.val < 487 then 10256 else 4204560))) else (if i.val < 492 then (if i.val < 490 then (if i.val < 489 then 1058832 else 5253136) else (if i.val < 491 then 3155984 else 7350288)) else (if i.val < 494 then (if i.val < 493 then 534544 else 4728848) else (if i.val < 495 then 3680272 else 7874576)))) else (if i.val < 504 then (if i.val < 500 then (if i.val < 498 then (if i.val < 497 then 43024 else 4237328) else (if i.val < 499 then 1091600 else 5285904)) else (if i.val < 502 then (if i.val < 501 then 3188752 else 7383056) else (if i.val < 503 then 26640 else 4220944))) else (if i.val < 508 then (if i.val < 506 then (if i.val < 505 then 1075216 else 5269520) else (if i.val < 507 then 3172368 else 7366672)) else (if i.val < 510 then (if i.val < 509 then 550928 else 4745232) else (if i.val < 511 then 3696656 else 7890960)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 4 of `rowValue` covering candidate indices `512` to `639`. -/
def rowValueChunk4 (i : Fin 1510) : Nat := (if i.val < 576 then (if i.val < 544 then (if i.val < 528 then (if i.val < 520 then (if i.val < 516 then (if i.val < 514 then (if i.val < 513 then 59408 else 4253712) else (if i.val < 515 then 1107984 else 5302288)) else (if i.val < 518 then (if i.val < 517 then 3205136 else 7399440) else (if i.val < 519 then 583696 else 4778000))) else (if i.val < 524 then (if i.val < 522 then (if i.val < 521 then 3729424 else 7923728) else (if i.val < 523 then 6160 else 4200464)) else (if i.val < 526 then (if i.val < 525 then 1054736 else 5249040) else (if i.val < 527 then 3151888 else 7346192)))) else (if i.val < 536 then (if i.val < 532 then (if i.val < 530 then (if i.val < 529 then 530448 else 4724752) else (if i.val < 531 then 3676176 else 7870480)) else (if i.val < 534 then (if i.val < 533 then 38928 else 4233232) else (if i.val < 535 then 14352 else 4208656))) else (if i.val < 540 then (if i.val < 538 then (if i.val < 537 then 1062928 else 5257232) else (if i.val < 539 then 3160080 else 7354384)) else (if i.val < 542 then (if i.val < 541 then 538640 else 4732944) else (if i.val < 543 then 3684368 else 7878672))))) else (if i.val < 560 then (if i.val < 552 then (if i.val < 548 then (if i.val < 546 then (if i.val < 545 then 47120 else 4241424) else (if i.val < 547 then 1095696 else 5290000)) else (if i.val < 550 then (if i.val < 549 then 3192848 else 7387152) else (if i.val < 551 then 30736 else 4225040))) else (if i.val < 556 then (if i.val < 554 then (if i.val < 553 then 1079312 else 5273616) else (if i.val < 555 then 3176464 else 7370768)) else (if i.val < 558 then (if i.val < 557 then 555024 else 4749328) else (if i.val < 559 then 3700752 else 7895056)))) else (if i.val < 568 then (if i.val < 564 then (if i.val < 562 then (if i.val < 561 then 63504 else 4257808) else (if i.val < 563 then 1112080 else 5306384)) else (if i.val < 566 then (if i.val < 565 then 3209232 else 7403536) else (if i.val < 567 then 587792 else 4782096))) else (if i.val < 572 then (if i.val < 570 then (if i.val < 569 then 3733520 else 7927824) else (if i.val < 571 then 129040 else 4323344)) else (if i.val < 574 then (if i.val < 573 then 653328 else 4847632) else (if i.val < 575 then 3799056 else 7993360)))))) else (if i.val < 608 then (if i.val < 592 then (if i.val < 584 then (if i.val < 580 then (if i.val < 578 then (if i.val < 577 then 272 else 4194576) else (if i.val < 579 then 1048848 else 5243152)) else (if i.val < 582 then (if i.val < 581 then 3146000 else 7340304) else (if i.val < 583 then 524560 else 4718864))) else (if i.val < 588 then (if i.val < 586 then (if i.val < 585 then 33040 else 4227344) else (if i.val < 587 then 1081616 else 5275920)) else (if i.val < 590 then (if i.val < 589 then 3178768 else 7373072) else (if i.val < 591 then 557328 else 4751632)))) else (if i.val < 600 then (if i.val < 596 then (if i.val < 594 then (if i.val < 593 then 4368 else 4198672) else (if i.val < 595 then 1052944 else 5247248)) else (if i.val < 598 then (if i.val < 597 then 3150096 else 7344400) else (if i.val < 599 then 528656 else 4722960))) else (if i.val < 604 then (if i.val < 602 then (if i.val < 601 then 37136 else 4231440) else (if i.val < 603 then 1085712 else 5280016)) else (if i.val < 606 then (if i.val < 605 then 3182864 else 7377168) else (if i.val < 607 then 561424 else 4755728))))) else (if i.val < 624 then (if i.val < 616 then (if i.val < 612 then (if i.val < 610 then (if i.val < 609 then 2320 else 4196624) else (if i.val < 611 then 1050896 else 5245200)) else (if i.val < 614 then (if i.val < 613 then 3148048 else 7342352) else (if i.val < 615 then 35088 else 4229392))) else (if i.val < 620 then (if i.val < 618 then (if i.val < 617 then 10512 else 4204816) else (if i.val < 619 then 1059088 else 5253392)) else (if i.val < 622 then (if i.val < 621 then 43280 else 4237584) else (if i.val < 623 then 1091856 else 5286160)))) else (if i.val < 632 then (if i.val < 628 then (if i.val < 626 then (if i.val < 625 then 6416 else 4200720) else (if i.val < 627 then 1054992 else 5249296)) else (if i.val < 630 then (if i.val < 629 then 3152144 else 7346448) else (if i.val < 631 then 39184 else 4233488))) else (if i.val < 636 then (if i.val < 634 then (if i.val < 633 then 14608 else 4208912) else (if i.val < 635 then 1063184 else 5257488)) else (if i.val < 638 then (if i.val < 637 then 47376 else 4241680) else (if i.val < 639 then 1095952 else 5290256)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 5 of `rowValue` covering candidate indices `640` to `767`. -/
def rowValueChunk5 (i : Fin 1510) : Nat := (if i.val < 704 then (if i.val < 672 then (if i.val < 656 then (if i.val < 648 then (if i.val < 644 then (if i.val < 642 then (if i.val < 641 then 48 else 4194352) else (if i.val < 643 then 524336 else 4718640)) else (if i.val < 646 then (if i.val < 645 then 32816 else 4227120) else (if i.val < 647 then 557104 else 4751408))) else (if i.val < 652 then (if i.val < 650 then (if i.val < 649 then 4144 else 4198448) else (if i.val < 651 then 528432 else 4722736)) else (if i.val < 654 then (if i.val < 653 then 36912 else 4231216) else (if i.val < 655 then 561200 else 4755504)))) else (if i.val < 664 then (if i.val < 660 then (if i.val < 658 then (if i.val < 657 then 304 else 4194608) else (if i.val < 659 then 524592 else 4718896)) else (if i.val < 662 then (if i.val < 661 then 33072 else 4227376) else (if i.val < 663 then 557360 else 4751664))) else (if i.val < 668 then (if i.val < 666 then (if i.val < 665 then 4400 else 4198704) else (if i.val < 667 then 528688 else 4722992)) else (if i.val < 670 then (if i.val < 669 then 37168 else 4231472) else (if i.val < 671 then 561456 else 4755760))))) else (if i.val < 688 then (if i.val < 680 then (if i.val < 676 then (if i.val < 674 then (if i.val < 673 then 112 else 4194416) else (if i.val < 675 then 1048688 else 5242992)) else (if i.val < 678 then (if i.val < 677 then 3145840 else 7340144) else (if i.val < 679 then 524400 else 4718704))) else (if i.val < 684 then (if i.val < 682 then (if i.val < 681 then 3670128 else 7864432) else (if i.val < 683 then 32880 else 4227184)) else (if i.val < 686 then (if i.val < 685 then 1081456 else 5275760) else (if i.val < 687 then 3178608 else 7372912)))) else (if i.val < 696 then (if i.val < 692 then (if i.val < 690 then (if i.val < 689 then 557168 else 4751472) else (if i.val < 691 then 3702896 else 7897200)) else (if i.val < 694 then (if i.val < 693 then 4208 else 4198512) else (if i.val < 695 then 1052784 else 5247088))) else (if i.val < 700 then (if i.val < 698 then (if i.val < 697 then 3149936 else 7344240) else (if i.val < 699 then 528496 else 4722800)) else (if i.val < 702 then (if i.val < 701 then 3674224 else 7868528) else (if i.val < 703 then 36976 else 4231280)))))) else (if i.val < 736 then (if i.val < 720 then (if i.val < 712 then (if i.val < 708 then (if i.val < 706 then (if i.val < 705 then 1085552 else 5279856) else (if i.val < 707 then 3182704 else 7377008)) else (if i.val < 710 then (if i.val < 709 then 561264 else 4755568) else (if i.val < 711 then 3706992 else 7901296))) else (if i.val < 716 then (if i.val < 714 then (if i.val < 713 then 4204656 else 5253232) else (if i.val < 715 then 7350384 else 4237424)) else (if i.val < 718 then (if i.val < 717 then 5286000 else 7383152) else (if i.val < 719 then 4221040 else 5269616)))) else (if i.val < 728 then (if i.val < 724 then (if i.val < 722 then (if i.val < 721 then 7366768 else 7891056) else (if i.val < 723 then 4253808 else 5302384)) else (if i.val < 726 then (if i.val < 725 then 7399536 else 7923824) else (if i.val < 727 then 4208752 else 5257328))) else (if i.val < 732 then (if i.val < 730 then (if i.val < 729 then 7354480 else 4241520) else (if i.val < 731 then 5290096 else 7387248)) else (if i.val < 734 then (if i.val < 733 then 4225136 else 5273712) else (if i.val < 735 then 7370864 else 7895152))))) else (if i.val < 752 then (if i.val < 744 then (if i.val < 740 then (if i.val < 738 then (if i.val < 737 then 4257904 else 5306480) else (if i.val < 739 then 7403632 else 7927920)) else (if i.val < 742 then (if i.val < 741 then 4323440 else 7993456) else (if i.val < 743 then 368 else 4194672))) else (if i.val < 748 then (if i.val < 746 then (if i.val < 745 then 1048944 else 5243248) else (if i.val < 747 then 3146096 else 7340400)) else (if i.val < 750 then (if i.val < 749 then 524656 else 4718960) else (if i.val < 751 then 33136 else 4227440)))) else (if i.val < 760 then (if i.val < 756 then (if i.val < 754 then (if i.val < 753 then 1081712 else 5276016) else (if i.val < 755 then 3178864 else 7373168)) else (if i.val < 758 then (if i.val < 757 then 557424 else 4751728) else (if i.val < 759 then 4464 else 4198768))) else (if i.val < 764 then (if i.val < 762 then (if i.val < 761 then 1053040 else 5247344) else (if i.val < 763 then 3150192 else 7344496)) else (if i.val < 766 then (if i.val < 765 then 528752 else 4723056) else (if i.val < 767 then 37232 else 4231536)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 6 of `rowValue` covering candidate indices `768` to `895`. -/
def rowValueChunk6 (i : Fin 1510) : Nat := (if i.val < 832 then (if i.val < 800 then (if i.val < 784 then (if i.val < 776 then (if i.val < 772 then (if i.val < 770 then (if i.val < 769 then 1085808 else 5280112) else (if i.val < 771 then 3182960 else 7377264)) else (if i.val < 774 then (if i.val < 773 then 561520 else 4755824) else (if i.val < 775 then 4204912 else 5253488))) else (if i.val < 780 then (if i.val < 778 then (if i.val < 777 then 7350640 else 4237680) else (if i.val < 779 then 5286256 else 7383408)) else (if i.val < 782 then (if i.val < 781 then 4221296 else 5269872) else (if i.val < 783 then 7367024 else 7891312)))) else (if i.val < 792 then (if i.val < 788 then (if i.val < 786 then (if i.val < 785 then 4254064 else 5302640) else (if i.val < 787 then 7399792 else 7924080)) else (if i.val < 790 then (if i.val < 789 then 4209008 else 5257584) else (if i.val < 791 then 7354736 else 4241776))) else (if i.val < 796 then (if i.val < 794 then (if i.val < 793 then 5290352 else 7387504) else (if i.val < 795 then 4225392 else 5273968)) else (if i.val < 798 then (if i.val < 797 then 7371120 else 7895408) else (if i.val < 799 then 4258160 else 5306736))))) else (if i.val < 816 then (if i.val < 808 then (if i.val < 804 then (if i.val < 802 then (if i.val < 801 then 7403888 else 7928176) else (if i.val < 803 then 4323696 else 7993712)) else (if i.val < 806 then (if i.val < 805 then 4205936 else 5254512) else (if i.val < 807 then 7351664 else 4238704))) else (if i.val < 812 then (if i.val < 810 then (if i.val < 809 then 5287280 else 7384432) else (if i.val < 811 then 4210032 else 5258608)) else (if i.val < 814 then (if i.val < 813 then 7355760 else 4242800) else (if i.val < 815 then 5291376 else 7388528)))) else (if i.val < 824 then (if i.val < 820 then (if i.val < 818 then (if i.val < 817 then 4222832 else 5271408) else (if i.val < 819 then 7368560 else 7892848)) else (if i.val < 822 then (if i.val < 821 then 4255600 else 5304176) else (if i.val < 823 then 7401328 else 7925616))) else (if i.val < 828 then (if i.val < 826 then (if i.val < 825 then 4226928 else 5275504) else (if i.val < 827 then 7372656 else 7896944)) else (if i.val < 830 then (if i.val < 829 then 4259696 else 5308272) else (if i.val < 831 then 7405424 else 7929712)))))) else (if i.val < 864 then (if i.val < 848 then (if i.val < 840 then (if i.val < 836 then (if i.val < 834 then (if i.val < 833 then 4325232 else 7995248) else (if i.val < 835 then 1 else 4194305)) else (if i.val < 838 then (if i.val < 837 then 1048577 else 5242881) else (if i.val < 839 then 3145729 else 7340033))) else (if i.val < 844 then (if i.val < 842 then (if i.val < 841 then 524289 else 4718593) else (if i.val < 843 then 3670017 else 7864321)) else (if i.val < 846 then (if i.val < 845 then 32769 else 4227073) else (if i.val < 847 then 1081345 else 5275649)))) else (if i.val < 856 then (if i.val < 852 then (if i.val < 850 then (if i.val < 849 then 3178497 else 7372801) else (if i.val < 851 then 557057 else 4751361)) else (if i.val < 854 then (if i.val < 853 then 3702785 else 7897089) else (if i.val < 855 then 4097 else 4198401))) else (if i.val < 860 then (if i.val < 858 then (if i.val < 857 then 1052673 else 5246977) else (if i.val < 859 then 3149825 else 7344129)) else (if i.val < 862 then (if i.val < 861 then 528385 else 4722689) else (if i.val < 863 then 3674113 else 7868417))))) else (if i.val < 880 then (if i.val < 872 then (if i.val < 868 then (if i.val < 866 then (if i.val < 865 then 36865 else 4231169) else (if i.val < 867 then 1085441 else 5279745)) else (if i.val < 870 then (if i.val < 869 then 3182593 else 7376897) else (if i.val < 871 then 561153 else 4755457))) else (if i.val < 876 then (if i.val < 874 then (if i.val < 873 then 3706881 else 7901185) else (if i.val < 875 then 2049 else 4196353)) else (if i.val < 878 then (if i.val < 877 then 1050625 else 5244929) else (if i.val < 879 then 3147777 else 7342081)))) else (if i.val < 888 then (if i.val < 884 then (if i.val < 882 then (if i.val < 881 then 526337 else 4720641) else (if i.val < 883 then 3672065 else 7866369)) else (if i.val < 886 then (if i.val < 885 then 34817 else 4229121) else (if i.val < 887 then 1083393 else 5277697))) else (if i.val < 892 then (if i.val < 890 then (if i.val < 889 then 3180545 else 7374849) else (if i.val < 891 then 559105 else 4753409)) else (if i.val < 894 then (if i.val < 893 then 3704833 else 7899137) else (if i.val < 895 then 10241 else 4204545)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 7 of `rowValue` covering candidate indices `896` to `1023`. -/
def rowValueChunk7 (i : Fin 1510) : Nat := (if i.val < 960 then (if i.val < 928 then (if i.val < 912 then (if i.val < 904 then (if i.val < 900 then (if i.val < 898 then (if i.val < 897 then 1058817 else 5253121) else (if i.val < 899 then 3155969 else 7350273)) else (if i.val < 902 then (if i.val < 901 then 534529 else 4728833) else (if i.val < 903 then 3680257 else 7874561))) else (if i.val < 908 then (if i.val < 906 then (if i.val < 905 then 43009 else 4237313) else (if i.val < 907 then 1091585 else 5285889)) else (if i.val < 910 then (if i.val < 909 then 3188737 else 7383041) else (if i.val < 911 then 567297 else 4761601)))) else (if i.val < 920 then (if i.val < 916 then (if i.val < 914 then (if i.val < 913 then 3713025 else 7907329) else (if i.val < 915 then 26625 else 4220929)) else (if i.val < 918 then (if i.val < 917 then 1075201 else 5269505) else (if i.val < 919 then 3172353 else 7366657))) else (if i.val < 924 then (if i.val < 922 then (if i.val < 921 then 550913 else 4745217) else (if i.val < 923 then 3696641 else 7890945)) else (if i.val < 926 then (if i.val < 925 then 59393 else 4253697) else (if i.val < 927 then 1107969 else 5302273))))) else (if i.val < 944 then (if i.val < 936 then (if i.val < 932 then (if i.val < 930 then (if i.val < 929 then 3205121 else 7399425) else (if i.val < 931 then 583681 else 4777985)) else (if i.val < 934 then (if i.val < 933 then 3729409 else 7923713) else (if i.val < 935 then 6145 else 4200449))) else (if i.val < 940 then (if i.val < 938 then (if i.val < 937 then 1054721 else 5249025) else (if i.val < 939 then 3151873 else 7346177)) else (if i.val < 942 then (if i.val < 941 then 530433 else 4724737) else (if i.val < 943 then 3676161 else 7870465)))) else (if i.val < 952 then (if i.val < 948 then (if i.val < 946 then (if i.val < 945 then 38913 else 4233217) else (if i.val < 947 then 1087489 else 5281793)) else (if i.val < 950 then (if i.val < 949 then 3184641 else 7378945) else (if i.val < 951 then 563201 else 4757505))) else (if i.val < 956 then (if i.val < 954 then (if i.val < 953 then 3708929 else 7903233) else (if i.val < 955 then 14337 else 4208641)) else (if i.val < 958 then (if i.val < 957 then 1062913 else 5257217) else (if i.val < 959 then 3160065 else 7354369)))))) else (if i.val < 992 then (if i.val < 976 then (if i.val < 968 then (if i.val < 964 then (if i.val < 962 then (if i.val < 961 then 538625 else 4732929) else (if i.val < 963 then 3684353 else 7878657)) else (if i.val < 966 then (if i.val < 965 then 47105 else 4241409) else (if i.val < 967 then 1095681 else 5289985))) else (if i.val < 972 then (if i.val < 970 then (if i.val < 969 then 3192833 else 7387137) else (if i.val < 971 then 571393 else 4765697)) else (if i.val < 974 then (if i.val < 973 then 3717121 else 7911425) else (if i.val < 975 then 30721 else 4225025)))) else (if i.val < 984 then (if i.val < 980 then (if i.val < 978 then (if i.val < 977 then 1079297 else 5273601) else (if i.val < 979 then 3176449 else 7370753)) else (if i.val < 982 then (if i.val < 981 then 555009 else 4749313) else (if i.val < 983 then 3700737 else 7895041))) else (if i.val < 988 then (if i.val < 986 then (if i.val < 985 then 63489 else 4257793) else (if i.val < 987 then 1112065 else 5306369)) else (if i.val < 990 then (if i.val < 989 then 3209217 else 7403521) else (if i.val < 991 then 587777 else 4782081))))) else (if i.val < 1008 then (if i.val < 1000 then (if i.val < 996 then (if i.val < 994 then (if i.val < 993 then 3733505 else 7927809) else (if i.val < 995 then 129025 else 4323329)) else (if i.val < 998 then (if i.val < 997 then 1177601 else 5371905) else (if i.val < 999 then 653313 else 4847617))) else (if i.val < 1004 then (if i.val < 1002 then (if i.val < 1001 then 3799041 else 7993345) else (if i.val < 1003 then 1076865 else 5271169)) else (if i.val < 1006 then (if i.val < 1005 then 3698305 else 7892609) else (if i.val < 1007 then 1109633 else 5303937)))) else (if i.val < 1016 then (if i.val < 1012 then (if i.val < 1010 then (if i.val < 1009 then 3731073 else 7925377) else (if i.val < 1011 then 1080961 else 5275265)) else (if i.val < 1014 then (if i.val < 1013 then 3702401 else 7896705) else (if i.val < 1015 then 1113729 else 5308033))) else (if i.val < 1020 then (if i.val < 1018 then (if i.val < 1017 then 3735169 else 7929473) else (if i.val < 1019 then 1179265 else 5373569)) else (if i.val < 1022 then (if i.val < 1021 then 3800705 else 7995009) else (if i.val < 1023 then 1077121 else 5271425)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 8 of `rowValue` covering candidate indices `1024` to `1151`. -/
def rowValueChunk8 (i : Fin 1510) : Nat := (if i.val < 1088 then (if i.val < 1056 then (if i.val < 1040 then (if i.val < 1032 then (if i.val < 1028 then (if i.val < 1026 then (if i.val < 1025 then 3698561 else 7892865) else (if i.val < 1027 then 1109889 else 5304193)) else (if i.val < 1030 then (if i.val < 1029 then 3731329 else 7925633) else (if i.val < 1031 then 1081217 else 5275521))) else (if i.val < 1036 then (if i.val < 1034 then (if i.val < 1033 then 3702657 else 7896961) else (if i.val < 1035 then 1113985 else 5308289)) else (if i.val < 1038 then (if i.val < 1037 then 3735425 else 7929729) else (if i.val < 1039 then 1179521 else 5373825)))) else (if i.val < 1048 then (if i.val < 1044 then (if i.val < 1042 then (if i.val < 1041 then 3800961 else 7995265) else (if i.val < 1043 then 17 else 4194321)) else (if i.val < 1046 then (if i.val < 1045 then 1048593 else 5242897) else (if i.val < 1047 then 3145745 else 7340049))) else (if i.val < 1052 then (if i.val < 1050 then (if i.val < 1049 then 524305 else 4718609) else (if i.val < 1051 then 3670033 else 7864337)) else (if i.val < 1054 then (if i.val < 1053 then 32785 else 4227089) else (if i.val < 1055 then 1081361 else 5275665))))) else (if i.val < 1072 then (if i.val < 1064 then (if i.val < 1060 then (if i.val < 1058 then (if i.val < 1057 then 3178513 else 7372817) else (if i.val < 1059 then 557073 else 4751377)) else (if i.val < 1062 then (if i.val < 1061 then 3702801 else 7897105) else (if i.val < 1063 then 4113 else 4198417))) else (if i.val < 1068 then (if i.val < 1066 then (if i.val < 1065 then 1052689 else 5246993) else (if i.val < 1067 then 3149841 else 7344145)) else (if i.val < 1070 then (if i.val < 1069 then 528401 else 4722705) else (if i.val < 1071 then 3674129 else 7868433)))) else (if i.val < 1080 then (if i.val < 1076 then (if i.val < 1074 then (if i.val < 1073 then 36881 else 4231185) else (if i.val < 1075 then 1085457 else 5279761)) else (if i.val < 1078 then (if i.val < 1077 then 3182609 else 7376913) else (if i.val < 1079 then 561169 else 4755473))) else (if i.val < 1084 then (if i.val < 1082 then (if i.val < 1081 then 3706897 else 7901201) else (if i.val < 1083 then 2065 else 4196369)) else (if i.val < 1086 then (if i.val < 1085 then 1050641 else 5244945) else (if i.val < 1087 then 3147793 else 7342097)))))) else (if i.val < 1120 then (if i.val < 1104 then (if i.val < 1096 then (if i.val < 1092 then (if i.val < 1090 then (if i.val < 1089 then 526353 else 4720657) else (if i.val < 1091 then 3672081 else 7866385)) else (if i.val < 1094 then (if i.val < 1093 then 34833 else 4229137) else (if i.val < 1095 then 10257 else 4204561))) else (if i.val < 1100 then (if i.val < 1098 then (if i.val < 1097 then 1058833 else 5253137) else (if i.val < 1099 then 3155985 else 7350289)) else (if i.val < 1102 then (if i.val < 1101 then 534545 else 4728849) else (if i.val < 1103 then 3680273 else 7874577)))) else (if i.val < 1112 then (if i.val < 1108 then (if i.val < 1106 then (if i.val < 1105 then 43025 else 4237329) else (if i.val < 1107 then 1091601 else 5285905)) else (if i.val < 1110 then (if i.val < 1109 then 3188753 else 7383057) else (if i.val < 1111 then 26641 else 4220945))) else (if i.val < 1116 then (if i.val < 1114 then (if i.val < 1113 then 1075217 else 5269521) else (if i.val < 1115 then 3172369 else 7366673)) else (if i.val < 1118 then (if i.val < 1117 then 550929 else 4745233) else (if i.val < 1119 then 3696657 else 7890961))))) else (if i.val < 1136 then (if i.val < 1128 then (if i.val < 1124 then (if i.val < 1122 then (if i.val < 1121 then 59409 else 4253713) else (if i.val < 1123 then 1107985 else 5302289)) else (if i.val < 1126 then (if i.val < 1125 then 3205137 else 7399441) else (if i.val < 1127 then 583697 else 4778001))) else (if i.val < 1132 then (if i.val < 1130 then (if i.val < 1129 then 3729425 else 7923729) else (if i.val < 1131 then 6161 else 4200465)) else (if i.val < 1134 then (if i.val < 1133 then 1054737 else 5249041) else (if i.val < 1135 then 3151889 else 7346193)))) else (if i.val < 1144 then (if i.val < 1140 then (if i.val < 1138 then (if i.val < 1137 then 530449 else 4724753) else (if i.val < 1139 then 3676177 else 7870481)) else (if i.val < 1142 then (if i.val < 1141 then 38929 else 4233233) else (if i.val < 1143 then 14353 else 4208657))) else (if i.val < 1148 then (if i.val < 1146 then (if i.val < 1145 then 1062929 else 5257233) else (if i.val < 1147 then 3160081 else 7354385)) else (if i.val < 1150 then (if i.val < 1149 then 538641 else 4732945) else (if i.val < 1151 then 3684369 else 7878673)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 9 of `rowValue` covering candidate indices `1152` to `1279`. -/
def rowValueChunk9 (i : Fin 1510) : Nat := (if i.val < 1216 then (if i.val < 1184 then (if i.val < 1168 then (if i.val < 1160 then (if i.val < 1156 then (if i.val < 1154 then (if i.val < 1153 then 47121 else 4241425) else (if i.val < 1155 then 1095697 else 5290001)) else (if i.val < 1158 then (if i.val < 1157 then 3192849 else 7387153) else (if i.val < 1159 then 30737 else 4225041))) else (if i.val < 1164 then (if i.val < 1162 then (if i.val < 1161 then 1079313 else 5273617) else (if i.val < 1163 then 3176465 else 7370769)) else (if i.val < 1166 then (if i.val < 1165 then 555025 else 4749329) else (if i.val < 1167 then 3700753 else 7895057)))) else (if i.val < 1176 then (if i.val < 1172 then (if i.val < 1170 then (if i.val < 1169 then 63505 else 4257809) else (if i.val < 1171 then 1112081 else 5306385)) else (if i.val < 1174 then (if i.val < 1173 then 3209233 else 7403537) else (if i.val < 1175 then 587793 else 4782097))) else (if i.val < 1180 then (if i.val < 1178 then (if i.val < 1177 then 3733521 else 7927825) else (if i.val < 1179 then 129041 else 4323345)) else (if i.val < 1182 then (if i.val < 1181 then 653329 else 4847633) else (if i.val < 1183 then 3799057 else 7993361))))) else (if i.val < 1200 then (if i.val < 1192 then (if i.val < 1188 then (if i.val < 1186 then (if i.val < 1185 then 49 else 4194353) else (if i.val < 1187 then 524337 else 4718641)) else (if i.val < 1190 then (if i.val < 1189 then 32817 else 4227121) else (if i.val < 1191 then 557105 else 4751409))) else (if i.val < 1196 then (if i.val < 1194 then (if i.val < 1193 then 4145 else 4198449) else (if i.val < 1195 then 528433 else 4722737)) else (if i.val < 1198 then (if i.val < 1197 then 36913 else 4231217) else (if i.val < 1199 then 561201 else 4755505)))) else (if i.val < 1208 then (if i.val < 1204 then (if i.val < 1202 then (if i.val < 1201 then 113 else 4194417) else (if i.val < 1203 then 1048689 else 5242993)) else (if i.val < 1206 then (if i.val < 1205 then 3145841 else 7340145) else (if i.val < 1207 then 524401 else 4718705))) else (if i.val < 1212 then (if i.val < 1210 then (if i.val < 1209 then 3670129 else 7864433) else (if i.val < 1211 then 32881 else 4227185)) else (if i.val < 1214 then (if i.val < 1213 then 1081457 else 5275761) else (if i.val < 1215 then 3178609 else 7372913)))))) else (if i.val < 1248 then (if i.val < 1232 then (if i.val < 1224 then (if i.val < 1220 then (if i.val < 1218 then (if i.val < 1217 then 557169 else 4751473) else (if i.val < 1219 then 3702897 else 7897201)) else (if i.val < 1222 then (if i.val < 1221 then 4209 else 4198513) else (if i.val < 1223 then 1052785 else 5247089))) else (if i.val < 1228 then (if i.val < 1226 then (if i.val < 1225 then 3149937 else 7344241) else (if i.val < 1227 then 528497 else 4722801)) else (if i.val < 1230 then (if i.val < 1229 then 3674225 else 7868529) else (if i.val < 1231 then 36977 else 4231281)))) else (if i.val < 1240 then (if i.val < 1236 then (if i.val < 1234 then (if i.val < 1233 then 1085553 else 5279857) else (if i.val < 1235 then 3182705 else 7377009)) else (if i.val < 1238 then (if i.val < 1237 then 561265 else 4755569) else (if i.val < 1239 then 3706993 else 7901297))) else (if i.val < 1244 then (if i.val < 1242 then (if i.val < 1241 then 4204657 else 5253233) else (if i.val < 1243 then 7350385 else 4237425)) else (if i.val < 1246 then (if i.val < 1245 then 5286001 else 7383153) else (if i.val < 1247 then 4221041 else 5269617))))) else (if i.val < 1264 then (if i.val < 1256 then (if i.val < 1252 then (if i.val < 1250 then (if i.val < 1249 then 7366769 else 7891057) else (if i.val < 1251 then 4253809 else 5302385)) else (if i.val < 1254 then (if i.val < 1253 then 7399537 else 7923825) else (if i.val < 1255 then 4208753 else 5257329))) else (if i.val < 1260 then (if i.val < 1258 then (if i.val < 1257 then 7354481 else 4241521) else (if i.val < 1259 then 5290097 else 7387249)) else (if i.val < 1262 then (if i.val < 1261 then 4225137 else 5273713) else (if i.val < 1263 then 7370865 else 7895153)))) else (if i.val < 1272 then (if i.val < 1268 then (if i.val < 1266 then (if i.val < 1265 then 4257905 else 5306481) else (if i.val < 1267 then 7403633 else 7927921)) else (if i.val < 1270 then (if i.val < 1269 then 5271537 else 7892977) else (if i.val < 1271 then 5304305 else 7925745))) else (if i.val < 1276 then (if i.val < 1274 then (if i.val < 1273 then 5275633 else 7897073) else (if i.val < 1275 then 5308401 else 7929841)) else (if i.val < 1278 then (if i.val < 1277 then 8257521 else 19) else (if i.val < 1279 then 4194323 else 1048595)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 10 of `rowValue` covering candidate indices `1280` to `1407`. -/
def rowValueChunk10 (i : Fin 1510) : Nat := (if i.val < 1344 then (if i.val < 1312 then (if i.val < 1296 then (if i.val < 1288 then (if i.val < 1284 then (if i.val < 1282 then (if i.val < 1281 then 5242899 else 3145747) else (if i.val < 1283 then 7340051 else 524307)) else (if i.val < 1286 then (if i.val < 1285 then 4718611 else 3670035) else (if i.val < 1287 then 7864339 else 32787))) else (if i.val < 1292 then (if i.val < 1290 then (if i.val < 1289 then 4227091 else 1081363) else (if i.val < 1291 then 3178515 else 557075)) else (if i.val < 1294 then (if i.val < 1293 then 4751379 else 3702803) else (if i.val < 1295 then 4115 else 4198419)))) else (if i.val < 1304 then (if i.val < 1300 then (if i.val < 1298 then (if i.val < 1297 then 1052691 else 5246995) else (if i.val < 1299 then 3149843 else 7344147)) else (if i.val < 1302 then (if i.val < 1301 then 528403 else 4722707) else (if i.val < 1303 then 3674131 else 7868435))) else (if i.val < 1308 then (if i.val < 1306 then (if i.val < 1305 then 36883 else 4231187) else (if i.val < 1307 then 1085459 else 3182611)) else (if i.val < 1310 then (if i.val < 1309 then 561171 else 4755475) else (if i.val < 1311 then 3706899 else 2067))))) else (if i.val < 1328 then (if i.val < 1320 then (if i.val < 1316 then (if i.val < 1314 then (if i.val < 1313 then 4196371 else 1050643) else (if i.val < 1315 then 5244947 else 3147795)) else (if i.val < 1318 then (if i.val < 1317 then 7342099 else 526355) else (if i.val < 1319 then 4720659 else 3672083))) else (if i.val < 1324 then (if i.val < 1322 then (if i.val < 1321 then 7866387 else 34835) else (if i.val < 1323 then 4229139 else 10259)) else (if i.val < 1326 then (if i.val < 1325 then 4204563 else 1058835) else (if i.val < 1327 then 5253139 else 3155987)))) else (if i.val < 1336 then (if i.val < 1332 then (if i.val < 1330 then (if i.val < 1329 then 7350291 else 534547) else (if i.val < 1331 then 4728851 else 3680275)) else (if i.val < 1334 then (if i.val < 1333 then 7874579 else 43027) else (if i.val < 1335 then 4237331 else 1091603))) else (if i.val < 1340 then (if i.val < 1338 then (if i.val < 1337 then 3188755 else 26643) else (if i.val < 1339 then 4220947 else 1075219)) else (if i.val < 1342 then (if i.val < 1341 then 5269523 else 3172371) else (if i.val < 1343 then 7366675 else 550931)))))) else (if i.val < 1376 then (if i.val < 1360 then (if i.val < 1352 then (if i.val < 1348 then (if i.val < 1346 then (if i.val < 1345 then 4745235 else 3696659) else (if i.val < 1347 then 7890963 else 59411)) else (if i.val < 1350 then (if i.val < 1349 then 4253715 else 1107987) else (if i.val < 1351 then 3205139 else 583699))) else (if i.val < 1356 then (if i.val < 1354 then (if i.val < 1353 then 3729427 else 6163) else (if i.val < 1355 then 4200467 else 1054739)) else (if i.val < 1358 then (if i.val < 1357 then 5249043 else 3151891) else (if i.val < 1359 then 7346195 else 530451)))) else (if i.val < 1368 then (if i.val < 1364 then (if i.val < 1362 then (if i.val < 1361 then 4724755 else 3676179) else (if i.val < 1363 then 7870483 else 38931)) else (if i.val < 1366 then (if i.val < 1365 then 4233235 else 14355) else (if i.val < 1367 then 4208659 else 1062931))) else (if i.val < 1372 then (if i.val < 1370 then (if i.val < 1369 then 5257235 else 3160083) else (if i.val < 1371 then 7354387 else 538643)) else (if i.val < 1374 then (if i.val < 1373 then 4732947 else 3684371) else (if i.val < 1375 then 7878675 else 47123))))) else (if i.val < 1392 then (if i.val < 1384 then (if i.val < 1380 then (if i.val < 1378 then (if i.val < 1377 then 4241427 else 1095699) else (if i.val < 1379 then 3192851 else 30739)) else (if i.val < 1382 then (if i.val < 1381 then 4225043 else 1079315) else (if i.val < 1383 then 5273619 else 3176467))) else (if i.val < 1388 then (if i.val < 1386 then (if i.val < 1385 then 7370771 else 555027) else (if i.val < 1387 then 4749331 else 3700755)) else (if i.val < 1390 then (if i.val < 1389 then 7895059 else 63507) else (if i.val < 1391 then 4257811 else 1112083)))) else (if i.val < 1400 then (if i.val < 1396 then (if i.val < 1394 then (if i.val < 1393 then 3209235 else 587795) else (if i.val < 1395 then 3733523 else 129043)) else (if i.val < 1398 then (if i.val < 1397 then 4323347 else 653331) else (if i.val < 1399 then 3799059 else 51))) else (if i.val < 1404 then (if i.val < 1402 then (if i.val < 1401 then 4194355 else 524339) else (if i.val < 1403 then 4718643 else 32819)) else (if i.val < 1406 then (if i.val < 1405 then 4227123 else 557107) else (if i.val < 1407 then 4751411 else 4147)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 11 of `rowValue` covering candidate indices `1408` to `1509`. -/
def rowValueChunk11 (i : Fin 1510) : Nat := (if i.val < 1459 then (if i.val < 1433 then (if i.val < 1420 then (if i.val < 1414 then (if i.val < 1411 then (if i.val < 1409 then 4198451 else (if i.val < 1410 then 528435 else 4722739)) else (if i.val < 1412 then 36915 else (if i.val < 1413 then 4231219 else 561203))) else (if i.val < 1417 then (if i.val < 1415 then 4755507 else (if i.val < 1416 then 115 else 4194419)) else (if i.val < 1418 then 1048691 else (if i.val < 1419 then 5242995 else 3145843)))) else (if i.val < 1426 then (if i.val < 1423 then (if i.val < 1421 then 7340147 else (if i.val < 1422 then 524403 else 4718707)) else (if i.val < 1424 then 3670131 else (if i.val < 1425 then 7864435 else 32883))) else (if i.val < 1429 then (if i.val < 1427 then 4227187 else (if i.val < 1428 then 557171 else 4751475)) else (if i.val < 1431 then (if i.val < 1430 then 4211 else 4198515) else (if i.val < 1432 then 1052787 else 5247091))))) else (if i.val < 1446 then (if i.val < 1439 then (if i.val < 1436 then (if i.val < 1434 then 3149939 else (if i.val < 1435 then 7344243 else 528499)) else (if i.val < 1437 then 4722803 else (if i.val < 1438 then 3674227 else 7868531))) else (if i.val < 1442 then (if i.val < 1440 then 36979 else (if i.val < 1441 then 4231283 else 561267)) else (if i.val < 1444 then (if i.val < 1443 then 4755571 else 4204659) else (if i.val < 1445 then 5253235 else 7350387)))) else (if i.val < 1452 then (if i.val < 1449 then (if i.val < 1447 then 4221043 else (if i.val < 1448 then 5269619 else 7366771)) else (if i.val < 1450 then 7891059 else (if i.val < 1451 then 4208755 else 5257331))) else (if i.val < 1455 then (if i.val < 1453 then 7354483 else (if i.val < 1454 then 4225139 else 5273715)) else (if i.val < 1457 then (if i.val < 1456 then 7370867 else 7895155) else (if i.val < 1458 then 32823 else 4227127)))))) else (if i.val < 1484 then (if i.val < 1471 then (if i.val < 1465 then (if i.val < 1462 then (if i.val < 1460 then 557111 else (if i.val < 1461 then 4751415 else 36919)) else (if i.val < 1463 then 4231223 else (if i.val < 1464 then 561207 else 4755511))) else (if i.val < 1468 then (if i.val < 1466 then 32887 else (if i.val < 1467 then 4227191 else 557175)) else (if i.val < 1469 then 4751479 else (if i.val < 1470 then 36983 else 4231287)))) else (if i.val < 1477 then (if i.val < 1474 then (if i.val < 1472 then 561271 else (if i.val < 1473 then 4755575 else 32895)) else (if i.val < 1475 then 4227199 else (if i.val < 1476 then 1081471 else 5275775))) else (if i.val < 1480 then (if i.val < 1478 then 3178623 else (if i.val < 1479 then 7372927 else 557183)) else (if i.val < 1482 then (if i.val < 1481 then 4751487 else 3702911) else (if i.val < 1483 then 7897215 else 163967))))) else (if i.val < 1497 then (if i.val < 1490 then (if i.val < 1487 then (if i.val < 1485 then 4358271 else (if i.val < 1486 then 1212543 else 5406847)) else (if i.val < 1488 then 3309695 else (if i.val < 1489 then 7503999 else 688255))) else (if i.val < 1493 then (if i.val < 1491 then 4882559 else (if i.val < 1492 then 3833983 else 8028287)) else (if i.val < 1495 then (if i.val < 1494 then 4237439 else 5286015) else (if i.val < 1496 then 7383167 else 4384895)))) else (if i.val < 1503 then (if i.val < 1500 then (if i.val < 1498 then 5433471 else (if i.val < 1499 then 7530623 else 8054911)) else (if i.val < 1501 then 4241535 else (if i.val < 1502 then 5290111 else 7387263))) else (if i.val < 1506 then (if i.val < 1504 then 4388991 else (if i.val < 1505 then 5437567 else 7534719)) else (if i.val < 1508 then (if i.val < 1507 then 8059007 else 5435391) else (if i.val < 1509 then 8056831 else 8388607)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The natural-number encoding of each candidate, with the first coordinate as bit zero. -/
def rowValue (i : Fin 1510) : Nat := (if i.val < 768 then (if i.val < 384 then (if i.val < 128 then rowValueChunk0 i else (if i.val < 256 then rowValueChunk1 i else rowValueChunk2 i)) else (if i.val < 512 then rowValueChunk3 i else (if i.val < 640 then rowValueChunk4 i else rowValueChunk5 i))) else (if i.val < 1152 then (if i.val < 896 then rowValueChunk6 i else (if i.val < 1024 then rowValueChunk7 i else rowValueChunk8 i)) else (if i.val < 1280 then rowValueChunk9 i else (if i.val < 1408 then rowValueChunk10 i else rowValueChunk11 i))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The finite table of candidate assignments to the projected study coordinates. -/
def candidates (i : Fin 1510) (j : Fin 23) : Bool := (rowValue i).testBit j.val
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The inclusion of the ordered study coordinates into the full Boolean theory. -/
def projection (i : Fin 23) : Fin 151 := (if i.val < 11 then (if i.val < 5 then (if i.val < 2 then (if i.val < 1 then ⟨129, of_decide_eq_true rfl⟩ else ⟨131, of_decide_eq_true rfl⟩) else (if i.val < 3 then ⟨80, of_decide_eq_true rfl⟩ else (if i.val < 4 then ⟨132, of_decide_eq_true rfl⟩ else ⟨43, of_decide_eq_true rfl⟩))) else (if i.val < 8 then (if i.val < 6 then ⟨147, of_decide_eq_true rfl⟩ else (if i.val < 7 then ⟨123, of_decide_eq_true rfl⟩ else ⟨4, of_decide_eq_true rfl⟩)) else (if i.val < 9 then ⟨111, of_decide_eq_true rfl⟩ else (if i.val < 10 then ⟨9, of_decide_eq_true rfl⟩ else ⟨13, of_decide_eq_true rfl⟩)))) else (if i.val < 17 then (if i.val < 14 then (if i.val < 12 then ⟨30, of_decide_eq_true rfl⟩ else (if i.val < 13 then ⟨22, of_decide_eq_true rfl⟩ else ⟨86, of_decide_eq_true rfl⟩)) else (if i.val < 15 then ⟨20, of_decide_eq_true rfl⟩ else (if i.val < 16 then ⟨19, of_decide_eq_true rfl⟩ else ⟨92, of_decide_eq_true rfl⟩))) else (if i.val < 20 then (if i.val < 18 then ⟨148, of_decide_eq_true rfl⟩ else (if i.val < 19 then ⟨56, of_decide_eq_true rfl⟩ else ⟨38, of_decide_eq_true rfl⟩)) else (if i.val < 21 then ⟨60, of_decide_eq_true rfl⟩ else (if i.val < 22 then ⟨113, of_decide_eq_true rfl⟩ else ⟨10, of_decide_eq_true rfl⟩)))))
end
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The clauses of the encoded Boolean theory, indexed in certificate order. -/
@[expose]
noncomputable def clauses (i : Fin 1149) : List (Literal 151) := (if i.val < 574 then (if i.val < 287 then (if i.val < 143 then (if i.val < 71 then (if i.val < 35 then (if i.val < 17 then (if i.val < 8 then (if i.val < 4 then (if i.val < 2 then (if i.val < 1 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)]) else (if i.val < 3 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 6 then (if i.val < 5 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]) else (if i.val < 7 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 12 then (if i.val < 10 then (if i.val < 9 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)]) else (if i.val < 11 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)])) else (if i.val < 14 then (if i.val < 13 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]) else (if i.val < 15 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else (if i.val < 16 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 26 then (if i.val < 21 then (if i.val < 19 then (if i.val < 18 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 20 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])) else (if i.val < 23 then (if i.val < 22 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false)]) else (if i.val < 24 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false)] else (if i.val < 25 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true), (⟨50, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 30 then (if i.val < 28 then (if i.val < 27 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 29 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false)])) else (if i.val < 32 then (if i.val < 31 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 33 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else (if i.val < 34 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 53 then (if i.val < 44 then (if i.val < 39 then (if i.val < 37 then (if i.val < 36 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)]) else (if i.val < 38 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)])) else (if i.val < 41 then (if i.val < 40 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 42 then [(⟨9, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else (if i.val < 43 then [(⟨9, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 48 then (if i.val < 46 then (if i.val < 45 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)]) else (if i.val < 47 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)])) else (if i.val < 50 then (if i.val < 49 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨128, of_decide_eq_true rfl⟩, true)]) else (if i.val < 51 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else (if i.val < 52 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 62 then (if i.val < 57 then (if i.val < 55 then (if i.val < 54 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨110, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 56 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨110, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true), (⟨25, of_decide_eq_true rfl⟩, true)])) else (if i.val < 59 then (if i.val < 58 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)]) else (if i.val < 60 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else (if i.val < 61 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 66 then (if i.val < 64 then (if i.val < 63 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)]) else (if i.val < 65 then [(⟨12, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨12, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)])) else (if i.val < 68 then (if i.val < 67 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]) else (if i.val < 69 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else (if i.val < 70 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 107 then (if i.val < 89 then (if i.val < 80 then (if i.val < 75 then (if i.val < 73 then (if i.val < 72 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true), (⟨16, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)]) else (if i.val < 74 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false)])) else (if i.val < 77 then (if i.val < 76 then [(⟨17, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨17, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 78 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else (if i.val < 79 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 84 then (if i.val < 82 then (if i.val < 81 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)]) else (if i.val < 83 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)])) else (if i.val < 86 then (if i.val < 85 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 87 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else (if i.val < 88 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 98 then (if i.val < 93 then (if i.val < 91 then (if i.val < 90 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)]) else (if i.val < 92 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)])) else (if i.val < 95 then (if i.val < 94 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]) else (if i.val < 96 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 97 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 102 then (if i.val < 100 then (if i.val < 99 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)]) else (if i.val < 101 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])) else (if i.val < 104 then (if i.val < 103 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)]) else (if i.val < 105 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else (if i.val < 106 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 125 then (if i.val < 116 then (if i.val < 111 then (if i.val < 109 then (if i.val < 108 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)]) else (if i.val < 110 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)])) else (if i.val < 113 then (if i.val < 112 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true), (⟨146, of_decide_eq_true rfl⟩, true)]) else (if i.val < 114 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else (if i.val < 115 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 120 then (if i.val < 118 then (if i.val < 117 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)]) else (if i.val < 119 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)])) else (if i.val < 122 then (if i.val < 121 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 123 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else (if i.val < 124 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 134 then (if i.val < 129 then (if i.val < 127 then (if i.val < 126 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 128 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)])) else (if i.val < 131 then (if i.val < 130 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 132 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else (if i.val < 133 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 138 then (if i.val < 136 then (if i.val < 135 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨109, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 137 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨23, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)])) else (if i.val < 140 then (if i.val < 139 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)]) else (if i.val < 141 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else (if i.val < 142 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 215 then (if i.val < 179 then (if i.val < 161 then (if i.val < 152 then (if i.val < 147 then (if i.val < 145 then (if i.val < 144 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨25, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)]) else (if i.val < 146 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨25, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)])) else (if i.val < 149 then (if i.val < 148 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)]) else (if i.val < 150 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else (if i.val < 151 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 156 then (if i.val < 154 then (if i.val < 153 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)]) else (if i.val < 155 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)])) else (if i.val < 158 then (if i.val < 157 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)]) else (if i.val < 159 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else (if i.val < 160 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 170 then (if i.val < 165 then (if i.val < 163 then (if i.val < 162 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 164 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])) else (if i.val < 167 then (if i.val < 166 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]) else (if i.val < 168 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else (if i.val < 169 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 174 then (if i.val < 172 then (if i.val < 171 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)]) else (if i.val < 173 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)])) else (if i.val < 176 then (if i.val < 175 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true), (⟨128, of_decide_eq_true rfl⟩, true)]) else (if i.val < 177 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 178 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 197 then (if i.val < 188 then (if i.val < 183 then (if i.val < 181 then (if i.val < 180 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false)]) else (if i.val < 182 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false)])) else (if i.val < 185 then (if i.val < 184 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)]) else (if i.val < 186 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 187 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 192 then (if i.val < 190 then (if i.val < 189 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 191 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])) else (if i.val < 194 then (if i.val < 193 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 195 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 196 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 206 then (if i.val < 201 then (if i.val < 199 then (if i.val < 198 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)]) else (if i.val < 200 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])) else (if i.val < 203 then (if i.val < 202 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)]) else (if i.val < 204 then [(⟨32, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 205 then [(⟨32, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 210 then (if i.val < 208 then (if i.val < 207 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 209 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)])) else (if i.val < 212 then (if i.val < 211 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)]) else (if i.val < 213 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else (if i.val < 214 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 251 then (if i.val < 233 then (if i.val < 224 then (if i.val < 219 then (if i.val < 217 then (if i.val < 216 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 218 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)])) else (if i.val < 221 then (if i.val < 220 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)]) else (if i.val < 222 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else (if i.val < 223 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 228 then (if i.val < 226 then (if i.val < 225 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]) else (if i.val < 227 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)])) else (if i.val < 230 then (if i.val < 229 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, false)]) else (if i.val < 231 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else (if i.val < 232 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 242 then (if i.val < 237 then (if i.val < 235 then (if i.val < 234 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)]) else (if i.val < 236 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 239 then (if i.val < 238 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 240 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else (if i.val < 241 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 246 then (if i.val < 244 then (if i.val < 243 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 245 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)])) else (if i.val < 248 then (if i.val < 247 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)]) else (if i.val < 249 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else (if i.val < 250 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 269 then (if i.val < 260 then (if i.val < 255 then (if i.val < 253 then (if i.val < 252 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]) else (if i.val < 254 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, false)])) else (if i.val < 257 then (if i.val < 256 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true)]) else (if i.val < 258 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true), (⟨122, of_decide_eq_true rfl⟩, false)] else (if i.val < 259 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 264 then (if i.val < 262 then (if i.val < 261 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨128, of_decide_eq_true rfl⟩, true), (⟨61, of_decide_eq_true rfl⟩, false)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true), (⟨29, of_decide_eq_true rfl⟩, true)]) else (if i.val < 263 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])) else (if i.val < 266 then (if i.val < 265 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)]) else (if i.val < 267 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 268 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 278 then (if i.val < 273 then (if i.val < 271 then (if i.val < 270 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]) else (if i.val < 272 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true), (⟨109, of_decide_eq_true rfl⟩, false)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 275 then (if i.val < 274 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨61, of_decide_eq_true rfl⟩, false)]) else (if i.val < 276 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 277 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 282 then (if i.val < 280 then (if i.val < 279 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)]) else (if i.val < 281 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)])) else (if i.val < 284 then (if i.val < 283 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 285 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else (if i.val < 286 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 430 then (if i.val < 358 then (if i.val < 322 then (if i.val < 304 then (if i.val < 295 then (if i.val < 291 then (if i.val < 289 then (if i.val < 288 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 290 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true), (⟨122, of_decide_eq_true rfl⟩, true)])) else (if i.val < 293 then (if i.val < 292 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true), (⟨122, of_decide_eq_true rfl⟩, true)]) else (if i.val < 294 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 299 then (if i.val < 297 then (if i.val < 296 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 298 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)])) else (if i.val < 301 then (if i.val < 300 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]) else (if i.val < 302 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 303 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 313 then (if i.val < 308 then (if i.val < 306 then (if i.val < 305 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]) else (if i.val < 307 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])) else (if i.val < 310 then (if i.val < 309 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)]) else (if i.val < 311 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 312 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 317 then (if i.val < 315 then (if i.val < 314 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)]) else (if i.val < 316 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)])) else (if i.val < 319 then (if i.val < 318 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 320 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else (if i.val < 321 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 340 then (if i.val < 331 then (if i.val < 326 then (if i.val < 324 then (if i.val < 323 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)]) else (if i.val < 325 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])) else (if i.val < 328 then (if i.val < 327 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)]) else (if i.val < 329 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else (if i.val < 330 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 335 then (if i.val < 333 then (if i.val < 332 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true), (⟨79, of_decide_eq_true rfl⟩, true)]) else (if i.val < 334 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])) else (if i.val < 337 then (if i.val < 336 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)]) else (if i.val < 338 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else (if i.val < 339 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true), (⟨71, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 349 then (if i.val < 344 then (if i.val < 342 then (if i.val < 341 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true), (⟨28, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)]) else (if i.val < 343 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 346 then (if i.val < 345 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)]) else (if i.val < 347 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, true)] else (if i.val < 348 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true), (⟨84, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 353 then (if i.val < 351 then (if i.val < 350 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 352 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true), (⟨22, of_decide_eq_true rfl⟩, false)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)])) else (if i.val < 355 then (if i.val < 354 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)]) else (if i.val < 356 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 357 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true), (⟨109, of_decide_eq_true rfl⟩, false)]))))))) else (if i.val < 394 then (if i.val < 376 then (if i.val < 367 then (if i.val < 362 then (if i.val < 360 then (if i.val < 359 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 361 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)])) else (if i.val < 364 then (if i.val < 363 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)]) else (if i.val < 365 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else (if i.val < 366 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 371 then (if i.val < 369 then (if i.val < 368 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true), (⟨28, of_decide_eq_true rfl⟩, true)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false)]) else (if i.val < 370 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)])) else (if i.val < 373 then (if i.val < 372 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)]) else (if i.val < 374 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else (if i.val < 375 then [(⟨54, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 385 then (if i.val < 380 then (if i.val < 378 then (if i.val < 377 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)]) else (if i.val < 379 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 382 then (if i.val < 381 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)]) else (if i.val < 383 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 384 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 389 then (if i.val < 387 then (if i.val < 386 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)]) else (if i.val < 388 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)])) else (if i.val < 391 then (if i.val < 390 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false)]) else (if i.val < 392 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 393 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 412 then (if i.val < 403 then (if i.val < 398 then (if i.val < 396 then (if i.val < 395 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)]) else (if i.val < 397 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)])) else (if i.val < 400 then (if i.val < 399 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 401 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else (if i.val < 402 then [(⟨59, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 407 then (if i.val < 405 then (if i.val < 404 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)]) else (if i.val < 406 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])) else (if i.val < 409 then (if i.val < 408 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)]) else (if i.val < 410 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else (if i.val < 411 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 421 then (if i.val < 416 then (if i.val < 414 then (if i.val < 413 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)]) else (if i.val < 415 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨61, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)])) else (if i.val < 418 then (if i.val < 417 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]) else (if i.val < 419 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else (if i.val < 420 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨63, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 425 then (if i.val < 423 then (if i.val < 422 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)]) else (if i.val < 424 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)])) else (if i.val < 427 then (if i.val < 426 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)]) else (if i.val < 428 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false)] else (if i.val < 429 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 502 then (if i.val < 466 then (if i.val < 448 then (if i.val < 439 then (if i.val < 434 then (if i.val < 432 then (if i.val < 431 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 433 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)])) else (if i.val < 436 then (if i.val < 435 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)]) else (if i.val < 437 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else (if i.val < 438 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨73, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 443 then (if i.val < 441 then (if i.val < 440 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 442 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)])) else (if i.val < 445 then (if i.val < 444 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨75, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)]) else (if i.val < 446 then [(⟨75, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 447 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true), (⟨87, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 457 then (if i.val < 452 then (if i.val < 450 then (if i.val < 449 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 451 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 454 then (if i.val < 453 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)]) else (if i.val < 455 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true), (⟨95, of_decide_eq_true rfl⟩, true)] else (if i.val < 456 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 461 then (if i.val < 459 then (if i.val < 458 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 460 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false)])) else (if i.val < 463 then (if i.val < 462 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)]) else (if i.val < 464 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 465 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 484 then (if i.val < 475 then (if i.val < 470 then (if i.val < 468 then (if i.val < 467 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]) else (if i.val < 469 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 472 then (if i.val < 471 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]) else (if i.val < 473 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else (if i.val < 474 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 479 then (if i.val < 477 then (if i.val < 476 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]) else (if i.val < 478 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)])) else (if i.val < 481 then (if i.val < 480 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)]) else (if i.val < 482 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else (if i.val < 483 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 493 then (if i.val < 488 then (if i.val < 486 then (if i.val < 485 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)]) else (if i.val < 487 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])) else (if i.val < 490 then (if i.val < 489 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 491 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 492 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true), (⟨67, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 497 then (if i.val < 495 then (if i.val < 494 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]) else (if i.val < 496 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false)])) else (if i.val < 499 then (if i.val < 498 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 500 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else (if i.val < 501 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 538 then (if i.val < 520 then (if i.val < 511 then (if i.val < 506 then (if i.val < 504 then (if i.val < 503 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, true)]) else (if i.val < 505 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨109, of_decide_eq_true rfl⟩, false)])) else (if i.val < 508 then (if i.val < 507 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 509 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else (if i.val < 510 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 515 then (if i.val < 513 then (if i.val < 512 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)]) else (if i.val < 514 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)])) else (if i.val < 517 then (if i.val < 516 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 518 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else (if i.val < 519 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 529 then (if i.val < 524 then (if i.val < 522 then (if i.val < 521 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]) else (if i.val < 523 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)])) else (if i.val < 526 then (if i.val < 525 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]) else (if i.val < 527 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 528 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 533 then (if i.val < 531 then (if i.val < 530 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 532 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)])) else (if i.val < 535 then (if i.val < 534 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨77, of_decide_eq_true rfl⟩, true)]) else (if i.val < 536 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else (if i.val < 537 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 556 then (if i.val < 547 then (if i.val < 542 then (if i.val < 540 then (if i.val < 539 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]) else (if i.val < 541 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)])) else (if i.val < 544 then (if i.val < 543 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 545 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else (if i.val < 546 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 551 then (if i.val < 549 then (if i.val < 548 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)]) else (if i.val < 550 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)])) else (if i.val < 553 then (if i.val < 552 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)]) else (if i.val < 554 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else (if i.val < 555 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 565 then (if i.val < 560 then (if i.val < 558 then (if i.val < 557 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]) else (if i.val < 559 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)])) else (if i.val < 562 then (if i.val < 561 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 563 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else (if i.val < 564 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 569 then (if i.val < 567 then (if i.val < 566 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)]) else (if i.val < 568 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)])) else (if i.val < 571 then (if i.val < 570 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 572 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 573 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])))))))))) else (if i.val < 861 then (if i.val < 717 then (if i.val < 645 then (if i.val < 609 then (if i.val < 591 then (if i.val < 582 then (if i.val < 578 then (if i.val < 576 then (if i.val < 575 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨93, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false)]) else (if i.val < 577 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)])) else (if i.val < 580 then (if i.val < 579 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)]) else (if i.val < 581 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)] else [(⟨137, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 586 then (if i.val < 584 then (if i.val < 583 then [(⟨145, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false)] else [(⟨112, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)]) else (if i.val < 585 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨94, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])) else (if i.val < 588 then (if i.val < 587 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨94, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 589 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else (if i.val < 590 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨94, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 600 then (if i.val < 595 then (if i.val < 593 then (if i.val < 592 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨94, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)]) else (if i.val < 594 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨94, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)])) else (if i.val < 597 then (if i.val < 596 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true), (⟨84, of_decide_eq_true rfl⟩, true)]) else (if i.val < 598 then [(⟨115, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, true)] else (if i.val < 599 then [(⟨128, of_decide_eq_true rfl⟩, true), (⟨93, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨25, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 604 then (if i.val < 602 then (if i.val < 601 then [(⟨131, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨87, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 603 then [(⟨131, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨87, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨100, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)])) else (if i.val < 606 then (if i.val < 605 then [(⟨131, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨100, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]) else (if i.val < 607 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else (if i.val < 608 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 627 then (if i.val < 618 then (if i.val < 613 then (if i.val < 611 then (if i.val < 610 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]) else (if i.val < 612 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨148, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])) else (if i.val < 615 then (if i.val < 614 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)]) else (if i.val < 616 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 617 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 622 then (if i.val < 620 then (if i.val < 619 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)]) else (if i.val < 621 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)])) else (if i.val < 624 then (if i.val < 623 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)]) else (if i.val < 625 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 626 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 636 then (if i.val < 631 then (if i.val < 629 then (if i.val < 628 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]) else (if i.val < 630 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)])) else (if i.val < 633 then (if i.val < 632 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)]) else (if i.val < 634 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else (if i.val < 635 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 640 then (if i.val < 638 then (if i.val < 637 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)]) else (if i.val < 639 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true), (⟨140, of_decide_eq_true rfl⟩, true)])) else (if i.val < 642 then (if i.val < 641 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]) else (if i.val < 643 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 644 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 681 then (if i.val < 663 then (if i.val < 654 then (if i.val < 649 then (if i.val < 647 then (if i.val < 646 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)]) else (if i.val < 648 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨61, of_decide_eq_true rfl⟩, false)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)])) else (if i.val < 651 then (if i.val < 650 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)]) else (if i.val < 652 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else (if i.val < 653 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 658 then (if i.val < 656 then (if i.val < 655 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)]) else (if i.val < 657 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])) else (if i.val < 660 then (if i.val < 659 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 661 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 662 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 672 then (if i.val < 667 then (if i.val < 665 then (if i.val < 664 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 666 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])) else (if i.val < 669 then (if i.val < 668 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 670 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 671 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 676 then (if i.val < 674 then (if i.val < 673 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)]) else (if i.val < 675 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)])) else (if i.val < 678 then (if i.val < 677 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]) else (if i.val < 679 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 680 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 699 then (if i.val < 690 then (if i.val < 685 then (if i.val < 683 then (if i.val < 682 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, false)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true), (⟨128, of_decide_eq_true rfl⟩, true)]) else (if i.val < 684 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 687 then (if i.val < 686 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)]) else (if i.val < 688 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else (if i.val < 689 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 694 then (if i.val < 692 then (if i.val < 691 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨29, of_decide_eq_true rfl⟩, false)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨69, of_decide_eq_true rfl⟩, false)]) else (if i.val < 693 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨61, of_decide_eq_true rfl⟩, false)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, false)])) else (if i.val < 696 then (if i.val < 695 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨128, of_decide_eq_true rfl⟩, true)]) else (if i.val < 697 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 698 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 708 then (if i.val < 703 then (if i.val < 701 then (if i.val < 700 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]) else (if i.val < 702 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])) else (if i.val < 705 then (if i.val < 704 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)]) else (if i.val < 706 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 707 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 712 then (if i.val < 710 then (if i.val < 709 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)]) else (if i.val < 711 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)])) else (if i.val < 714 then (if i.val < 713 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]) else (if i.val < 715 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else (if i.val < 716 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 789 then (if i.val < 753 then (if i.val < 735 then (if i.val < 726 then (if i.val < 721 then (if i.val < 719 then (if i.val < 718 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)]) else (if i.val < 720 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true), (⟨16, of_decide_eq_true rfl⟩, true)])) else (if i.val < 723 then (if i.val < 722 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 724 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else (if i.val < 725 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 730 then (if i.val < 728 then (if i.val < 727 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 729 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 732 then (if i.val < 731 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 733 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else (if i.val < 734 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 744 then (if i.val < 739 then (if i.val < 737 then (if i.val < 736 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 738 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)])) else (if i.val < 741 then (if i.val < 740 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 742 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false)] else (if i.val < 743 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 748 then (if i.val < 746 then (if i.val < 745 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 747 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)])) else (if i.val < 750 then (if i.val < 749 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)]) else (if i.val < 751 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else (if i.val < 752 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false)])))))) else (if i.val < 771 then (if i.val < 762 then (if i.val < 757 then (if i.val < 755 then (if i.val < 754 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false)]) else (if i.val < 756 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])) else (if i.val < 759 then (if i.val < 758 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)]) else (if i.val < 760 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else (if i.val < 761 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 766 then (if i.val < 764 then (if i.val < 763 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)]) else (if i.val < 765 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 768 then (if i.val < 767 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 769 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else (if i.val < 770 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 780 then (if i.val < 775 then (if i.val < 773 then (if i.val < 772 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 774 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)])) else (if i.val < 777 then (if i.val < 776 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)]) else (if i.val < 778 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else (if i.val < 779 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 784 then (if i.val < 782 then (if i.val < 781 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true), (⟨138, of_decide_eq_true rfl⟩, true)]) else (if i.val < 783 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 786 then (if i.val < 785 then [(⟨125, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨125, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]) else (if i.val < 787 then [(⟨125, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else (if i.val < 788 then [(⟨125, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨125, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 825 then (if i.val < 807 then (if i.val < 798 then (if i.val < 793 then (if i.val < 791 then (if i.val < 790 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)]) else (if i.val < 792 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)])) else (if i.val < 795 then (if i.val < 794 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]) else (if i.val < 796 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 797 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 802 then (if i.val < 800 then (if i.val < 799 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]) else (if i.val < 801 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)])) else (if i.val < 804 then (if i.val < 803 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 805 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else (if i.val < 806 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 816 then (if i.val < 811 then (if i.val < 809 then (if i.val < 808 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 810 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])) else (if i.val < 813 then (if i.val < 812 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)]) else (if i.val < 814 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else (if i.val < 815 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 820 then (if i.val < 818 then (if i.val < 817 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)]) else (if i.val < 819 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)])) else (if i.val < 822 then (if i.val < 821 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]) else (if i.val < 823 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 824 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 843 then (if i.val < 834 then (if i.val < 829 then (if i.val < 827 then (if i.val < 826 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]) else (if i.val < 828 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])) else (if i.val < 831 then (if i.val < 830 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 832 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 833 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 838 then (if i.val < 836 then (if i.val < 835 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)]) else (if i.val < 837 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)])) else (if i.val < 840 then (if i.val < 839 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]) else (if i.val < 841 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 842 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 852 then (if i.val < 847 then (if i.val < 845 then (if i.val < 844 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)]) else (if i.val < 846 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)])) else (if i.val < 849 then (if i.val < 848 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 850 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else (if i.val < 851 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 856 then (if i.val < 854 then (if i.val < 853 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)]) else (if i.val < 855 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])) else (if i.val < 858 then (if i.val < 857 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 859 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else (if i.val < 860 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 1005 then (if i.val < 933 then (if i.val < 897 then (if i.val < 879 then (if i.val < 870 then (if i.val < 865 then (if i.val < 863 then (if i.val < 862 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]) else (if i.val < 864 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)])) else (if i.val < 867 then (if i.val < 866 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨137, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)]) else (if i.val < 868 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)] else (if i.val < 869 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨137, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 874 then (if i.val < 872 then (if i.val < 871 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨137, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 873 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨137, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 876 then (if i.val < 875 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)]) else (if i.val < 877 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else (if i.val < 878 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 888 then (if i.val < 883 then (if i.val < 881 then (if i.val < 880 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 882 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)])) else (if i.val < 885 then (if i.val < 884 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 886 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else (if i.val < 887 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 892 then (if i.val < 890 then (if i.val < 889 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 891 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])) else (if i.val < 894 then (if i.val < 893 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]) else (if i.val < 895 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else (if i.val < 896 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨142, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 915 then (if i.val < 906 then (if i.val < 901 then (if i.val < 899 then (if i.val < 898 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨142, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)]) else (if i.val < 900 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])) else (if i.val < 903 then (if i.val < 902 then [(⟨144, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨145, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]) else (if i.val < 904 then [(⟨145, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else (if i.val < 905 then [(⟨145, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨145, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 910 then (if i.val < 908 then (if i.val < 907 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨147, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)]) else (if i.val < 909 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)])) else (if i.val < 912 then (if i.val < 911 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨148, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 913 then [(⟨148, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else (if i.val < 914 then [(⟨148, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 924 then (if i.val < 919 then (if i.val < 917 then (if i.val < 916 then [(⟨148, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨148, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 918 then [(⟨148, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨148, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)])) else (if i.val < 921 then (if i.val < 920 then [(⟨148, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)]) else (if i.val < 922 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else (if i.val < 923 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 928 then (if i.val < 926 then (if i.val < 925 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]) else (if i.val < 927 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)])) else (if i.val < 930 then (if i.val < 929 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)]) else (if i.val < 931 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else (if i.val < 932 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 969 then (if i.val < 951 then (if i.val < 942 then (if i.val < 937 then (if i.val < 935 then (if i.val < 934 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false)]) else (if i.val < 936 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false)])) else (if i.val < 939 then (if i.val < 938 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)]) else (if i.val < 940 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 941 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 946 then (if i.val < 944 then (if i.val < 943 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)]) else (if i.val < 945 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false)])) else (if i.val < 948 then (if i.val < 947 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)]) else (if i.val < 949 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else (if i.val < 950 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 960 then (if i.val < 955 then (if i.val < 953 then (if i.val < 952 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)]) else (if i.val < 954 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 957 then (if i.val < 956 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)]) else (if i.val < 958 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 959 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 964 then (if i.val < 962 then (if i.val < 961 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 963 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)])) else (if i.val < 966 then (if i.val < 965 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]) else (if i.val < 967 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)] else (if i.val < 968 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 987 then (if i.val < 978 then (if i.val < 973 then (if i.val < 971 then (if i.val < 970 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)]) else (if i.val < 972 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 975 then (if i.val < 974 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)]) else (if i.val < 976 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else (if i.val < 977 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 982 then (if i.val < 980 then (if i.val < 979 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)]) else (if i.val < 981 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false)])) else (if i.val < 984 then (if i.val < 983 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)]) else (if i.val < 985 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 986 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 996 then (if i.val < 991 then (if i.val < 989 then (if i.val < 988 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]) else (if i.val < 990 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)])) else (if i.val < 993 then (if i.val < 992 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 994 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else (if i.val < 995 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1000 then (if i.val < 998 then (if i.val < 997 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]) else (if i.val < 999 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1002 then (if i.val < 1001 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1003 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false)] else (if i.val < 1004 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1077 then (if i.val < 1041 then (if i.val < 1023 then (if i.val < 1014 then (if i.val < 1009 then (if i.val < 1007 then (if i.val < 1006 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1008 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1011 then (if i.val < 1010 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1012 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else (if i.val < 1013 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1018 then (if i.val < 1016 then (if i.val < 1015 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1017 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1020 then (if i.val < 1019 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1021 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else (if i.val < 1022 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1032 then (if i.val < 1027 then (if i.val < 1025 then (if i.val < 1024 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1026 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1029 then (if i.val < 1028 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1030 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else (if i.val < 1031 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1036 then (if i.val < 1034 then (if i.val < 1033 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1035 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1038 then (if i.val < 1037 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1039 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 1040 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1059 then (if i.val < 1050 then (if i.val < 1045 then (if i.val < 1043 then (if i.val < 1042 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1044 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1047 then (if i.val < 1046 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1048 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else (if i.val < 1049 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1054 then (if i.val < 1052 then (if i.val < 1051 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1053 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1056 then (if i.val < 1055 then [(⟨113, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1057 then [(⟨83, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else (if i.val < 1058 then [(⟨91, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1068 then (if i.val < 1063 then (if i.val < 1061 then (if i.val < 1060 then [(⟨22, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1062 then [(⟨39, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1065 then (if i.val < 1064 then [(⟨145, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1066 then [(⟨131, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else (if i.val < 1067 then [(⟨143, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1072 then (if i.val < 1070 then (if i.val < 1069 then [(⟨26, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨94, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1071 then [(⟨25, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1074 then (if i.val < 1073 then [(⟨27, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1075 then [(⟨87, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else (if i.val < 1076 then [(⟨88, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1113 then (if i.val < 1095 then (if i.val < 1086 then (if i.val < 1081 then (if i.val < 1079 then (if i.val < 1078 then [(⟨138, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨148, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1080 then [(⟨82, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1083 then (if i.val < 1082 then [(⟨45, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1084 then [(⟨114, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else (if i.val < 1085 then [(⟨102, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1090 then (if i.val < 1088 then (if i.val < 1087 then [(⟨120, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1089 then [(⟨41, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1092 then (if i.val < 1091 then [(⟨140, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨125, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1093 then [(⟨137, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else (if i.val < 1094 then [(⟨50, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1104 then (if i.val < 1099 then (if i.val < 1097 then (if i.val < 1096 then [(⟨24, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨112, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1098 then [(⟨4, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1101 then (if i.val < 1100 then [(⟨6, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1102 then [(⟨60, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1103 then [(⟨113, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1108 then (if i.val < 1106 then (if i.val < 1105 then [(⟨83, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1107 then [(⟨132, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1110 then (if i.val < 1109 then [(⟨119, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1111 then [(⟨117, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1112 then [(⟨145, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1131 then (if i.val < 1122 then (if i.val < 1117 then (if i.val < 1115 then (if i.val < 1114 then [(⟨131, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1116 then [(⟨108, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1119 then (if i.val < 1118 then [(⟨94, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨25, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1120 then [(⟨101, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1121 then [(⟨27, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1126 then (if i.val < 1124 then (if i.val < 1123 then [(⟨87, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1125 then [(⟨136, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1128 then (if i.val < 1127 then [(⟨148, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1129 then [(⟨32, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1130 then [(⟨45, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1140 then (if i.val < 1135 then (if i.val < 1133 then (if i.val < 1132 then [(⟨114, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨102, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1134 then [(⟨89, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1137 then (if i.val < 1136 then [(⟨99, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1138 then [(⟨78, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1139 then [(⟨140, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨125, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1144 then (if i.val < 1142 then (if i.val < 1141 then [(⟨137, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1143 then [(⟨110, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1146 then (if i.val < 1145 then [(⟨4, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1147 then [(⟨6, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1148 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, true)])))))))))))
/-- The coverage subtree at node 2; `checked2` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert2 : Certificate 151 1510 1149 := (.reject ⟨1148, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked2 : Certificate.checkMask projection candidates clauses 0 1361129467683753853853498429727072845824 cert2 = true := by
  decide +kernel
/-- The coverage subtree at node 13; `checked13` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert13 : Certificate 151 1510 1149 := (.reject ⟨598, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked13 : Certificate.checkMask projection candidates clauses 1361129467683753853853498429727072845824 340282366935794348397781246747575582720 cert13 = true := by
  decide +kernel
/-- The coverage subtree at node 15; `checked15` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert15 : Certificate 151 1510 1149 := (.reject ⟨1059, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked15 : Certificate.checkMask projection candidates clauses 1361129467693657374167781471926265839616 713624186635346866419971068222952116573962240 cert15 = true := by
  decide +kernel
/-- The coverage subtree at node 17; `checked17` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert17 : Certificate 151 1510 1149 := (.reject ⟨1107, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked17 : Certificate.checkMask projection candidates clauses 713625207482447634186517152506219494457212928 1427248032988326806949114052947699684765335552 cert17 = true := by
  decide +kernel
/-- The coverage subtree at node 50; `checked50` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert50 : Certificate 151 1510 1149 := (.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨0, of_decide_eq_true rfl⟩)
(.accept ⟨40, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨238, of_decide_eq_true rfl⟩)
(.accept ⟨270, of_decide_eq_true rfl⟩)))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨10, of_decide_eq_true rfl⟩)
(.accept ⟨50, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨246, of_decide_eq_true rfl⟩)
(.accept ⟨276, of_decide_eq_true rfl⟩))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨834, of_decide_eq_true rfl⟩)
(.accept ⟨874, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨844, of_decide_eq_true rfl⟩)
(.accept ⟨884, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨434, of_decide_eq_true rfl⟩)
(.accept ⟨474, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨576, of_decide_eq_true rfl⟩)
(.accept ⟨608, of_decide_eq_true rfl⟩)))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨444, of_decide_eq_true rfl⟩)
(.accept ⟨484, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨584, of_decide_eq_true rfl⟩)
(.accept ⟨614, of_decide_eq_true rfl⟩))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨1042, of_decide_eq_true rfl⟩)
(.accept ⟨1082, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨1052, of_decide_eq_true rfl⟩)
(.accept ⟨1092, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩)))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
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
(.accept ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨272, of_decide_eq_true rfl⟩)
(.accept ⟨278, of_decide_eq_true rfl⟩))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨836, of_decide_eq_true rfl⟩)
(.accept ⟨846, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨876, of_decide_eq_true rfl⟩)
(.accept ⟨886, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨436, of_decide_eq_true rfl⟩)
(.accept ⟨446, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨578, of_decide_eq_true rfl⟩)
(.accept ⟨586, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨476, of_decide_eq_true rfl⟩)
(.accept ⟨610, of_decide_eq_true rfl⟩))
(.reject ⟨404, of_decide_eq_true rfl⟩)))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1044, of_decide_eq_true rfl⟩)
(.accept ⟨1054, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1084, of_decide_eq_true rfl⟩)
(.reject ⟨404, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩)))
(.reject ⟨29, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨1, of_decide_eq_true rfl⟩)
(.accept ⟨41, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨239, of_decide_eq_true rfl⟩)
(.accept ⟨271, of_decide_eq_true rfl⟩)))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨11, of_decide_eq_true rfl⟩)
(.accept ⟨51, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨247, of_decide_eq_true rfl⟩)
(.accept ⟨277, of_decide_eq_true rfl⟩))))
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨435, of_decide_eq_true rfl⟩)
(.accept ⟨475, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨577, of_decide_eq_true rfl⟩)
(.accept ⟨609, of_decide_eq_true rfl⟩)))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨445, of_decide_eq_true rfl⟩)
(.accept ⟨485, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨585, of_decide_eq_true rfl⟩)
(.accept ⟨615, of_decide_eq_true rfl⟩))))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩)))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨835, of_decide_eq_true rfl⟩)
(.accept ⟨875, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨845, of_decide_eq_true rfl⟩)
(.accept ⟨885, of_decide_eq_true rfl⟩)))
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨1043, of_decide_eq_true rfl⟩)
(.accept ⟨1083, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨1053, of_decide_eq_true rfl⟩)
(.accept ⟨1093, of_decide_eq_true rfl⟩)))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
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
(.accept ⟨249, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨273, of_decide_eq_true rfl⟩)
(.accept ⟨279, of_decide_eq_true rfl⟩))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨837, of_decide_eq_true rfl⟩)
(.accept ⟨847, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨877, of_decide_eq_true rfl⟩)
(.accept ⟨887, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨437, of_decide_eq_true rfl⟩)
(.accept ⟨447, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨579, of_decide_eq_true rfl⟩)
(.accept ⟨587, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨477, of_decide_eq_true rfl⟩)
(.accept ⟨611, of_decide_eq_true rfl⟩))
(.reject ⟨404, of_decide_eq_true rfl⟩)))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1045, of_decide_eq_true rfl⟩)
(.accept ⟨1055, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1085, of_decide_eq_true rfl⟩)
(.reject ⟨404, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩)))
(.reject ⟨29, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))))))
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨910, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨640, of_decide_eq_true rfl⟩)
(.accept ⟨656, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨644, of_decide_eq_true rfl⟩)
(.accept ⟨660, of_decide_eq_true rfl⟩)))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1184, of_decide_eq_true rfl⟩)
(.accept ⟨1188, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨641, of_decide_eq_true rfl⟩)
(.accept ⟨657, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨645, of_decide_eq_true rfl⟩)
(.accept ⟨661, of_decide_eq_true rfl⟩)))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1185, of_decide_eq_true rfl⟩)
(.accept ⟨1189, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩)))))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩)))
(.reject ⟨907, of_decide_eq_true rfl⟩))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.reject ⟨412, of_decide_eq_true rfl⟩)))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨69, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨60, of_decide_eq_true rfl⟩)
(.accept ⟨70, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨80, of_decide_eq_true rfl⟩)
(.accept ⟨90, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨282, of_decide_eq_true rfl⟩)
(.accept ⟨290, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨298, of_decide_eq_true rfl⟩)
(.accept ⟨306, of_decide_eq_true rfl⟩))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨894, of_decide_eq_true rfl⟩)
(.accept ⟨904, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨914, of_decide_eq_true rfl⟩)
(.accept ⟨924, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨486, of_decide_eq_true rfl⟩)
(.accept ⟨496, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨502, of_decide_eq_true rfl⟩)
(.accept ⟨512, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1094, of_decide_eq_true rfl⟩)
(.accept ⟨1104, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1110, of_decide_eq_true rfl⟩)
(.accept ⟨1120, of_decide_eq_true rfl⟩))))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨616, of_decide_eq_true rfl⟩)
(.accept ⟨620, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨105, of_decide_eq_true rfl⟩)))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩)))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨62, of_decide_eq_true rfl⟩)
(.accept ⟨72, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨82, of_decide_eq_true rfl⟩)
(.accept ⟨92, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨284, of_decide_eq_true rfl⟩)
(.accept ⟨292, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨300, of_decide_eq_true rfl⟩)
(.accept ⟨308, of_decide_eq_true rfl⟩))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨896, of_decide_eq_true rfl⟩)
(.accept ⟨906, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨916, of_decide_eq_true rfl⟩)
(.accept ⟨926, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨488, of_decide_eq_true rfl⟩)
(.accept ⟨498, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨504, of_decide_eq_true rfl⟩)
(.accept ⟨514, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1096, of_decide_eq_true rfl⟩)
(.accept ⟨1106, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1112, of_decide_eq_true rfl⟩)
(.accept ⟨1122, of_decide_eq_true rfl⟩))))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨618, of_decide_eq_true rfl⟩)
(.accept ⟨622, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨105, of_decide_eq_true rfl⟩)))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩))))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨61, of_decide_eq_true rfl⟩)
(.accept ⟨71, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨81, of_decide_eq_true rfl⟩)
(.accept ⟨91, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨283, of_decide_eq_true rfl⟩)
(.accept ⟨291, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨299, of_decide_eq_true rfl⟩)
(.accept ⟨307, of_decide_eq_true rfl⟩))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨895, of_decide_eq_true rfl⟩)
(.accept ⟨905, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨915, of_decide_eq_true rfl⟩)
(.accept ⟨925, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨487, of_decide_eq_true rfl⟩)
(.accept ⟨497, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨503, of_decide_eq_true rfl⟩)
(.accept ⟨513, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1095, of_decide_eq_true rfl⟩)
(.accept ⟨1105, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1111, of_decide_eq_true rfl⟩)
(.accept ⟨1121, of_decide_eq_true rfl⟩))))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨617, of_decide_eq_true rfl⟩)
(.accept ⟨621, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨105, of_decide_eq_true rfl⟩)))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩)))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨63, of_decide_eq_true rfl⟩)
(.accept ⟨73, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨83, of_decide_eq_true rfl⟩)
(.accept ⟨93, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨285, of_decide_eq_true rfl⟩)
(.accept ⟨293, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨301, of_decide_eq_true rfl⟩)
(.accept ⟨309, of_decide_eq_true rfl⟩))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨897, of_decide_eq_true rfl⟩)
(.accept ⟨907, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨917, of_decide_eq_true rfl⟩)
(.accept ⟨927, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨489, of_decide_eq_true rfl⟩)
(.accept ⟨499, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨505, of_decide_eq_true rfl⟩)
(.accept ⟨515, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1097, of_decide_eq_true rfl⟩)
(.accept ⟨1107, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1113, of_decide_eq_true rfl⟩)
(.accept ⟨1123, of_decide_eq_true rfl⟩))))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨619, of_decide_eq_true rfl⟩)
(.accept ⟨623, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨105, of_decide_eq_true rfl⟩)))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩))))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨168, of_decide_eq_true rfl⟩)
(.accept ⟨176, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨364, of_decide_eq_true rfl⟩)
(.accept ⟨372, of_decide_eq_true rfl⟩)))
(.reject ⟨66, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨200, of_decide_eq_true rfl⟩)
(.accept ⟨208, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨396, of_decide_eq_true rfl⟩)
(.accept ⟨404, of_decide_eq_true rfl⟩)))))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨170, of_decide_eq_true rfl⟩)
(.accept ⟨178, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨366, of_decide_eq_true rfl⟩)
(.accept ⟨374, of_decide_eq_true rfl⟩)))
(.reject ⟨66, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨202, of_decide_eq_true rfl⟩)
(.accept ⟨210, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨398, of_decide_eq_true rfl⟩)
(.accept ⟨406, of_decide_eq_true rfl⟩))))))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨169, of_decide_eq_true rfl⟩)
(.accept ⟨177, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨365, of_decide_eq_true rfl⟩)
(.accept ⟨373, of_decide_eq_true rfl⟩)))
(.reject ⟨66, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨201, of_decide_eq_true rfl⟩)
(.accept ⟨209, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨397, of_decide_eq_true rfl⟩)
(.accept ⟨405, of_decide_eq_true rfl⟩)))))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨171, of_decide_eq_true rfl⟩)
(.accept ⟨179, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨367, of_decide_eq_true rfl⟩)
(.accept ⟨375, of_decide_eq_true rfl⟩)))
(.reject ⟨66, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨203, of_decide_eq_true rfl⟩)
(.accept ⟨211, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨399, of_decide_eq_true rfl⟩)
(.accept ⟨407, of_decide_eq_true rfl⟩))))))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨823, of_decide_eq_true rfl⟩))
(.reject ⟨68, of_decide_eq_true rfl⟩)))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.reject ⟨582, of_decide_eq_true rfl⟩))
(.reject ⟨36, of_decide_eq_true rfl⟩)))))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨701, of_decide_eq_true rfl⟩))
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨910, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨672, of_decide_eq_true rfl⟩)
(.accept ⟨742, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨682, of_decide_eq_true rfl⟩)
(.accept ⟨750, of_decide_eq_true rfl⟩)))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1200, of_decide_eq_true rfl⟩)
(.accept ⟨1210, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨674, of_decide_eq_true rfl⟩)
(.accept ⟨684, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨744, of_decide_eq_true rfl⟩)
(.accept ⟨752, of_decide_eq_true rfl⟩)))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1202, of_decide_eq_true rfl⟩)
(.accept ⟨1212, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.reject ⟨29, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨774, of_decide_eq_true rfl⟩))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨686, of_decide_eq_true rfl⟩))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨673, of_decide_eq_true rfl⟩)
(.accept ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨683, of_decide_eq_true rfl⟩)
(.accept ⟨751, of_decide_eq_true rfl⟩)))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1201, of_decide_eq_true rfl⟩)
(.accept ⟨1211, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨675, of_decide_eq_true rfl⟩)
(.accept ⟨685, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨745, of_decide_eq_true rfl⟩)
(.accept ⟨753, of_decide_eq_true rfl⟩)))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1203, of_decide_eq_true rfl⟩)
(.accept ⟨1213, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.reject ⟨29, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨773, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨69, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨532, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨712, of_decide_eq_true rfl⟩)
(.accept ⟨715, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨718, of_decide_eq_true rfl⟩)
(.accept ⟨722, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨774, of_decide_eq_true rfl⟩)
(.accept ⟨777, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨780, of_decide_eq_true rfl⟩)
(.accept ⟨784, of_decide_eq_true rfl⟩))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1240, of_decide_eq_true rfl⟩)
(.accept ⟨1243, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1246, of_decide_eq_true rfl⟩)
(.accept ⟨1250, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨713, of_decide_eq_true rfl⟩)
(.accept ⟨716, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨719, of_decide_eq_true rfl⟩)
(.accept ⟨723, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨775, of_decide_eq_true rfl⟩)
(.accept ⟨778, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨781, of_decide_eq_true rfl⟩)
(.accept ⟨785, of_decide_eq_true rfl⟩))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1241, of_decide_eq_true rfl⟩)
(.accept ⟨1244, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1247, of_decide_eq_true rfl⟩)
(.accept ⟨1251, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩))))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨804, of_decide_eq_true rfl⟩)
(.accept ⟨807, of_decide_eq_true rfl⟩))
(.reject ⟨66, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨816, of_decide_eq_true rfl⟩)
(.accept ⟨820, of_decide_eq_true rfl⟩))))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨805, of_decide_eq_true rfl⟩)
(.accept ⟨808, of_decide_eq_true rfl⟩))
(.reject ⟨66, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨817, of_decide_eq_true rfl⟩)
(.accept ⟨821, of_decide_eq_true rfl⟩)))))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))))
(.reject ⟨823, of_decide_eq_true rfl⟩))))
(.reject ⟨582, of_decide_eq_true rfl⟩))))
(.reject ⟨36, of_decide_eq_true rfl⟩)))))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked50 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 371368373738309684804636499014542756652519448 cert50 = true := by
  decide +kernel
/-- The coverage subtree at node 51; `checked51` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert51 : Certificate 151 1510 1149 := (.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨11, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨12, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨16, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨41, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨1002, of_decide_eq_true rfl⟩)
(.accept ⟨1022, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨1006, of_decide_eq_true rfl⟩)
(.accept ⟨1026, of_decide_eq_true rfl⟩)))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨1003, of_decide_eq_true rfl⟩)
(.accept ⟨1023, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨1007, of_decide_eq_true rfl⟩)
(.accept ⟨1027, of_decide_eq_true rfl⟩)))))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨701, of_decide_eq_true rfl⟩))
(.reject ⟨412, of_decide_eq_true rfl⟩))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨532, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨910, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1268, of_decide_eq_true rfl⟩)
(.accept ⟨1270, of_decide_eq_true rfl⟩))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩))))))))
(.reject ⟨181, of_decide_eq_true rfl⟩)))
(.reject ⟨582, of_decide_eq_true rfl⟩))))))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked51 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959568 371368373738309684804636499014542756652519432 cert51 = true := by
  decide +kernel
/-- The coverage subtree at node 49; `checked49` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert49 : Certificate 151 1510 1149 := .split ⟨4, of_decide_eq_true rfl⟩ cert50 cert51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked49 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 371368373738309684804636499014542756652519432 cert49 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 371368373738309684804636499014542756652519432 2140872900188407515244803121955714630839959568 371368373738309684804636499014542756652519448 ⟨4, of_decide_eq_true rfl⟩ cert50 cert51 (by decide +kernel) checked50 checked51
/-- The coverage subtree at node 52; `checked52` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert52 : Certificate 151 1510 1149 := (.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨709, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨710, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨436, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨437, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨711, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨444, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨715, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨718, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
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
(.accept ⟨250, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨274, of_decide_eq_true rfl⟩)
(.accept ⟨280, of_decide_eq_true rfl⟩))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨838, of_decide_eq_true rfl⟩)
(.accept ⟨848, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨878, of_decide_eq_true rfl⟩)
(.accept ⟨888, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨438, of_decide_eq_true rfl⟩)
(.accept ⟨448, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨580, of_decide_eq_true rfl⟩)
(.accept ⟨588, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨478, of_decide_eq_true rfl⟩)
(.accept ⟨612, of_decide_eq_true rfl⟩))
(.reject ⟨404, of_decide_eq_true rfl⟩)))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1046, of_decide_eq_true rfl⟩)
(.accept ⟨1056, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1086, of_decide_eq_true rfl⟩)
(.reject ⟨404, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨708, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩)))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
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
(.accept ⟨251, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨275, of_decide_eq_true rfl⟩)
(.accept ⟨281, of_decide_eq_true rfl⟩))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨839, of_decide_eq_true rfl⟩)
(.accept ⟨849, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨879, of_decide_eq_true rfl⟩)
(.accept ⟨889, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨439, of_decide_eq_true rfl⟩)
(.accept ⟨449, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨581, of_decide_eq_true rfl⟩)
(.accept ⟨589, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨479, of_decide_eq_true rfl⟩)
(.accept ⟨613, of_decide_eq_true rfl⟩))
(.reject ⟨404, of_decide_eq_true rfl⟩)))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1047, of_decide_eq_true rfl⟩)
(.accept ⟨1057, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1087, of_decide_eq_true rfl⟩)
(.reject ⟨404, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨708, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩)))))
(.reject ⟨412, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨910, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨676, of_decide_eq_true rfl⟩)
(.accept ⟨686, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨746, of_decide_eq_true rfl⟩)
(.accept ⟨754, of_decide_eq_true rfl⟩)))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1204, of_decide_eq_true rfl⟩)
(.accept ⟨1214, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨774, of_decide_eq_true rfl⟩))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨677, of_decide_eq_true rfl⟩)
(.accept ⟨687, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨747, of_decide_eq_true rfl⟩)
(.accept ⟨755, of_decide_eq_true rfl⟩)))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1205, of_decide_eq_true rfl⟩)
(.accept ⟨1215, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩)))))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨708, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩))))
(.reject ⟨773, of_decide_eq_true rfl⟩)))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨69, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨513, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨758, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨64, of_decide_eq_true rfl⟩)
(.accept ⟨74, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨84, of_decide_eq_true rfl⟩)
(.accept ⟨94, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨286, of_decide_eq_true rfl⟩)
(.accept ⟨294, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨302, of_decide_eq_true rfl⟩)
(.accept ⟨310, of_decide_eq_true rfl⟩))))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨172, of_decide_eq_true rfl⟩)
(.accept ⟨180, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨368, of_decide_eq_true rfl⟩)
(.accept ⟨376, of_decide_eq_true rfl⟩)))
(.reject ⟨66, of_decide_eq_true rfl⟩)))
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨898, of_decide_eq_true rfl⟩)
(.accept ⟨908, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨918, of_decide_eq_true rfl⟩)
(.accept ⟨928, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨823, of_decide_eq_true rfl⟩)))
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨41, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨204, of_decide_eq_true rfl⟩)
(.accept ⟨212, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨400, of_decide_eq_true rfl⟩)
(.accept ⟨408, of_decide_eq_true rfl⟩)))
(.reject ⟨823, of_decide_eq_true rfl⟩)))))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨65, of_decide_eq_true rfl⟩)
(.accept ⟨75, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨85, of_decide_eq_true rfl⟩)
(.accept ⟨95, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨287, of_decide_eq_true rfl⟩)
(.accept ⟨295, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨303, of_decide_eq_true rfl⟩)
(.accept ⟨311, of_decide_eq_true rfl⟩))))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨173, of_decide_eq_true rfl⟩)
(.accept ⟨181, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨369, of_decide_eq_true rfl⟩)
(.accept ⟨377, of_decide_eq_true rfl⟩)))
(.reject ⟨66, of_decide_eq_true rfl⟩)))
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨899, of_decide_eq_true rfl⟩)
(.accept ⟨909, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨919, of_decide_eq_true rfl⟩)
(.accept ⟨929, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨823, of_decide_eq_true rfl⟩)))
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨41, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨205, of_decide_eq_true rfl⟩)
(.accept ⟨213, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨401, of_decide_eq_true rfl⟩)
(.accept ⟨409, of_decide_eq_true rfl⟩)))
(.reject ⟨823, of_decide_eq_true rfl⟩)))))))
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨490, of_decide_eq_true rfl⟩)
(.accept ⟨500, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨506, of_decide_eq_true rfl⟩)
(.accept ⟨516, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1098, of_decide_eq_true rfl⟩)
(.accept ⟨1108, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1114, of_decide_eq_true rfl⟩)
(.accept ⟨1124, of_decide_eq_true rfl⟩))))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨491, of_decide_eq_true rfl⟩)
(.accept ⟨501, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨507, of_decide_eq_true rfl⟩)
(.accept ⟨517, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1099, of_decide_eq_true rfl⟩)
(.accept ⟨1109, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1115, of_decide_eq_true rfl⟩)
(.accept ⟨1125, of_decide_eq_true rfl⟩))))))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨717, of_decide_eq_true rfl⟩))
(.reject ⟨708, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨68, of_decide_eq_true rfl⟩)))
(.reject ⟨412, of_decide_eq_true rfl⟩))
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨532, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨910, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨714, of_decide_eq_true rfl⟩)
(.accept ⟨717, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨720, of_decide_eq_true rfl⟩)
(.accept ⟨724, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨776, of_decide_eq_true rfl⟩)
(.accept ⟨779, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨782, of_decide_eq_true rfl⟩)
(.accept ⟨786, of_decide_eq_true rfl⟩))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1242, of_decide_eq_true rfl⟩)
(.accept ⟨1245, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1248, of_decide_eq_true rfl⟩)
(.accept ⟨1252, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨806, of_decide_eq_true rfl⟩)
(.accept ⟨809, of_decide_eq_true rfl⟩))
(.reject ⟨66, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨818, of_decide_eq_true rfl⟩)
(.accept ⟨822, of_decide_eq_true rfl⟩))))
(.reject ⟨823, of_decide_eq_true rfl⟩))))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨708, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩))))))))
(.reject ⟨582, of_decide_eq_true rfl⟩))))))
(.reject ⟨29, of_decide_eq_true rfl⟩)))
(.reject ⟨827, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩)))))))
(.reject ⟨181, of_decide_eq_true rfl⟩))))
(.reject ⟨606, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.reject ⟨507, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨699, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked52 : Certificate.checkMask projection candidates clauses 2140872900198792108961872777212775623498399744 371368373727925091087566843757481763994079240 cert52 = true := by
  decide +kernel
/-- The coverage subtree at node 48; `checked48` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert48 : Certificate 151 1510 1149 := .split ⟨113, of_decide_eq_true rfl⟩ cert49 cert52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked48 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 371368373727925091087566843757481763994079240 cert48 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 371368373727925091087566843757481763994079240 2140872900198792108961872777212775623498399744 371368373738309684804636499014542756652519432 ⟨113, of_decide_eq_true rfl⟩ cert49 cert52 (by decide +kernel) checked49 checked52
/-- The coverage subtree at node 53; `checked53` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert53 : Certificate 151 1510 1149 := (.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨218, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨75, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨76, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨219, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨220, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨221, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨222, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨223, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨225, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨226, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨436, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨444, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨6, of_decide_eq_true rfl⟩)
(.accept ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨16, of_decide_eq_true rfl⟩)
(.accept ⟨850, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨230, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨244, of_decide_eq_true rfl⟩)
(.accept ⟨252, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))
(.reject ⟨910, of_decide_eq_true rfl⟩))
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨440, of_decide_eq_true rfl⟩)
(.accept ⟨642, of_decide_eq_true rfl⟩))
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨1048, of_decide_eq_true rfl⟩)
(.accept ⟨1186, of_decide_eq_true rfl⟩)))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨450, of_decide_eq_true rfl⟩)
(.accept ⟨646, of_decide_eq_true rfl⟩))
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨1058, of_decide_eq_true rfl⟩)
(.accept ⟨1190, of_decide_eq_true rfl⟩))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨230, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨582, of_decide_eq_true rfl⟩)
(.accept ⟨590, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨658, of_decide_eq_true rfl⟩)
(.accept ⟨662, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩)))
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨910, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨678, of_decide_eq_true rfl⟩)
(.accept ⟨1206, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨688, of_decide_eq_true rfl⟩)
(.accept ⟨1216, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨230, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨748, of_decide_eq_true rfl⟩)
(.accept ⟨756, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩))))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨774, of_decide_eq_true rfl⟩)))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨46, of_decide_eq_true rfl⟩)
(.accept ⟨880, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨56, of_decide_eq_true rfl⟩)
(.accept ⟨890, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨480, of_decide_eq_true rfl⟩)
(.accept ⟨1088, of_decide_eq_true rfl⟩))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.reject ⟨205, of_decide_eq_true rfl⟩)))
(.reject ⟨907, of_decide_eq_true rfl⟩))
(.reject ⟨773, of_decide_eq_true rfl⟩))
(.reject ⟨209, of_decide_eq_true rfl⟩)))
(.reject ⟨204, of_decide_eq_true rfl⟩))
(.reject ⟨709, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨212, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨8, of_decide_eq_true rfl⟩)
(.accept ⟨18, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨48, of_decide_eq_true rfl⟩)
(.accept ⟨58, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨842, of_decide_eq_true rfl⟩)
(.accept ⟨852, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨882, of_decide_eq_true rfl⟩)
(.accept ⟨892, of_decide_eq_true rfl⟩))))
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨442, of_decide_eq_true rfl⟩)
(.accept ⟨452, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1050, of_decide_eq_true rfl⟩)
(.accept ⟨1060, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨482, of_decide_eq_true rfl⟩)
(.accept ⟨1090, of_decide_eq_true rfl⟩))
(.reject ⟨205, of_decide_eq_true rfl⟩)))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩)))
(.reject ⟨412, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨910, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨680, of_decide_eq_true rfl⟩)
(.accept ⟨690, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1208, of_decide_eq_true rfl⟩)
(.accept ⟨1218, of_decide_eq_true rfl⟩)))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩))))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨774, of_decide_eq_true rfl⟩))
(.reject ⟨773, of_decide_eq_true rfl⟩)))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))
(.reject ⟨213, of_decide_eq_true rfl⟩))))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨686, of_decide_eq_true rfl⟩))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨7, of_decide_eq_true rfl⟩)
(.accept ⟨841, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨17, of_decide_eq_true rfl⟩)
(.accept ⟨851, of_decide_eq_true rfl⟩)))
(.reject ⟨910, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨441, of_decide_eq_true rfl⟩)
(.accept ⟨643, of_decide_eq_true rfl⟩))
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨1049, of_decide_eq_true rfl⟩)
(.accept ⟨1187, of_decide_eq_true rfl⟩)))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨451, of_decide_eq_true rfl⟩)
(.accept ⟨647, of_decide_eq_true rfl⟩))
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨1059, of_decide_eq_true rfl⟩)
(.accept ⟨1191, of_decide_eq_true rfl⟩)))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨230, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨245, of_decide_eq_true rfl⟩)
(.accept ⟨253, of_decide_eq_true rfl⟩))
(.reject ⟨910, of_decide_eq_true rfl⟩))
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨583, of_decide_eq_true rfl⟩)
(.accept ⟨591, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨659, of_decide_eq_true rfl⟩)
(.accept ⟨663, of_decide_eq_true rfl⟩))))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨701, of_decide_eq_true rfl⟩))
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨910, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨679, of_decide_eq_true rfl⟩)
(.accept ⟨1207, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨689, of_decide_eq_true rfl⟩)
(.accept ⟨1217, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨230, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨749, of_decide_eq_true rfl⟩)
(.accept ⟨757, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.accept ⟨47, of_decide_eq_true rfl⟩)
(.accept ⟨481, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.accept ⟨881, of_decide_eq_true rfl⟩)
(.accept ⟨1089, of_decide_eq_true rfl⟩)))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨57, of_decide_eq_true rfl⟩)
(.accept ⟨891, of_decide_eq_true rfl⟩))
(.reject ⟨205, of_decide_eq_true rfl⟩)))
(.reject ⟨907, of_decide_eq_true rfl⟩))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨701, of_decide_eq_true rfl⟩))
(.reject ⟨773, of_decide_eq_true rfl⟩))
(.reject ⟨209, of_decide_eq_true rfl⟩)))
(.reject ⟨204, of_decide_eq_true rfl⟩))
(.reject ⟨709, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨212, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨9, of_decide_eq_true rfl⟩)
(.accept ⟨19, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨49, of_decide_eq_true rfl⟩)
(.accept ⟨59, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨843, of_decide_eq_true rfl⟩)
(.accept ⟨853, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨883, of_decide_eq_true rfl⟩)
(.accept ⟨893, of_decide_eq_true rfl⟩))))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨443, of_decide_eq_true rfl⟩)
(.accept ⟨453, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1051, of_decide_eq_true rfl⟩)
(.accept ⟨1061, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨483, of_decide_eq_true rfl⟩)
(.accept ⟨1091, of_decide_eq_true rfl⟩))
(.reject ⟨205, of_decide_eq_true rfl⟩))))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨701, of_decide_eq_true rfl⟩))
(.reject ⟨412, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨910, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨681, of_decide_eq_true rfl⟩)
(.accept ⟨691, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1209, of_decide_eq_true rfl⟩)
(.accept ⟨1219, of_decide_eq_true rfl⟩)))))
(.reject ⟨773, of_decide_eq_true rfl⟩)))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))
(.reject ⟨213, of_decide_eq_true rfl⟩))))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨197, of_decide_eq_true rfl⟩))))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨69, of_decide_eq_true rfl⟩))
(.reject ⟨12, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨758, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨66, of_decide_eq_true rfl⟩)
(.accept ⟨76, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨86, of_decide_eq_true rfl⟩)
(.accept ⟨96, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨900, of_decide_eq_true rfl⟩)
(.accept ⟨910, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨920, of_decide_eq_true rfl⟩)
(.accept ⟨930, of_decide_eq_true rfl⟩))))
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨492, of_decide_eq_true rfl⟩)
(.accept ⟨1100, of_decide_eq_true rfl⟩))
(.reject ⟨205, of_decide_eq_true rfl⟩))
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨508, of_decide_eq_true rfl⟩)
(.accept ⟨518, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1116, of_decide_eq_true rfl⟩)
(.accept ⟨1126, of_decide_eq_true rfl⟩))))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩)))
(.reject ⟨212, of_decide_eq_true rfl⟩))
(.reject ⟨210, of_decide_eq_true rfl⟩))
(.reject ⟨204, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨202, of_decide_eq_true rfl⟩))
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨709, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨68, of_decide_eq_true rfl⟩)
(.accept ⟨78, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨88, of_decide_eq_true rfl⟩)
(.accept ⟨98, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨288, of_decide_eq_true rfl⟩)
(.accept ⟨296, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨304, of_decide_eq_true rfl⟩)
(.accept ⟨312, of_decide_eq_true rfl⟩))))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨174, of_decide_eq_true rfl⟩)
(.accept ⟨182, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨370, of_decide_eq_true rfl⟩)
(.accept ⟨378, of_decide_eq_true rfl⟩)))
(.reject ⟨66, of_decide_eq_true rfl⟩)))
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨902, of_decide_eq_true rfl⟩)
(.accept ⟨912, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨922, of_decide_eq_true rfl⟩)
(.accept ⟨932, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨823, of_decide_eq_true rfl⟩)))
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨41, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨206, of_decide_eq_true rfl⟩)
(.accept ⟨214, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨402, of_decide_eq_true rfl⟩)
(.accept ⟨410, of_decide_eq_true rfl⟩)))
(.reject ⟨823, of_decide_eq_true rfl⟩)))))
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨494, of_decide_eq_true rfl⟩)
(.accept ⟨1102, of_decide_eq_true rfl⟩))
(.reject ⟨205, of_decide_eq_true rfl⟩))
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨510, of_decide_eq_true rfl⟩)
(.accept ⟨520, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1118, of_decide_eq_true rfl⟩)
(.accept ⟨1128, of_decide_eq_true rfl⟩))))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨295, of_decide_eq_true rfl⟩))
(.reject ⟨208, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨68, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨36, of_decide_eq_true rfl⟩))
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨11, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨16, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨41, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨202, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨1004, of_decide_eq_true rfl⟩)
(.accept ⟨1024, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨1008, of_decide_eq_true rfl⟩)
(.accept ⟨1028, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨68, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨778, of_decide_eq_true rfl⟩))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨686, of_decide_eq_true rfl⟩))
(.reject ⟨532, of_decide_eq_true rfl⟩))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨67, of_decide_eq_true rfl⟩)
(.accept ⟨77, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨87, of_decide_eq_true rfl⟩)
(.accept ⟨97, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨901, of_decide_eq_true rfl⟩)
(.accept ⟨911, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨921, of_decide_eq_true rfl⟩)
(.accept ⟨931, of_decide_eq_true rfl⟩))))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨493, of_decide_eq_true rfl⟩)
(.accept ⟨1101, of_decide_eq_true rfl⟩))
(.reject ⟨205, of_decide_eq_true rfl⟩))
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨509, of_decide_eq_true rfl⟩)
(.accept ⟨519, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1117, of_decide_eq_true rfl⟩)
(.accept ⟨1127, of_decide_eq_true rfl⟩)))))
(.reject ⟨212, of_decide_eq_true rfl⟩))
(.reject ⟨210, of_decide_eq_true rfl⟩))
(.reject ⟨204, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨202, of_decide_eq_true rfl⟩))
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨709, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨69, of_decide_eq_true rfl⟩)
(.accept ⟨79, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨89, of_decide_eq_true rfl⟩)
(.accept ⟨99, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨289, of_decide_eq_true rfl⟩)
(.accept ⟨297, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨305, of_decide_eq_true rfl⟩)
(.accept ⟨313, of_decide_eq_true rfl⟩))))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨175, of_decide_eq_true rfl⟩)
(.accept ⟨183, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨371, of_decide_eq_true rfl⟩)
(.accept ⟨379, of_decide_eq_true rfl⟩)))
(.reject ⟨66, of_decide_eq_true rfl⟩)))
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨41, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨207, of_decide_eq_true rfl⟩)
(.accept ⟨215, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨403, of_decide_eq_true rfl⟩)
(.accept ⟨411, of_decide_eq_true rfl⟩))))))
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨903, of_decide_eq_true rfl⟩)
(.accept ⟨913, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨923, of_decide_eq_true rfl⟩)
(.accept ⟨933, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨823, of_decide_eq_true rfl⟩)))
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨495, of_decide_eq_true rfl⟩)
(.accept ⟨1103, of_decide_eq_true rfl⟩))
(.reject ⟨205, of_decide_eq_true rfl⟩))
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨511, of_decide_eq_true rfl⟩)
(.accept ⟨521, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1119, of_decide_eq_true rfl⟩)
(.accept ⟨1129, of_decide_eq_true rfl⟩))))
(.reject ⟨208, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨68, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨36, of_decide_eq_true rfl⟩))
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨11, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨16, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨41, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨202, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨1005, of_decide_eq_true rfl⟩)
(.accept ⟨1025, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨1009, of_decide_eq_true rfl⟩)
(.accept ⟨1029, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨68, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨701, of_decide_eq_true rfl⟩))
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨212, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨910, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨721, of_decide_eq_true rfl⟩)
(.accept ⟨725, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨783, of_decide_eq_true rfl⟩)
(.accept ⟨787, of_decide_eq_true rfl⟩)))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1249, of_decide_eq_true rfl⟩)
(.accept ⟨1253, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨66, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨819, of_decide_eq_true rfl⟩)
(.accept ⟨823, of_decide_eq_true rfl⟩))
(.reject ⟨823, of_decide_eq_true rfl⟩))))))
(.reject ⟨36, of_decide_eq_true rfl⟩))
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨16, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨41, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1269, of_decide_eq_true rfl⟩)
(.accept ⟨1271, of_decide_eq_true rfl⟩))))))))))))))))))))
(.reject ⟨898, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨198, of_decide_eq_true rfl⟩)))))
(.reject ⟨582, of_decide_eq_true rfl⟩)))))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨606, of_decide_eq_true rfl⟩))
(.reject ⟨526, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.reject ⟨507, of_decide_eq_true rfl⟩))))
(.reject ⟨229, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨179, of_decide_eq_true rfl⟩))))
(.reject ⟨74, of_decide_eq_true rfl⟩)))
(.reject ⟨196, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked53 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714905717866496 371368373727925091087566843757481489116172296 cert53 = true := by
  decide +kernel
/-- The coverage subtree at node 47; `checked47` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert47 : Certificate 151 1510 1149 := .split ⟨38, of_decide_eq_true rfl⟩ cert48 cert53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked47 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 371368373727925091087566843757481489116172296 cert47 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 371368373727925091087566843757481489116172296 2140872900188407515244803121955714905717866496 371368373727925091087566843757481763994079240 ⟨38, of_decide_eq_true rfl⟩ cert48 cert53 (by decide +kernel) checked48 checked53
/-- The coverage subtree at node 54; `checked54` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert54 : Certificate 151 1510 1149 := (.reject ⟨912, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked54 : Certificate.checkMask projection candidates clauses 2497684823364897485509374614318088414935646208 14556450551435120822995351395107705020485640 cert54 = true := by
  decide +kernel
/-- The coverage subtree at node 46; `checked46` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert46 : Certificate 151 1510 1149 := .split ⟨148, of_decide_eq_true rfl⟩ cert47 cert54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked46 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 14556450551435120822995351395107705020485640 cert46 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 14556450551435120822995351395107705020485640 2497684823364897485509374614318088414935646208 371368373727925091087566843757481489116172296 ⟨148, of_decide_eq_true rfl⟩ cert47 cert54 (by decide +kernel) checked47 checked54
/-- The coverage subtree at node 55; `checked55` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert55 : Certificate 151 1510 1149 := (.reject ⟨792, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked55 : Certificate.checkMask projection candidates clauses 2140873070329590975714034853643018346724065280 14556280410251660353763619707803989136379912 cert55 = true := by
  decide +kernel
/-- The coverage subtree at node 45; `checked45` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert45 : Certificate 151 1510 1149 := .split ⟨127, of_decide_eq_true rfl⟩ cert46 cert55
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked45 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 14556280410251660353763619707803989136379912 cert45 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 14556280410251660353763619707803989136379912 2140873070329590975714034853643018346724065280 14556450551435120822995351395107705020485640 ⟨127, of_decide_eq_true rfl⟩ cert46 cert55 (by decide +kernel) checked46 checked55
/-- The coverage subtree at node 56; `checked56` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert56 : Certificate 151 1510 1149 := (.reject ⟨424, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked56 : Certificate.checkMask projection candidates clauses 2140872900188407515244803158849202778259062784 14556280410251660353763582814315841717276680 cert56 = true := by
  decide +kernel
/-- The coverage subtree at node 44; `checked44` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert44 : Certificate 151 1510 1149 := .split ⟨65, of_decide_eq_true rfl⟩ cert45 cert56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked44 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 14556280410251660353763582814315841717276680 cert44 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 14556280410251660353763582814315841717276680 2140872900188407515244803158849202778259062784 14556280410251660353763619707803989136379912 ⟨65, of_decide_eq_true rfl⟩ cert45 cert56 (by decide +kernel) checked45 checked56
/-- The coverage subtree at node 57; `checked57` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert57 : Certificate 151 1510 1149 := (.reject ⟨900, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked57 : Certificate.checkMask projection candidates clauses 2152023272787672826815570981092038811592949760 3405907810986348782995723677991660964286472 cert57 = true := by
  decide +kernel
/-- The coverage subtree at node 43; `checked43` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert43 : Certificate 151 1510 1149 := .split ⟨143, of_decide_eq_true rfl⟩ cert44 cert57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked43 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 3405907810986348782995723677991660964286472 cert43 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 3405907810986348782995723677991660964286472 2152023272787672826815570981092038811592949760 14556280410251660353763582814315841717276680 ⟨143, of_decide_eq_true rfl⟩ cert44 cert57 (by decide +kernel) checked44 checked57
/-- The coverage subtree at node 58; `checked58` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert58 : Certificate 151 1510 1149 := (.reject ⟨502, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked58 : Certificate.checkMask projection candidates clauses 2140872900188407515247220973594943889189371904 3405907810986348780577872038762402614874120 cert58 = true := by
  decide +kernel
/-- The coverage subtree at node 42; `checked42` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert42 : Certificate 151 1510 1149 := .split ⟨81, of_decide_eq_true rfl⟩ cert43 cert58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked42 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 3405907810986348780577872038762402614874120 cert42 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 3405907810986348780577872038762402614874120 2140872900188407515247220973594943889189371904 3405907810986348782995723677991660964286472 ⟨81, of_decide_eq_true rfl⟩ cert43 cert58 (by decide +kernel) checked43 checked58
/-- The coverage subtree at node 59; `checked59` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert59 : Certificate 151 1510 1149 := (.reject ⟨500, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked59 : Certificate.checkMask projection candidates clauses 2140872900188407515246012047775329260014665728 3405907810986348779368946219147773440167944 cert59 = true := by
  decide +kernel
/-- The coverage subtree at node 41; `checked41` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert41 : Certificate 151 1510 1149 := .split ⟨80, of_decide_eq_true rfl⟩ cert42 cert59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked41 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 3405907810986348779368946219147773440167944 cert41 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 3405907810986348779368946219147773440167944 2140872900188407515246012047775329260014665728 3405907810986348780577872038762402614874120 ⟨80, of_decide_eq_true rfl⟩ cert42 cert59 (by decide +kernel) checked42 checked59
/-- The coverage subtree at node 60; `checked60` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert60 : Certificate 151 1510 1149 := (.reject ⟨894, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked60 : Certificate.checkMask projection candidates clauses 2143660493338223843137495086739795676028207104 618314661170020886676981435066728251920392 cert60 = true := by
  decide +kernel
/-- The coverage subtree at node 40; `checked40` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert40 : Certificate 151 1510 1149 := .split ⟨141, of_decide_eq_true rfl⟩ cert41 cert60
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked40 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 618314661170020886676981435066728251920392 cert40 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 618314661170020886676981435066728251920392 2143660493338223843137495086739795676028207104 3405907810986348779368946219147773440167944 ⟨141, of_decide_eq_true rfl⟩ cert41 cert60 (by decide +kernel) checked41 checked60
/-- The coverage subtree at node 61; `checked61` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert61 : Certificate 151 1510 1149 := (.reject ⟨876, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked61 : Certificate.checkMask projection candidates clauses 2141221349332134556231389617553724761488490496 269865517442979900090485837056597603389448 cert61 = true := by
  decide +kernel
/-- The coverage subtree at node 39; `checked39` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert39 : Certificate 151 1510 1149 := .split ⟨138, of_decide_eq_true rfl⟩ cert40 cert61
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked39 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 269865517442979900090485837056597603389448 cert39 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 269865517442979900090485837056597603389448 2141221349332134556231389617553724761488490496 618314661170020886676981435066728251920392 ⟨138, of_decide_eq_true rfl⟩ cert40 cert61 (by decide +kernel) checked40 checked61
/-- The coverage subtree at node 62; `checked62` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert62 : Certificate 151 1510 1149 := (.reject ⟨742, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked62 : Certificate.checkMask projection candidates clauses 2140872900520714514191032090181666395910045696 269865185135980953861517611104832533303304 cert62 = true := by
  decide +kernel
/-- The coverage subtree at node 38; `checked38` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert38 : Certificate 151 1510 1149 := .split ⟨118, of_decide_eq_true rfl⟩ cert39 cert62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked38 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 269865185135980953861517611104832533303304 cert38 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 269865185135980953861517611104832533303304 2140872900520714514191032090181666395910045696 269865517442979900090485837056597603389448 ⟨118, of_decide_eq_true rfl⟩ cert39 cert62 (by decide +kernel) checked39 checked62
/-- The coverage subtree at node 63; `checked63` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert63 : Certificate 151 1510 1149 := (.reject ⟨649, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked63 : Certificate.checkMask projection candidates clauses 2140872900188417656449604947790926604465602560 269865185125839749059691775892858907660296 cert63 = true := by
  decide +kernel
/-- The coverage subtree at node 37; `checked37` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert37 : Certificate 151 1510 1149 := .split ⟨103, of_decide_eq_true rfl⟩ cert38 cert63
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked37 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 269865185125839749059691775892858907660296 cert37 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 269865185125839749059691775892858907660296 2140872900188417656449604947790926604465602560 269865185135980953861517611104832533303304 ⟨103, of_decide_eq_true rfl⟩ cert38 cert63 (by decide +kernel) checked38 checked63
/-- The coverage subtree at node 64; `checked64` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert64 : Certificate 151 1510 1149 := (.reject ⟨869, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked64 : Certificate.checkMask projection candidates clauses 2141047124760271035738096369754719696164225024 95640613262319255766443976887793583394824 cert64 = true := by
  decide +kernel
/-- The coverage subtree at node 36; `checked36` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert36 : Certificate 151 1510 1149 := .split ⟨137, of_decide_eq_true rfl⟩ cert37 cert64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked36 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 95640613262319255766443976887793583394824 cert36 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 95640613262319255766443976887793583394824 2141047124760271035738096369754719696164225024 269865185125839749059691775892858907660296 ⟨137, of_decide_eq_true rfl⟩ cert37 cert64 (by decide +kernel) checked37 checked64
/-- The coverage subtree at node 65; `checked65` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert65 : Certificate 151 1510 1149 := (.reject ⟨863, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked65 : Certificate.checkMask projection candidates clauses 2140960012474339275491449745855217163502092288 8528327330559009119820077385260921262088 cert65 = true := by
  decide +kernel
/-- The coverage subtree at node 35; `checked35` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert35 : Certificate 151 1510 1149 := .split ⟨136, of_decide_eq_true rfl⟩ cert36 cert65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked35 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 8528327330559009119820077385260921262088 cert35 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 8528327330559009119820077385260921262088 2140960012474339275491449745855217163502092288 95640613262319255766443976887793583394824 ⟨136, of_decide_eq_true rfl⟩ cert36 cert65 (by decide +kernel) checked36 checked65
/-- The coverage subtree at node 66; `checked66` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert66 : Certificate 151 1510 1149 := (.reject ⟨522, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked66 : Certificate.checkMask projection candidates clauses 2140872900188407515264145935069548697635258368 8528327330558989777006963551194125963272 cert66 = true := by
  decide +kernel
/-- The coverage subtree at node 34; `checked34` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert34 : Certificate 151 1510 1149 := .split ⟨84, of_decide_eq_true rfl⟩ cert35 cert66
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked34 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 8528327330558989777006963551194125963272 cert34 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 8528327330558989777006963551194125963272 2140872900188407515264145935069548697635258368 8528327330559009119820077385260921262088 ⟨84, of_decide_eq_true rfl⟩ cert35 cert66 (by decide +kernel) checked35 checked66
/-- The coverage subtree at node 67; `checked67` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert67 : Certificate 151 1510 1149 := (.reject ⟨855, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked67 : Certificate.checkMask projection candidates clauses 2140878344706278250260218535949433539131342848 3083809459823974361592969832285834579976 cert67 = true := by
  decide +kernel
/-- The coverage subtree at node 33; `checked33` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert33 : Certificate 151 1510 1149 := .split ⟨132, of_decide_eq_true rfl⟩ cert34 cert67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked33 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 3083809459823974361592969832285834579976 cert33 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 3083809459823974361592969832285834579976 2140878344706278250260218535949433539131342848 8528327330558989777006963551194125963272 ⟨132, of_decide_eq_true rfl⟩ cert34 cert67 (by decide +kernel) checked34 checked67
/-- The coverage subtree at node 68; `checked68` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert68 : Certificate 151 1510 1149 := (.reject ⟨780, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked68 : Certificate.checkMask projection candidates clauses 2140872921456055447803457088416627595325472768 3062541811891415707626508919321349066760 cert68 = true := by
  decide +kernel
/-- The coverage subtree at node 32; `checked32` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert32 : Certificate 151 1510 1149 := .split ⟨124, of_decide_eq_true rfl⟩ cert33 cert68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked32 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 3062541811891415707626508919321349066760 cert32 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 3062541811891415707626508919321349066760 2140872921456055447803457088416627595325472768 3083809459823974361592969832285834579976 ⟨124, of_decide_eq_true rfl⟩ cert33 cert68 (by decide +kernel) checked33 checked68
/-- The coverage subtree at node 69; `checked69` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert69 : Certificate 151 1510 1149 := (.reject ⟨828, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked69 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839963648 3062541811891415707626508919321349062664 cert69 = true := by
  decide +kernel
/-- The coverage subtree at node 31; `checked31` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert31 : Certificate 151 1510 1149 := .split ⟨12, of_decide_eq_true rfl⟩ cert32 cert69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked31 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 3062541811891415707626508919321349062664 cert31 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 3062541811891415707626508919321349062664 2140872900188407515244803121955714630839963648 3062541811891415707626508919321349066760 ⟨12, of_decide_eq_true rfl⟩ cert32 cert69 (by decide +kernel) checked32 checked69
/-- The coverage subtree at node 70; `checked70` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert70 : Certificate 151 1510 1149 := (.reject ⟨656, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked70 : Certificate.checkMask projection candidates clauses 2140872900188569774521632335319106208850247680 3062541649632138878413145527743338774536 cert70 = true := by
  decide +kernel
/-- The coverage subtree at node 30; `checked30` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert30 : Certificate 151 1510 1149 := .split ⟨107, of_decide_eq_true rfl⟩ cert31 cert70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked30 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 3062541649632138878413145527743338774536 cert30 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 3062541649632138878413145527743338774536 2140872900188569774521632335319106208850247680 3062541811891415707626508919321349062664 ⟨107, of_decide_eq_true rfl⟩ cert31 cert70 (by decide +kernel) checked31 checked70
/-- The coverage subtree at node 71; `checked71` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert71 : Certificate 151 1510 1149 := (.reject ⟨6, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked71 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959560 3062541649632138878413145527743338774528 cert71 = true := by
  decide +kernel
/-- The coverage subtree at node 29; `checked29` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert29 : Certificate 151 1510 1149 := .split ⟨3, of_decide_eq_true rfl⟩ cert30 cert71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked29 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 3062541649632138878413145527743338774528 cert29 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 3062541649632138878413145527743338774528 2140872900188407515244803121955714630839959560 3062541649632138878413145527743338774536 ⟨3, of_decide_eq_true rfl⟩ cert30 cert71 (by decide +kernel) checked30 checked71
/-- The coverage subtree at node 72; `checked72` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert72 : Certificate 151 1510 1149 := (.reject ⟨148, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked72 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630907068416 3062541649632138878413145527743271665664 cert72 = true := by
  decide +kernel
/-- The coverage subtree at node 28; `checked28` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert28 : Certificate 151 1510 1149 := .split ⟨26, of_decide_eq_true rfl⟩ cert29 cert72
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked28 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 3062541649632138878413145527743271665664 cert28 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 3062541649632138878413145527743271665664 2140872900188407515244803121955714630907068416 3062541649632138878413145527743338774528 ⟨26, of_decide_eq_true rfl⟩ cert29 cert72 (by decide +kernel) checked29 checked72
/-- The coverage subtree at node 73; `checked73` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert73 : Certificate 151 1510 1149 := (.reject ⟨660, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked73 : Certificate.checkMask projection candidates clauses 2140872900188732033798461548682497786860535808 3062541325113585219986418744587251089408 cert73 = true := by
  decide +kernel
/-- The coverage subtree at node 27; `checked27` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert27 : Certificate 151 1510 1149 := .split ⟨108, of_decide_eq_true rfl⟩ cert28 cert73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked27 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 3062541325113585219986418744587251089408 cert27 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 3062541325113585219986418744587251089408 2140872900188732033798461548682497786860535808 3062541649632138878413145527743271665664 ⟨108, of_decide_eq_true rfl⟩ cert28 cert73 (by decide +kernel) checked28 checked73
/-- The coverage subtree at node 74; `checked74` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert74 : Certificate 151 1510 1149 := (.reject ⟨355, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked74 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955996105816670208 3062541325113585219986418463112274378752 cert74 = true := by
  decide +kernel
/-- The coverage subtree at node 26; `checked26` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert26 : Certificate 151 1510 1149 := .split ⟨48, of_decide_eq_true rfl⟩ cert27 cert74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked26 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 3062541325113585219986418463112274378752 cert26 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 3062541325113585219986418463112274378752 2140872900188407515244803121955996105816670208 3062541325113585219986418744587251089408 ⟨48, of_decide_eq_true rfl⟩ cert27 cert74 (by decide +kernel) checked27 checked74
/-- The coverage subtree at node 75; `checked75` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert75 : Certificate 151 1510 1149 := (.reject ⟨141, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked75 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630856736768 3062541325113585219986418463112257601536 cert75 = true := by
  decide +kernel
/-- The coverage subtree at node 25; `checked25` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert25 : Certificate 151 1510 1149 := .split ⟨24, of_decide_eq_true rfl⟩ cert26 cert75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked25 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 3062541325113585219986418463112257601536 cert25 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 3062541325113585219986418463112257601536 2140872900188407515244803121955714630856736768 3062541325113585219986418463112274378752 ⟨24, of_decide_eq_true rfl⟩ cert26 cert75 (by decide +kernel) checked26 checked75
/-- The coverage subtree at node 76; `checked76` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert76 : Certificate 151 1510 1149 := (.reject ⟨551, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked76 : Certificate.checkMask projection candidates clauses 2140872900188407517720683200526475180638208000 3062541325111109339907847702562459353088 cert76 = true := by
  decide +kernel
/-- The coverage subtree at node 24; `checked24` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert24 : Certificate 151 1510 1149 := .split ⟨91, of_decide_eq_true rfl⟩ cert25 cert76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked24 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 3062541325111109339907847702562459353088 cert24 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 3062541325111109339907847702562459353088 2140872900188407517720683200526475180638208000 3062541325113585219986418463112257601536 ⟨91, of_decide_eq_true rfl⟩ cert25 cert76 (by decide +kernel) checked25 checked76
/-- The coverage subtree at node 77; `checked77` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert77 : Certificate 151 1510 1149 := (.reject ⟨307, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked77 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955749815212048384 3062541325111109339907847667378087264256 cert77 = true := by
  decide +kernel
/-- The coverage subtree at node 23; `checked23` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert23 : Certificate 151 1510 1149 := .split ⟨45, of_decide_eq_true rfl⟩ cert24 cert77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked23 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 3062541325111109339907847667378087264256 cert23 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 3062541325111109339907847667378087264256 2140872900188407515244803121955749815212048384 3062541325111109339907847702562459353088 ⟨45, of_decide_eq_true rfl⟩ cert24 cert77 (by decide +kernel) checked24 checked77
/-- The coverage subtree at node 78; `checked78` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert78 : Certificate 151 1510 1149 := (.reject ⟨283, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked78 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955719028886470656 3062541325111109339907847662980040753152 cert78 = true := by
  decide +kernel
/-- The coverage subtree at node 22; `checked22` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert22 : Certificate 151 1510 1149 := .split ⟨42, of_decide_eq_true rfl⟩ cert23 cert78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked22 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 3062541325111109339907847662980040753152 cert22 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 3062541325111109339907847662980040753152 2140872900188407515244803121955719028886470656 3062541325111109339907847667378087264256 ⟨42, of_decide_eq_true rfl⟩ cert23 cert78 (by decide +kernel) checked23 checked78
/-- The coverage subtree at node 79; `checked79` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert79 : Certificate 151 1510 1149 := (.reject ⟨642, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked79 : Certificate.checkMask projection candidates clauses 2140872900188410050546003578414517624246370304 3062541322575808139451388859986634342400 cert79 = true := by
  decide +kernel
/-- The coverage subtree at node 21; `checked21` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert21 : Certificate 151 1510 1149 := .split ⟨101, of_decide_eq_true rfl⟩ cert22 cert79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked21 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 3062541322575808139451388859986634342400 cert21 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 3062541322575808139451388859986634342400 2140872900188410050546003578414517624246370304 3062541325111109339907847662980040753152 ⟨101, of_decide_eq_true rfl⟩ cert22 cert79 (by decide +kernel) checked22 checked79
/-- The coverage subtree at node 80; `checked80` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert80 : Certificate 151 1510 1149 := (.reject ⟨650, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked80 : Certificate.checkMask projection candidates clauses 2140872900188427797654406773626138578091245568 3062541302293398535799718436039383056384 cert80 = true := by
  decide +kernel
/-- The coverage subtree at node 20; `checked20` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert20 : Certificate 151 1510 1149 := .split ⟨104, of_decide_eq_true rfl⟩ cert21 cert80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked20 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 3062541302293398535799718436039383056384 cert20 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 3062541302293398535799718436039383056384 2140872900188427797654406773626138578091245568 3062541322575808139451388859986634342400 ⟨104, of_decide_eq_true rfl⟩ cert21 cert80 (by decide +kernel) checked21 checked80
/-- The coverage subtree at node 81; `checked81` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert81 : Certificate 151 1510 1149 := (.reject ⟨420, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked81 : Certificate.checkMask projection candidates clauses 2140872900188407515244803131179086667694735360 3062541302293398535790495064002528280576 cert81 = true := by
  decide +kernel
/-- The coverage subtree at node 19; `checked19` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert19 : Certificate 151 1510 1149 := .split ⟨63, of_decide_eq_true rfl⟩ cert20 cert81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked19 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 3062541302293398535790495064002528280576 cert19 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 3062541302293398535790495064002528280576 2140872900188407515244803131179086667694735360 3062541302293398535799718436039383056384 ⟨63, of_decide_eq_true rfl⟩ cert20 cert81 (by decide +kernel) checked20 checked81
/-- The coverage subtree at node 83; `checked83` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert83 : Certificate 151 1510 1149 := (.reject ⟨840, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked83 : Certificate.checkMask projection candidates clauses 2140875622447342882752510828952574084985651200 340282366925890828083498213344475611136 cert83 = true := by
  decide +kernel
/-- The coverage subtree at node 85; `checked85` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert85 : Certificate 151 1510 1149 := (.reject ⟨841, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked85 : Certificate.checkMask projection candidates clauses 2140875622447342882752510828952582881078673408 340282387208300431735168628495633874944 cert85 = true := by
  decide +kernel
/-- The coverage subtree at node 87; `checked87` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert87 : Certificate 151 1510 1149 := (.reject ⟨842, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked87 : Certificate.checkMask projection candidates clauses 2140875622447363165162114480623006828329959424 1020847100767767755010247419411919011840 cert87 = true := by
  decide +kernel
/-- The coverage subtree at node 89; `checked89` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert89 : Certificate 151 1510 1149 := (.reject ⟨847, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked89 : Certificate.checkMask projection candidates clauses 2140876303012097007039041407372221691866382336 340282366925890828231072157138059001856 cert89 = true := by
  decide +kernel
/-- The coverage subtree at node 94; `checked94` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert94 : Certificate 151 1510 1149 := (.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1277, of_decide_eq_true rfl⟩)
(.accept ⟨1287, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1311, of_decide_eq_true rfl⟩)
(.accept ⟨1321, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1399, of_decide_eq_true rfl⟩)
(.accept ⟨1403, of_decide_eq_true rfl⟩))
(.reject ⟨907, of_decide_eq_true rfl⟩)))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1278, of_decide_eq_true rfl⟩)
(.accept ⟨1288, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1312, of_decide_eq_true rfl⟩)
(.accept ⟨1322, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1400, of_decide_eq_true rfl⟩)
(.accept ⟨1404, of_decide_eq_true rfl⟩))
(.reject ⟨907, of_decide_eq_true rfl⟩)))))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1323, of_decide_eq_true rfl⟩)
(.accept ⟨1333, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1337, of_decide_eq_true rfl⟩)
(.accept ⟨1347, of_decide_eq_true rfl⟩)))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1324, of_decide_eq_true rfl⟩)
(.accept ⟨1334, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1338, of_decide_eq_true rfl⟩)
(.accept ⟨1348, of_decide_eq_true rfl⟩)))))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.reject ⟨582, of_decide_eq_true rfl⟩)))))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1279, of_decide_eq_true rfl⟩)
(.accept ⟨1289, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1313, of_decide_eq_true rfl⟩)
(.reject ⟨404, of_decide_eq_true rfl⟩)))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1325, of_decide_eq_true rfl⟩)
(.accept ⟨1335, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1339, of_decide_eq_true rfl⟩)
(.accept ⟨1349, of_decide_eq_true rfl⟩)))
(.reject ⟨582, of_decide_eq_true rfl⟩)))))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨1280, of_decide_eq_true rfl⟩)
(.accept ⟨1314, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.accept ⟨1326, of_decide_eq_true rfl⟩)
(.accept ⟨1340, of_decide_eq_true rfl⟩))
(.reject ⟨582, of_decide_eq_true rfl⟩)))))
(.reject ⟨839, of_decide_eq_true rfl⟩))))
(.reject ⟨736, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))
(.reject ⟨412, of_decide_eq_true rfl⟩))
(.reject ⟨411, of_decide_eq_true rfl⟩))))
(.reject ⟨623, of_decide_eq_true rfl⟩))
(.reject ⟨502, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨500, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨501, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.accept ⟨1457, of_decide_eq_true rfl⟩)
(.accept ⟨1458, of_decide_eq_true rfl⟩))
(.reject ⟨907, of_decide_eq_true rfl⟩))
(.reject ⟨851, of_decide_eq_true rfl⟩))
(.reject ⟨761, of_decide_eq_true rfl⟩)))
(.reject ⟨411, of_decide_eq_true rfl⟩))))
(.reject ⟨498, of_decide_eq_true rfl⟩)))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨701, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1415, of_decide_eq_true rfl⟩)
(.accept ⟨1425, of_decide_eq_true rfl⟩))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨686, of_decide_eq_true rfl⟩))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1416, of_decide_eq_true rfl⟩)
(.accept ⟨1426, of_decide_eq_true rfl⟩))))
(.reject ⟨623, of_decide_eq_true rfl⟩))
(.reject ⟨502, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨500, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.accept ⟨1465, of_decide_eq_true rfl⟩)
(.accept ⟨1466, of_decide_eq_true rfl⟩)))))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.accept ⟨1417, of_decide_eq_true rfl⟩)
(.accept ⟨1418, of_decide_eq_true rfl⟩))
(.reject ⟨736, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))
(.reject ⟨617, of_decide_eq_true rfl⟩))
(.reject ⟨502, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨500, of_decide_eq_true rfl⟩))))
(.reject ⟨411, of_decide_eq_true rfl⟩))))
(.reject ⟨773, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨532, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.accept ⟨1443, of_decide_eq_true rfl⟩)
(.accept ⟨1446, of_decide_eq_true rfl⟩))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.accept ⟨1444, of_decide_eq_true rfl⟩)
(.accept ⟨1447, of_decide_eq_true rfl⟩))
(.reject ⟨736, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))
(.reject ⟨411, of_decide_eq_true rfl⟩))))
(.reject ⟨502, of_decide_eq_true rfl⟩))
(.reject ⟨499, of_decide_eq_true rfl⟩))
(.reject ⟨851, of_decide_eq_true rfl⟩))
(.reject ⟨623, of_decide_eq_true rfl⟩))
(.reject ⟨582, of_decide_eq_true rfl⟩))))
(.reject ⟨35, of_decide_eq_true rfl⟩))))))
(.reject ⟨475, of_decide_eq_true rfl⟩)))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨709, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨710, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨436, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨437, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨711, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨444, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨715, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨718, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1281, of_decide_eq_true rfl⟩)
(.accept ⟨1290, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1315, of_decide_eq_true rfl⟩)
(.reject ⟨404, of_decide_eq_true rfl⟩)))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨513, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨758, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1327, of_decide_eq_true rfl⟩)
(.accept ⟨1336, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1341, of_decide_eq_true rfl⟩)
(.accept ⟨1350, of_decide_eq_true rfl⟩))))
(.reject ⟨582, of_decide_eq_true rfl⟩))))))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨1282, of_decide_eq_true rfl⟩)
(.accept ⟨1316, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨513, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨758, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.accept ⟨1328, of_decide_eq_true rfl⟩)
(.accept ⟨1342, of_decide_eq_true rfl⟩)))
(.reject ⟨582, of_decide_eq_true rfl⟩))))))
(.reject ⟨839, of_decide_eq_true rfl⟩))))
(.reject ⟨412, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.accept ⟨1419, of_decide_eq_true rfl⟩)
(.accept ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨773, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨513, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨532, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨758, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.accept ⟨1445, of_decide_eq_true rfl⟩)
(.accept ⟨1448, of_decide_eq_true rfl⟩)))
(.reject ⟨582, of_decide_eq_true rfl⟩))))))))
(.reject ⟨408, of_decide_eq_true rfl⟩)))
(.reject ⟨475, of_decide_eq_true rfl⟩)))
(.reject ⟨845, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨736, of_decide_eq_true rfl⟩))))))))
(.reject ⟨181, of_decide_eq_true rfl⟩))))
(.reject ⟨606, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.reject ⟨507, of_decide_eq_true rfl⟩)))))
(.reject ⟨617, of_decide_eq_true rfl⟩))
(.reject ⟨502, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨500, of_decide_eq_true rfl⟩))))
(.reject ⟨411, of_decide_eq_true rfl⟩))))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨699, of_decide_eq_true rfl⟩)))
(.reject ⟨912, of_decide_eq_true rfl⟩))
(.reject ⟨901, of_decide_eq_true rfl⟩))
(.reject ⟨834, of_decide_eq_true rfl⟩))
(.reject ⟨792, of_decide_eq_true rfl⟩))
(.reject ⟨640, of_decide_eq_true rfl⟩))
(.reject ⟨419, of_decide_eq_true rfl⟩))
(.reject ⟨422, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.reject ⟨145, of_decide_eq_true rfl⟩))
(.reject ⟨593, of_decide_eq_true rfl⟩))
(.reject ⟨150, of_decide_eq_true rfl⟩))
(.reject ⟨424, of_decide_eq_true rfl⟩))
(.reject ⟨900, of_decide_eq_true rfl⟩))
(.reject ⟨876, of_decide_eq_true rfl⟩))
(.reject ⟨826, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨823, of_decide_eq_true rfl⟩))
(.reject ⟨657, of_decide_eq_true rfl⟩))
(.reject ⟨355, of_decide_eq_true rfl⟩))
(.reject ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨555, of_decide_eq_true rfl⟩))
(.reject ⟨522, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))
(.reject ⟨307, of_decide_eq_true rfl⟩))
(.reject ⟨285, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked94 : Certificate.checkMask projection candidates clauses 2140876303012097007039041554946174281542795264 1399581375145824852594202250447123791216640 cert94 = true := by
  decide +kernel
/-- The coverage subtree at node 95; `checked95` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert95 : Certificate 151 1510 1149 := (.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.reject ⟨852, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨502, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨500, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨501, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.reject ⟨854, of_decide_eq_true rfl⟩)
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.accept ⟨1473, of_decide_eq_true rfl⟩)
(.accept ⟨1474, of_decide_eq_true rfl⟩))
(.reject ⟨773, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨532, of_decide_eq_true rfl⟩)
(.accept ⟨1493, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩)))))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.reject ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨548, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.accept ⟨1475, of_decide_eq_true rfl⟩)
(.accept ⟨1476, of_decide_eq_true rfl⟩))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨279, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨532, of_decide_eq_true rfl⟩)
(.accept ⟨1494, of_decide_eq_true rfl⟩)))))
(.reject ⟨365, of_decide_eq_true rfl⟩))
(.reject ⟨736, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))
(.reject ⟨617, of_decide_eq_true rfl⟩))))))
(.reject ⟨356, of_decide_eq_true rfl⟩))
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨709, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨710, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨436, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨437, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨711, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨444, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.accept ⟨1477, of_decide_eq_true rfl⟩)
(.accept ⟨1478, of_decide_eq_true rfl⟩))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨279, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨513, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨532, of_decide_eq_true rfl⟩)
(.accept ⟨1495, of_decide_eq_true rfl⟩))))))
(.reject ⟨845, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨365, of_decide_eq_true rfl⟩))
(.reject ⟨736, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))
(.reject ⟨606, of_decide_eq_true rfl⟩))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.reject ⟨507, of_decide_eq_true rfl⟩))))
(.reject ⟨179, of_decide_eq_true rfl⟩))))))
(.reject ⟨617, of_decide_eq_true rfl⟩))))))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨699, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨823, of_decide_eq_true rfl⟩))
(.reject ⟨42, of_decide_eq_true rfl⟩))
(.reject ⟨498, of_decide_eq_true rfl⟩))
(.reject ⟨321, of_decide_eq_true rfl⟩))
(.reject ⟨26, of_decide_eq_true rfl⟩))
(.reject ⟨15, of_decide_eq_true rfl⟩))
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨912, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨148, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨150, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨424, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨661, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨913, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨918, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨877, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨860, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨862, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨649, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨866, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨867, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨868, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨870, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨871, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨872, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.accept ⟨1483, of_decide_eq_true rfl⟩)
(.accept ⟨1484, of_decide_eq_true rfl⟩))
(.reject ⟨671, of_decide_eq_true rfl⟩))
(.reject ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨548, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨413, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.accept ⟨1485, of_decide_eq_true rfl⟩)
(.accept ⟨1486, of_decide_eq_true rfl⟩))
(.reject ⟨736, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))
(.reject ⟨617, of_decide_eq_true rfl⟩)))))))
(.reject ⟨899, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨773, of_decide_eq_true rfl⟩))
(.reject ⟨760, of_decide_eq_true rfl⟩))
(.reject ⟨544, of_decide_eq_true rfl⟩))
(.reject ⟨675, of_decide_eq_true rfl⟩))
(.reject ⟨525, of_decide_eq_true rfl⟩))
(.reject ⟨543, of_decide_eq_true rfl⟩))
(.reject ⟨307, of_decide_eq_true rfl⟩))
(.reject ⟨280, of_decide_eq_true rfl⟩))
(.reject ⟨537, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨69, of_decide_eq_true rfl⟩))
(.reject ⟨12, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨532, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨676, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨915, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨1496, of_decide_eq_true rfl⟩)
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨823, of_decide_eq_true rfl⟩))
(.reject ⟨671, of_decide_eq_true rfl⟩))
(.reject ⟨623, of_decide_eq_true rfl⟩))
(.reject ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨548, of_decide_eq_true rfl⟩))
(.reject ⟨525, of_decide_eq_true rfl⟩))
(.reject ⟨543, of_decide_eq_true rfl⟩))
(.reject ⟨307, of_decide_eq_true rfl⟩))
(.reject ⟨280, of_decide_eq_true rfl⟩))
(.reject ⟨537, of_decide_eq_true rfl⟩))
(.reject ⟨36, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨413, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨1497, of_decide_eq_true rfl⟩)
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨823, of_decide_eq_true rfl⟩))
(.reject ⟨736, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨368, of_decide_eq_true rfl⟩)))
(.reject ⟨617, of_decide_eq_true rfl⟩))
(.reject ⟨525, of_decide_eq_true rfl⟩))
(.reject ⟨543, of_decide_eq_true rfl⟩))
(.reject ⟨307, of_decide_eq_true rfl⟩))
(.reject ⟨280, of_decide_eq_true rfl⟩))
(.reject ⟨537, of_decide_eq_true rfl⟩))
(.reject ⟨36, of_decide_eq_true rfl⟩))
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨17, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨41, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.accept ⟨1507, of_decide_eq_true rfl⟩)))
(.reject ⟨22, of_decide_eq_true rfl⟩)))))))
(.reject ⟨181, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨582, of_decide_eq_true rfl⟩)))))))
(.reject ⟨356, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨672, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨548, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨413, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨442, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨443, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨145, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨211, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨551, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨553, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨554, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨591, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨421, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨423, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨628, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨710, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨436, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨437, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨151, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨511, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨711, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨444, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨914, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨296, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨916, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨917, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.accept ⟨1487, of_decide_eq_true rfl⟩)
(.accept ⟨1488, of_decide_eq_true rfl⟩))
(.reject ⟨760, of_decide_eq_true rfl⟩))
(.reject ⟨544, of_decide_eq_true rfl⟩))
(.reject ⟨675, of_decide_eq_true rfl⟩))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨513, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨532, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨557, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨676, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨758, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨915, of_decide_eq_true rfl⟩)
(.accept ⟨1498, of_decide_eq_true rfl⟩))
(.reject ⟨911, of_decide_eq_true rfl⟩))))
(.reject ⟨582, of_decide_eq_true rfl⟩)))))))))))))
(.reject ⟨899, of_decide_eq_true rfl⟩))
(.reject ⟨845, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨823, of_decide_eq_true rfl⟩))
(.reject ⟨736, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))
(.reject ⟨78, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨617, of_decide_eq_true rfl⟩))
(.reject ⟨525, of_decide_eq_true rfl⟩))
(.reject ⟨543, of_decide_eq_true rfl⟩))
(.reject ⟨280, of_decide_eq_true rfl⟩))
(.reject ⟨536, of_decide_eq_true rfl⟩))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨699, of_decide_eq_true rfl⟩))
(.reject ⟨648, of_decide_eq_true rfl⟩)))
(.reject ⟨606, of_decide_eq_true rfl⟩)))))
(.reject ⟨243, of_decide_eq_true rfl⟩)))
(.reject ⟨556, of_decide_eq_true rfl⟩))))))
(.reject ⟨180, of_decide_eq_true rfl⟩))))))))))))))))))))
(.reject ⟨865, of_decide_eq_true rfl⟩))
(.reject ⟨581, of_decide_eq_true rfl⟩)))))))))))))
(.reject ⟨786, of_decide_eq_true rfl⟩))
(.reject ⟨763, of_decide_eq_true rfl⟩))
(.reject ⟨653, of_decide_eq_true rfl⟩))
(.reject ⟨37, of_decide_eq_true rfl⟩))
(.reject ⟨636, of_decide_eq_true rfl⟩))
(.reject ⟨415, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨51, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨178, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨476, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked95 : Certificate.checkMask projection candidates clauses 2140881747529967742054456968939893189834178560 1394136857275089837178788256728215499833344 cert95 = true := by
  decide +kernel
/-- The coverage subtree at node 93; `checked93` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert93 : Certificate 151 1510 1149 := .split ⟨132, of_decide_eq_true rfl⟩ cert94 cert95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked93 : Certificate.checkMask projection candidates clauses 2140876303012097007039041554946174281542795264 1394136857275089837178788256728215499833344 cert93 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140876303012097007039041554946174281542795264 1394136857275089837178788256728215499833344 2140881747529967742054456968939893189834178560 1399581375145824852594202250447123791216640 ⟨132, of_decide_eq_true rfl⟩ cert94 cert95 (by decide +kernel) checked94 checked95
/-- The coverage subtree at node 96; `checked96` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert96 : Certificate 151 1510 1149 := (.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨218, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨75, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨76, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨219, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨220, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨221, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨222, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨223, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨225, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨226, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨234, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨436, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨444, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.split ⟨35, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨547, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨866, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨867, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨868, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨870, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨871, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨872, of_decide_eq_true rfl⟩)
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1283, of_decide_eq_true rfl⟩)
(.accept ⟨1291, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1401, of_decide_eq_true rfl⟩)
(.accept ⟨1405, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨1317, of_decide_eq_true rfl⟩)
(.reject ⟨907, of_decide_eq_true rfl⟩))
(.reject ⟨205, of_decide_eq_true rfl⟩)))
(.reject ⟨502, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨500, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨501, of_decide_eq_true rfl⟩)
(.accept ⟨1459, of_decide_eq_true rfl⟩)))
(.reject ⟨205, of_decide_eq_true rfl⟩))))
(.reject ⟨204, of_decide_eq_true rfl⟩))
(.reject ⟨709, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨212, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1285, of_decide_eq_true rfl⟩)
(.accept ⟨1293, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1319, of_decide_eq_true rfl⟩)
(.reject ⟨205, of_decide_eq_true rfl⟩)))
(.reject ⟨736, of_decide_eq_true rfl⟩))))
(.reject ⟨502, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨500, of_decide_eq_true rfl⟩))))
(.reject ⟨412, of_decide_eq_true rfl⟩))
(.reject ⟨411, of_decide_eq_true rfl⟩)))))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1421, of_decide_eq_true rfl⟩)
(.accept ⟨1427, of_decide_eq_true rfl⟩))
(.reject ⟨204, of_decide_eq_true rfl⟩))
(.reject ⟨709, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨212, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1423, of_decide_eq_true rfl⟩)
(.reject ⟨408, of_decide_eq_true rfl⟩)))))
(.reject ⟨502, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨500, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨1467, of_decide_eq_true rfl⟩)
(.reject ⟨709, of_decide_eq_true rfl⟩))
(.reject ⟨411, of_decide_eq_true rfl⟩))))))
(.reject ⟨773, of_decide_eq_true rfl⟩))
(.reject ⟨475, of_decide_eq_true rfl⟩)))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨758, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1329, of_decide_eq_true rfl⟩)
(.reject ⟨205, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1343, of_decide_eq_true rfl⟩)
(.accept ⟨1351, of_decide_eq_true rfl⟩)))
(.reject ⟨204, of_decide_eq_true rfl⟩))
(.reject ⟨709, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨212, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1331, of_decide_eq_true rfl⟩)
(.reject ⟨205, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1345, of_decide_eq_true rfl⟩)
(.accept ⟨1352, of_decide_eq_true rfl⟩)))
(.reject ⟨736, of_decide_eq_true rfl⟩))))))
(.reject ⟨411, of_decide_eq_true rfl⟩)))))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.reject ⟨778, of_decide_eq_true rfl⟩)))
(.reject ⟨582, of_decide_eq_true rfl⟩))
(.reject ⟨502, of_decide_eq_true rfl⟩))
(.reject ⟨501, of_decide_eq_true rfl⟩))
(.reject ⟨532, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩)))))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨686, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨237, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨844, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1284, of_decide_eq_true rfl⟩)
(.accept ⟨1292, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1402, of_decide_eq_true rfl⟩)
(.accept ⟨1406, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨1318, of_decide_eq_true rfl⟩)
(.reject ⟨907, of_decide_eq_true rfl⟩))
(.reject ⟨205, of_decide_eq_true rfl⟩)))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨701, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1422, of_decide_eq_true rfl⟩)
(.accept ⟨1428, of_decide_eq_true rfl⟩)))
(.reject ⟨773, of_decide_eq_true rfl⟩)))
(.reject ⟨502, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨500, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨501, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.accept ⟨1460, of_decide_eq_true rfl⟩)
(.accept ⟨1468, of_decide_eq_true rfl⟩))))
(.reject ⟨205, of_decide_eq_true rfl⟩))))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨758, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1330, of_decide_eq_true rfl⟩)
(.reject ⟨205, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1344, of_decide_eq_true rfl⟩)
(.reject ⟨232, of_decide_eq_true rfl⟩)))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨701, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.reject ⟨778, of_decide_eq_true rfl⟩)))))
(.reject ⟨502, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨501, of_decide_eq_true rfl⟩))
(.reject ⟨242, of_decide_eq_true rfl⟩)))
(.reject ⟨204, of_decide_eq_true rfl⟩))
(.reject ⟨709, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨212, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨1286, of_decide_eq_true rfl⟩)
(.accept ⟨1320, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨758, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.accept ⟨1332, of_decide_eq_true rfl⟩)
(.accept ⟨1346, of_decide_eq_true rfl⟩))))))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨701, of_decide_eq_true rfl⟩))
(.reject ⟨412, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨1424, of_decide_eq_true rfl⟩)
(.reject ⟨773, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.accept ⟨1449, of_decide_eq_true rfl⟩))))))
(.reject ⟨839, of_decide_eq_true rfl⟩))
(.reject ⟨736, of_decide_eq_true rfl⟩))))
(.reject ⟨502, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨500, of_decide_eq_true rfl⟩))))
(.reject ⟨411, of_decide_eq_true rfl⟩)))))
(.reject ⟨898, of_decide_eq_true rfl⟩)))
(.reject ⟨786, of_decide_eq_true rfl⟩))
(.reject ⟨780, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨677, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.reject ⟨451, of_decide_eq_true rfl⟩))
(.reject ⟨427, of_decide_eq_true rfl⟩))
(.reject ⟨415, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨51, of_decide_eq_true rfl⟩))
(.reject ⟨174, of_decide_eq_true rfl⟩)))
(.reject ⟨200, of_decide_eq_true rfl⟩))
(.reject ⟨199, of_decide_eq_true rfl⟩))
(.reject ⟨197, of_decide_eq_true rfl⟩)))
(.reject ⟨44, of_decide_eq_true rfl⟩)))
(.reject ⟨912, of_decide_eq_true rfl⟩))
(.reject ⟨901, of_decide_eq_true rfl⟩))
(.reject ⟨792, of_decide_eq_true rfl⟩))
(.reject ⟨424, of_decide_eq_true rfl⟩))
(.reject ⟨900, of_decide_eq_true rfl⟩))
(.reject ⟨876, of_decide_eq_true rfl⟩))
(.reject ⟨873, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨823, of_decide_eq_true rfl⟩))
(.reject ⟨659, of_decide_eq_true rfl⟩))
(.reject ⟨640, of_decide_eq_true rfl⟩))
(.reject ⟨419, of_decide_eq_true rfl⟩))
(.reject ⟨422, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.reject ⟨145, of_decide_eq_true rfl⟩))
(.reject ⟨593, of_decide_eq_true rfl⟩))
(.reject ⟨6, of_decide_eq_true rfl⟩))
(.reject ⟨151, of_decide_eq_true rfl⟩))
(.reject ⟨657, of_decide_eq_true rfl⟩))
(.reject ⟨615, of_decide_eq_true rfl⟩))
(.reject ⟨355, of_decide_eq_true rfl⟩))
(.reject ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨555, of_decide_eq_true rfl⟩))
(.reject ⟨526, of_decide_eq_true rfl⟩))
(.reject ⟨522, of_decide_eq_true rfl⟩))
(.reject ⟨229, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))
(.reject ⟨307, of_decide_eq_true rfl⟩))
(.reject ⟨285, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.reject ⟨852, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨502, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨500, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨501, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.reject ⟨854, of_decide_eq_true rfl⟩)
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨1479, of_decide_eq_true rfl⟩)
(.reject ⟨709, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨212, of_decide_eq_true rfl⟩)
(.accept ⟨1481, of_decide_eq_true rfl⟩)))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨686, of_decide_eq_true rfl⟩))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨237, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨844, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨1480, of_decide_eq_true rfl⟩)
(.reject ⟨709, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨212, of_decide_eq_true rfl⟩)
(.accept ⟨1482, of_decide_eq_true rfl⟩)))
(.reject ⟨898, of_decide_eq_true rfl⟩)))
(.reject ⟨786, of_decide_eq_true rfl⟩))
(.reject ⟨780, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨677, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.reject ⟨451, of_decide_eq_true rfl⟩))
(.reject ⟨427, of_decide_eq_true rfl⟩))
(.reject ⟨415, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨51, of_decide_eq_true rfl⟩))
(.reject ⟨174, of_decide_eq_true rfl⟩)))
(.reject ⟨200, of_decide_eq_true rfl⟩))
(.reject ⟨199, of_decide_eq_true rfl⟩))
(.reject ⟨197, of_decide_eq_true rfl⟩))))
(.reject ⟨901, of_decide_eq_true rfl⟩))
(.reject ⟨760, of_decide_eq_true rfl⟩))
(.reject ⟨544, of_decide_eq_true rfl⟩))
(.reject ⟨859, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨656, of_decide_eq_true rfl⟩))
(.reject ⟨640, of_decide_eq_true rfl⟩))
(.reject ⟨509, of_decide_eq_true rfl⟩))
(.reject ⟨632, of_decide_eq_true rfl⟩))
(.reject ⟨615, of_decide_eq_true rfl⟩))
(.reject ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨549, of_decide_eq_true rfl⟩))
(.reject ⟨520, of_decide_eq_true rfl⟩))
(.reject ⟨438, of_decide_eq_true rfl⟩))
(.reject ⟨443, of_decide_eq_true rfl⟩))
(.reject ⟨419, of_decide_eq_true rfl⟩))
(.reject ⟨422, of_decide_eq_true rfl⟩))
(.reject ⟨145, of_decide_eq_true rfl⟩))
(.reject ⟨593, of_decide_eq_true rfl⟩))
(.reject ⟨281, of_decide_eq_true rfl⟩))
(.reject ⟨428, of_decide_eq_true rfl⟩))
(.reject ⟨526, of_decide_eq_true rfl⟩))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.reject ⟨229, of_decide_eq_true rfl⟩))
(.reject ⟨321, of_decide_eq_true rfl⟩))
(.reject ⟨205, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨69, of_decide_eq_true rfl⟩))
(.reject ⟨228, of_decide_eq_true rfl⟩))
(.reject ⟨6, of_decide_eq_true rfl⟩))
(.reject ⟨149, of_decide_eq_true rfl⟩))
(.reject ⟨26, of_decide_eq_true rfl⟩))
(.reject ⟨15, of_decide_eq_true rfl⟩))
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨912, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨148, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨150, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨151, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨214, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨424, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨442, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨443, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨145, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨585, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨588, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨296, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨586, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨591, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨423, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨661, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨918, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨877, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨862, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨145, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.accept ⟨1489, of_decide_eq_true rfl⟩)
(.accept ⟨1490, of_decide_eq_true rfl⟩))
(.reject ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨548, of_decide_eq_true rfl⟩))
(.reject ⟨514, of_decide_eq_true rfl⟩))
(.reject ⟨356, of_decide_eq_true rfl⟩))
(.reject ⟨212, of_decide_eq_true rfl⟩))
(.reject ⟨204, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨672, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨548, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨413, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨553, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨916, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨917, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.accept ⟨1491, of_decide_eq_true rfl⟩)
(.accept ⟨1492, of_decide_eq_true rfl⟩))))
(.reject ⟨736, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨899, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨760, of_decide_eq_true rfl⟩))
(.reject ⟨544, of_decide_eq_true rfl⟩))
(.reject ⟨675, of_decide_eq_true rfl⟩))
(.reject ⟨615, of_decide_eq_true rfl⟩))
(.reject ⟨428, of_decide_eq_true rfl⟩))
(.reject ⟨526, of_decide_eq_true rfl⟩))
(.reject ⟨229, of_decide_eq_true rfl⟩))
(.reject ⟨307, of_decide_eq_true rfl⟩))
(.reject ⟨280, of_decide_eq_true rfl⟩))
(.reject ⟨537, of_decide_eq_true rfl⟩))
(.reject ⟨205, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨69, of_decide_eq_true rfl⟩))
(.reject ⟨12, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨227, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨413, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨532, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨237, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨672, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨553, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨557, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨139, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨676, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨758, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨916, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨917, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨1499, of_decide_eq_true rfl⟩)
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨823, of_decide_eq_true rfl⟩))
(.reject ⟨780, of_decide_eq_true rfl⟩))
(.reject ⟨736, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨368, of_decide_eq_true rfl⟩)))
(.reject ⟨615, of_decide_eq_true rfl⟩))
(.reject ⟨280, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))
(.reject ⟨428, of_decide_eq_true rfl⟩))
(.reject ⟨526, of_decide_eq_true rfl⟩))
(.reject ⟨143, of_decide_eq_true rfl⟩))
(.reject ⟨229, of_decide_eq_true rfl⟩))
(.reject ⟨323, of_decide_eq_true rfl⟩))
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨197, of_decide_eq_true rfl⟩))
(.reject ⟨36, of_decide_eq_true rfl⟩))
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨17, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨41, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.accept ⟨1508, of_decide_eq_true rfl⟩)))
(.reject ⟨22, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨677, of_decide_eq_true rfl⟩)))
(.reject ⟨668, of_decide_eq_true rfl⟩))
(.reject ⟨240, of_decide_eq_true rfl⟩))
(.reject ⟨667, of_decide_eq_true rfl⟩))))))
(.reject ⟨427, of_decide_eq_true rfl⟩)))
(.reject ⟨200, of_decide_eq_true rfl⟩))
(.reject ⟨199, of_decide_eq_true rfl⟩))))))))))))))))))
(.reject ⟨592, of_decide_eq_true rfl⟩)))))))))))))))))))
(.reject ⟨786, of_decide_eq_true rfl⟩))
(.reject ⟨415, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨51, of_decide_eq_true rfl⟩))
(.reject ⟨178, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨476, of_decide_eq_true rfl⟩)))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨874, of_decide_eq_true rfl⟩)))
(.reject ⟨655, of_decide_eq_true rfl⟩))))))))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨865, of_decide_eq_true rfl⟩))
(.reject ⟨845, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨606, of_decide_eq_true rfl⟩))
(.reject ⟨581, of_decide_eq_true rfl⟩)))
(.reject ⟨78, of_decide_eq_true rfl⟩)))
(.reject ⟨507, of_decide_eq_true rfl⟩))))))))))))))
(.reject ⟨179, of_decide_eq_true rfl⟩))))
(.reject ⟨74, of_decide_eq_true rfl⟩)))
(.reject ⟨196, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked96 : Certificate.checkMask projection candidates clauses 2140876303012097007039041554946174556420702208 1394136857275089837178788256727940621926400 cert96 = true := by
  decide +kernel
/-- The coverage subtree at node 92; `checked92` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert92 : Certificate 151 1510 1149 := .split ⟨38, of_decide_eq_true rfl⟩ cert93 cert96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked92 : Certificate.checkMask projection candidates clauses 2140876303012097007039041554946174281542795264 1394136857275089837178788256727940621926400 cert92 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140876303012097007039041554946174281542795264 1394136857275089837178788256727940621926400 2140876303012097007039041554946174556420702208 1394136857275089837178788256728215499833344 ⟨38, of_decide_eq_true rfl⟩ cert93 cert96 (by decide +kernel) checked93 checked96
/-- The coverage subtree at node 97; `checked97` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert97 : Certificate 151 1510 1149 := (.reject ⟨435, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked97 : Certificate.checkMask projection candidates clauses 2140876303012097007039046277312657151188008960 1394136857275089837174065890245070976712704 cert97 = true := by
  decide +kernel
/-- The coverage subtree at node 91; `checked91` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert91 : Certificate 151 1510 1149 := .split ⟨72, of_decide_eq_true rfl⟩ cert92 cert97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked91 : Certificate.checkMask projection candidates clauses 2140876303012097007039041554946174281542795264 1394136857275089837174065890245070976712704 cert91 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140876303012097007039041554946174281542795264 1394136857275089837174065890245070976712704 2140876303012097007039046277312657151188008960 1394136857275089837178788256727940621926400 ⟨72, of_decide_eq_true rfl⟩ cert92 cert97 (by decide +kernel) checked92 checked97
/-- The coverage subtree at node 98; `checked98` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert98 : Certificate 151 1510 1149 := (.reject ⟨885, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked98 : Certificate.checkMask projection candidates clauses 2142270099587005170985387537338214804136919040 340282366925890828083498204548382588928 cert98 = true := by
  decide +kernel
/-- The coverage subtree at node 90; `checked90` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert90 : Certificate 151 1510 1149 := .split ⟨140, of_decide_eq_true rfl⟩ cert91 cert98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked90 : Certificate.checkMask projection candidates clauses 2140876303012097007039041554946174281542795264 340282366925890828083498204548382588928 cert90 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140876303012097007039041554946174281542795264 340282366925890828083498204548382588928 2142270099587005170985387537338214804136919040 1394136857275089837174065890245070976712704 ⟨140, of_decide_eq_true rfl⟩ cert91 cert98 (by decide +kernel) checked91 checked98
/-- The coverage subtree at node 88; `checked88` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert88 : Certificate 151 1510 1149 := .split ⟨67, of_decide_eq_true rfl⟩ cert89 cert90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked88 : Certificate.checkMask projection candidates clauses 2140876303012097007039041407372221691866382336 340282366925890828083498204548382588928 cert88 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140876303012097007039041407372221691866382336 340282366925890828083498204548382588928 2140876303012097007039041554946174281542795264 340282366925890828231072157138059001856 ⟨67, of_decide_eq_true rfl⟩ cert89 cert90 (by decide +kernel) checked89 checked90
/-- The coverage subtree at node 86; `checked86` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert86 : Certificate 151 1510 1149 := .split ⟨129, of_decide_eq_true rfl⟩ cert87 cert88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked86 : Certificate.checkMask projection candidates clauses 2140875622447363165162114480623006828329959424 340282366925890828083498204548382588928 cert86 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140875622447363165162114480623006828329959424 340282366925890828083498204548382588928 2140876303012097007039041407372221691866382336 1020847100767767755010247419411919011840 ⟨129, of_decide_eq_true rfl⟩ cert87 cert88 (by decide +kernel) checked87 checked88
/-- The coverage subtree at node 84; `checked84` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert84 : Certificate 151 1510 1149 := .split ⟨104, of_decide_eq_true rfl⟩ cert85 cert86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked84 : Certificate.checkMask projection candidates clauses 2140875622447342882752510828952582881078673408 340282366925890828083498204548382588928 cert84 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140875622447342882752510828952582881078673408 340282366925890828083498204548382588928 2140875622447363165162114480623006828329959424 340282387208300431735168628495633874944 ⟨104, of_decide_eq_true rfl⟩ cert85 cert86 (by decide +kernel) checked85 checked86
/-- The coverage subtree at node 82; `checked82` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert82 : Certificate 151 1510 1149 := .split ⟨43, of_decide_eq_true rfl⟩ cert83 cert84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked82 : Certificate.checkMask projection candidates clauses 2140875622447342882752510828952574084985651200 340282366925890828083498204548382588928 cert82 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140875622447342882752510828952574084985651200 340282366925890828083498204548382588928 2140875622447342882752510828952582881078673408 340282366925890828083498213344475611136 ⟨43, of_decide_eq_true rfl⟩ cert83 cert84 (by decide +kernel) checked83 checked84
/-- The coverage subtree at node 18; `checked18` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert18 : Certificate 151 1510 1149 := .split ⟨131, of_decide_eq_true rfl⟩ cert19 cert82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked18 : Certificate.checkMask projection candidates clauses 2140872900188407515244803121955714630839959552 340282366925890828083498204548382588928 cert18 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2140872900188407515244803121955714630839959552 340282366925890828083498204548382588928 2140875622447342882752510828952574084985651200 3062541302293398535790495064002528280576 ⟨131, of_decide_eq_true rfl⟩ cert19 cert82 (by decide +kernel) checked19 checked82
/-- The coverage subtree at node 16; `checked16` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert16 : Certificate 151 1510 1149 := .split ⟨150, of_decide_eq_true rfl⟩ cert17 cert18
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked16 : Certificate.checkMask projection candidates clauses 713625207482447634186517152506219494457212928 340282366925890828083498204548382588928 cert16 = true := by
  exact Certificate.checkMask_split projection candidates clauses 713625207482447634186517152506219494457212928 340282366925890828083498204548382588928 2140872900188407515244803121955714630839959552 1427248032988326806949114052947699684765335552 ⟨150, of_decide_eq_true rfl⟩ cert17 cert18 (by decide +kernel) checked17 checked18
/-- The coverage subtree at node 14; `checked14` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert14 : Certificate 151 1510 1149 := .split ⟨149, of_decide_eq_true rfl⟩ cert15 cert16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked14 : Certificate.checkMask projection candidates clauses 1361129467693657374167781471926265839616 340282366925890828083498204548382588928 cert14 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1361129467693657374167781471926265839616 340282366925890828083498204548382588928 713625207482447634186517152506219494457212928 713624186635346866419971068222952116573962240 ⟨149, of_decide_eq_true rfl⟩ cert15 cert16 (by decide +kernel) checked15 checked16
/-- The coverage subtree at node 12; `checked12` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert12 : Certificate 151 1510 1149 := .split ⟨93, of_decide_eq_true rfl⟩ cert13 cert14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked12 : Certificate.checkMask projection candidates clauses 1361129467683753853853498429727072845824 340282366925890828083498204548382588928 cert12 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1361129467683753853853498429727072845824 340282366925890828083498204548382588928 1361129467693657374167781471926265839616 340282366935794348397781246747575582720 ⟨93, of_decide_eq_true rfl⟩ cert13 cert14 (by decide +kernel) checked13 checked14
/-- The coverage subtree at node 99; `checked99` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert99 : Certificate 151 1510 1149 := (.reject ⟨808, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked99 : Certificate.checkMask projection candidates clauses 1701411834604692317316873037158841057280 4952364620123597116614377472 cert99 = true := by
  decide +kernel
/-- The coverage subtree at node 11; `checked11` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert11 : Certificate 151 1510 1149 := .split ⟨128, of_decide_eq_true rfl⟩ cert12 cert99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked11 : Certificate.checkMask projection candidates clauses 1361129467683753853853498429727072845824 4952364620123597116614377472 cert11 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1361129467683753853853498429727072845824 4952364620123597116614377472 1701411834604692317316873037158841057280 340282366925890828083498204548382588928 ⟨128, of_decide_eq_true rfl⟩ cert12 cert99 (by decide +kernel) checked12 checked99
/-- The coverage subtree at node 100; `checked100` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert100 : Certificate 151 1510 1149 := (.reject ⟨567, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked100 : Certificate.checkMask projection candidates clauses 1361129467688705614010639950826669342720 604462982076017017880576 cert100 = true := by
  decide +kernel
/-- The coverage subtree at node 10; `checked10` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert10 : Certificate 151 1510 1149 := .split ⟨92, of_decide_eq_true rfl⟩ cert11 cert100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked10 : Certificate.checkMask projection candidates clauses 1361129467683753853853498429727072845824 604462982076017017880576 cert10 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1361129467683753853853498429727072845824 604462982076017017880576 1361129467688705614010639950826669342720 4952364620123597116614377472 ⟨92, of_decide_eq_true rfl⟩ cert11 cert100 (by decide +kernel) checked11 checked100
/-- The coverage subtree at node 101; `checked101` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert101 : Certificate 151 1510 1149 := (.reject ⟨479, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked101 : Certificate.checkMask projection candidates clauses 1361129467683754458316408237041660198912 72268702430527488 cert101 = true := by
  decide +kernel
/-- The coverage subtree at node 9; `checked9` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert9 : Certificate 151 1510 1149 := .split ⟨79, of_decide_eq_true rfl⟩ cert10 cert101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked9 : Certificate.checkMask projection candidates clauses 1361129467683753853853498429727072845824 72268702430527488 cert9 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1361129467683753853853498429727072845824 72268702430527488 1361129467683754458316408237041660198912 604462982076017017880576 ⟨79, of_decide_eq_true rfl⟩ cert10 cert101 (by decide +kernel) checked10 checked101
/-- The coverage subtree at node 102; `checked102` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert102 : Certificate 151 1510 1149 := (.reject ⟨383, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked102 : Certificate.checkMask projection candidates clauses 1361129467683753853853570487321110773760 211108392599552 cert102 = true := by
  decide +kernel
/-- The coverage subtree at node 8; `checked8` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert8 : Certificate 151 1510 1149 := .split ⟨56, of_decide_eq_true rfl⟩ cert9 cert102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked8 : Certificate.checkMask projection candidates clauses 1361129467683753853853498429727072845824 211108392599552 cert8 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1361129467683753853853498429727072845824 211108392599552 1361129467683753853853570487321110773760 72268702430527488 ⟨56, of_decide_eq_true rfl⟩ cert9 cert102 (by decide +kernel) checked9 checked102
/-- The coverage subtree at node 103; `checked103` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert103 : Certificate 151 1510 1149 := (.reject ⟨345, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked103 : Certificate.checkMask projection candidates clauses 1361129467683753853853498570464561201152 70370904244224 cert103 = true := by
  decide +kernel
/-- The coverage subtree at node 7; `checked7` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert7 : Certificate 151 1510 1149 := .split ⟨47, of_decide_eq_true rfl⟩ cert8 cert103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked7 : Certificate.checkMask projection candidates clauses 1361129467683753853853498429727072845824 70370904244224 cert7 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1361129467683753853853498429727072845824 70370904244224 1361129467683753853853498570464561201152 211108392599552 ⟨47, of_decide_eq_true rfl⟩ cert8 cert103 (by decide +kernel) checked8 checked103
/-- The coverage subtree at node 104; `checked104` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert104 : Certificate 151 1510 1149 := (.reject ⟨337, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked104 : Certificate.checkMask projection candidates clauses 1361129467683753853853498500095817023488 2160066560 cert104 = true := by
  decide +kernel
/-- The coverage subtree at node 6; `checked6` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert6 : Certificate 151 1510 1149 := .split ⟨46, of_decide_eq_true rfl⟩ cert7 cert104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked6 : Certificate.checkMask projection candidates clauses 1361129467683753853853498429727072845824 2160066560 cert6 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1361129467683753853853498429727072845824 2160066560 1361129467683753853853498500095817023488 70370904244224 ⟨46, of_decide_eq_true rfl⟩ cert7 cert104 (by decide +kernel) checked7 checked104
/-- The coverage subtree at node 105; `checked105` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert105 : Certificate 151 1510 1149 := (.reject ⟨189, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked105 : Certificate.checkMask projection candidates clauses 1361129467683753853853498429729220329472 12582912 cert105 = true := by
  decide +kernel
/-- The coverage subtree at node 5; `checked5` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert5 : Certificate 151 1510 1149 := .split ⟨31, of_decide_eq_true rfl⟩ cert6 cert105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked5 : Certificate.checkMask projection candidates clauses 1361129467683753853853498429727072845824 12582912 cert5 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1361129467683753853853498429727072845824 12582912 1361129467683753853853498429729220329472 2160066560 ⟨31, of_decide_eq_true rfl⟩ cert6 cert105 (by decide +kernel) checked6 checked105
/-- The coverage subtree at node 106; `checked106` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert106 : Certificate 151 1510 1149 := (.reject ⟨136, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked106 : Certificate.checkMask projection candidates clauses 1361129467683753853853498429727081234432 4194304 cert106 = true := by
  decide +kernel
/-- The coverage subtree at node 4; `checked4` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert4 : Certificate 151 1510 1149 := .split ⟨23, of_decide_eq_true rfl⟩ cert5 cert106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked4 : Certificate.checkMask projection candidates clauses 1361129467683753853853498429727072845824 4194304 cert4 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1361129467683753853853498429727072845824 4194304 1361129467683753853853498429727081234432 12582912 ⟨23, of_decide_eq_true rfl⟩ cert5 cert106 (by decide +kernel) checked5 checked106
/-- The coverage subtree at node 108; `checked108` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert108 : Certificate 151 1510 1149 := (.reject ⟨88, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked108 : Certificate.checkMask projection candidates clauses 1361129467683753853853498429727077040128 549755813888 cert108 = true := by
  decide +kernel
/-- The coverage subtree at node 110; `checked110` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert110 : Certificate 151 1510 1149 := (.reject ⟨89, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked110 : Certificate.checkMask projection candidates clauses 1361129467683753853853498430276832854016 618970019642690137449562112 cert110 = true := by
  decide +kernel
/-- The coverage subtree at node 112; `checked112` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert112 : Certificate 151 1510 1149 := (.reject ⟨90, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked112 : Certificate.checkMask projection candidates clauses 1361129467684372823873141120414282416128 79228162514264337593543950336 cert112 = true := by
  decide +kernel
/-- The coverage subtree at node 114; `checked114` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert114 : Certificate 151 1510 1149 := (.reject ⟨91, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked114 : Certificate.checkMask projection candidates clauses 1361129467763600986387405458007826366464 633825300114114700748351602688 cert114 = true := by
  decide +kernel
/-- The coverage subtree at node 116; `checked116` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert116 : Certificate 151 1510 1149 := (.reject ⟨92, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked116 : Certificate.checkMask projection candidates clauses 1361129468397426286501520158756177969152 664613997892457936451903530140172288 cert116 = true := by
  decide +kernel
/-- The coverage subtree at node 118; `checked118` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert118 : Certificate 151 1510 1149 := (.reject ⟨93, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked118 : Certificate.checkMask projection candidates clauses 1361794082395318744437972062286318141440 44601490397061246283071436545296723011960832 cert118 = true := by
  decide +kernel
/-- The coverage subtree at node 120; `checked120` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert120 : Certificate 151 1510 1149 := (.reject ⟨244, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked120 : Certificate.checkMask projection candidates clauses 44602852191143641601815874517359009330102272 2199023255552 cert120 = true := by
  decide +kernel
/-- The coverage subtree at node 122; `checked122` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert122 : Certificate 151 1510 1149 := (.reject ⟨245, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked122 : Certificate.checkMask projection candidates clauses 44602852191143641601815874517361208353357824 4835703278458516698824704 cert122 = true := by
  decide +kernel
/-- The coverage subtree at node 124; `checked124` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert124 : Certificate 151 1510 1149 := (.reject ⟨246, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked124 : Certificate.checkMask projection candidates clauses 44602852191143641606651577795819725052182528 5070602400912917605986812821504 cert124 = true := by
  decide +kernel
/-- The coverage subtree at node 126; `checked126` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert126 : Certificate 151 1510 1149 := (.reject ⟨251, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked126 : Certificate.checkMask projection candidates clauses 44602852191148712209052490713425711865004032 1099511627776 cert126 = true := by
  decide +kernel
/-- The coverage subtree at node 128; `checked128` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert128 : Certificate 151 1510 1149 := (.reject ⟨506, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked128 : Certificate.checkMask projection candidates clauses 44602852191148712209052490713426811376631808 34359738368 cert128 = true := by
  decide +kernel
/-- The coverage subtree at node 131; `checked131` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert131 : Certificate 151 1510 1149 := (.reject ⟨628, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked131 : Certificate.checkMask projection candidates clauses 44602852191148712209052490713426845736370176 1237940039285380274899386368 cert131 = true := by
  decide +kernel
/-- The coverage subtree at node 133; `checked133` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert133 : Certificate 151 1510 1149 := (.reject ⟨745, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked133 : Certificate.checkMask projection candidates clauses 44602852191148713446992529998807120635494400 9671406556917033397911552 cert133 = true := by
  decide +kernel
/-- The coverage subtree at node 135; `checked135` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert135 : Certificate 151 1510 1149 := (.reject ⟨758, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked135 : Certificate.checkMask projection candidates clauses 44602852191148713456663936555724154033143808 1329227995784915872903807060280606720 cert135 = true := by
  decide +kernel
/-- The coverage subtree at node 156; `checked156` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert156 : Certificate 151 1510 1149 := (.reject ⟨598, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked156 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531214313488384 5954941907906655363769663010344565735432 cert156 = true := by
  decide +kernel
/-- The coverage subtree at node 163; `checked163` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert163 : Certificate 151 1510 1149 := (.reject ⟨1057, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked163 : Certificate.checkMask projection candidates clauses 44602853520376719145100123742573413506482176 1081940546214370199716993581227080753252401160 cert163 = true := by
  decide +kernel
/-- The coverage subtree at node 165; `checked165` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert165 : Certificate 151 1510 1149 := (.reject ⟨108, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked165 : Certificate.checkMask projection candidates clauses 758226699873356659674243108467320981697855488 368316699861390259187850744076285774737440776 cert165 = true := by
  decide +kernel
/-- The coverage subtree at node 167; `checked167` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert167 : Certificate 151 1510 1149 := (.reject ⟨1105, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked167 : Certificate.checkMask projection candidates clauses 758226699873356659674243256041273571374268416 1795564392567350140246136565951828321443774472 cert167 = true := by
  decide +kernel
/-- The coverage subtree at node 191; `checked191` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert191 : Certificate 151 1510 1149 := (.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨20, of_decide_eq_true rfl⟩)
(.accept ⟨30, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨100, of_decide_eq_true rfl⟩)
(.accept ⟨110, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨254, of_decide_eq_true rfl⟩)
(.accept ⟨262, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨314, of_decide_eq_true rfl⟩)
(.accept ⟨320, of_decide_eq_true rfl⟩))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨454, of_decide_eq_true rfl⟩)
(.accept ⟨464, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨522, of_decide_eq_true rfl⟩)
(.accept ⟨532, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨592, of_decide_eq_true rfl⟩)
(.accept ⟨600, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨624, of_decide_eq_true rfl⟩)
(.accept ⟨630, of_decide_eq_true rfl⟩)))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨854, of_decide_eq_true rfl⟩)
(.accept ⟨864, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨934, of_decide_eq_true rfl⟩)
(.accept ⟨944, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1062, of_decide_eq_true rfl⟩)
(.accept ⟨1072, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1130, of_decide_eq_true rfl⟩)
(.accept ⟨1140, of_decide_eq_true rfl⟩))))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨22, of_decide_eq_true rfl⟩)
(.accept ⟨32, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨102, of_decide_eq_true rfl⟩)
(.accept ⟨112, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨256, of_decide_eq_true rfl⟩)
(.accept ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨316, of_decide_eq_true rfl⟩)
(.accept ⟨322, of_decide_eq_true rfl⟩))))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨456, of_decide_eq_true rfl⟩)
(.accept ⟨466, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨594, of_decide_eq_true rfl⟩)
(.accept ⟨602, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨524, of_decide_eq_true rfl⟩)
(.accept ⟨626, of_decide_eq_true rfl⟩))
(.reject ⟨404, of_decide_eq_true rfl⟩))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨856, of_decide_eq_true rfl⟩)
(.accept ⟨866, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨936, of_decide_eq_true rfl⟩)
(.accept ⟨946, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1064, of_decide_eq_true rfl⟩)
(.accept ⟨1074, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1132, of_decide_eq_true rfl⟩)
(.reject ⟨404, of_decide_eq_true rfl⟩))))
(.reject ⟨825, of_decide_eq_true rfl⟩))))
(.reject ⟨181, of_decide_eq_true rfl⟩))))))))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨21, of_decide_eq_true rfl⟩)
(.accept ⟨31, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨101, of_decide_eq_true rfl⟩)
(.accept ⟨111, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨255, of_decide_eq_true rfl⟩)
(.accept ⟨263, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨315, of_decide_eq_true rfl⟩)
(.accept ⟨321, of_decide_eq_true rfl⟩))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨455, of_decide_eq_true rfl⟩)
(.accept ⟨465, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨523, of_decide_eq_true rfl⟩)
(.accept ⟨533, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨593, of_decide_eq_true rfl⟩)
(.accept ⟨601, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨625, of_decide_eq_true rfl⟩)
(.accept ⟨631, of_decide_eq_true rfl⟩)))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨855, of_decide_eq_true rfl⟩)
(.accept ⟨865, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨935, of_decide_eq_true rfl⟩)
(.accept ⟨945, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1063, of_decide_eq_true rfl⟩)
(.accept ⟨1073, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1131, of_decide_eq_true rfl⟩)
(.accept ⟨1141, of_decide_eq_true rfl⟩))))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨23, of_decide_eq_true rfl⟩)
(.accept ⟨33, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨103, of_decide_eq_true rfl⟩)
(.accept ⟨113, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨257, of_decide_eq_true rfl⟩)
(.accept ⟨265, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨317, of_decide_eq_true rfl⟩)
(.accept ⟨323, of_decide_eq_true rfl⟩))))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨457, of_decide_eq_true rfl⟩)
(.accept ⟨467, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨595, of_decide_eq_true rfl⟩)
(.accept ⟨603, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨525, of_decide_eq_true rfl⟩)
(.accept ⟨627, of_decide_eq_true rfl⟩))
(.reject ⟨404, of_decide_eq_true rfl⟩))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨857, of_decide_eq_true rfl⟩)
(.accept ⟨867, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨937, of_decide_eq_true rfl⟩)
(.accept ⟨947, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1065, of_decide_eq_true rfl⟩)
(.accept ⟨1075, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1133, of_decide_eq_true rfl⟩)
(.reject ⟨404, of_decide_eq_true rfl⟩))))
(.reject ⟨825, of_decide_eq_true rfl⟩))))
(.reject ⟨181, of_decide_eq_true rfl⟩))))))))))
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨910, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨648, of_decide_eq_true rfl⟩)
(.accept ⟨652, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨664, of_decide_eq_true rfl⟩)
(.accept ⟨668, of_decide_eq_true rfl⟩)))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1192, of_decide_eq_true rfl⟩)
(.accept ⟨1196, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨649, of_decide_eq_true rfl⟩)
(.accept ⟨653, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨665, of_decide_eq_true rfl⟩)
(.accept ⟨669, of_decide_eq_true rfl⟩)))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1193, of_decide_eq_true rfl⟩)
(.accept ⟨1197, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))))))
(.reject ⟨907, of_decide_eq_true rfl⟩))
(.reject ⟨412, of_decide_eq_true rfl⟩)))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨69, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨120, of_decide_eq_true rfl⟩)
(.accept ⟨130, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨140, of_decide_eq_true rfl⟩)
(.accept ⟨150, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨954, of_decide_eq_true rfl⟩)
(.accept ⟨964, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨974, of_decide_eq_true rfl⟩)
(.accept ⟨984, of_decide_eq_true rfl⟩))))
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨534, of_decide_eq_true rfl⟩)
(.accept ⟨544, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨550, of_decide_eq_true rfl⟩)
(.accept ⟨560, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1142, of_decide_eq_true rfl⟩)
(.accept ⟨1152, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1158, of_decide_eq_true rfl⟩)
(.accept ⟨1168, of_decide_eq_true rfl⟩)))))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨122, of_decide_eq_true rfl⟩)
(.accept ⟨132, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨142, of_decide_eq_true rfl⟩)
(.accept ⟨152, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨956, of_decide_eq_true rfl⟩)
(.accept ⟨966, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨976, of_decide_eq_true rfl⟩)
(.accept ⟨986, of_decide_eq_true rfl⟩))))
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨536, of_decide_eq_true rfl⟩)
(.accept ⟨546, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨552, of_decide_eq_true rfl⟩)
(.accept ⟨562, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1144, of_decide_eq_true rfl⟩)
(.accept ⟨1154, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1160, of_decide_eq_true rfl⟩)
(.accept ⟨1170, of_decide_eq_true rfl⟩))))))
(.reject ⟨181, of_decide_eq_true rfl⟩))))))))
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨326, of_decide_eq_true rfl⟩)
(.accept ⟨334, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨342, of_decide_eq_true rfl⟩)
(.accept ⟨350, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨328, of_decide_eq_true rfl⟩)
(.accept ⟨336, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨344, of_decide_eq_true rfl⟩)
(.accept ⟨352, of_decide_eq_true rfl⟩))))
(.reject ⟨181, of_decide_eq_true rfl⟩))))))))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨632, of_decide_eq_true rfl⟩)
(.accept ⟨636, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨634, of_decide_eq_true rfl⟩)
(.accept ⟨638, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩))))))))
(.reject ⟨105, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨121, of_decide_eq_true rfl⟩)
(.accept ⟨131, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨141, of_decide_eq_true rfl⟩)
(.accept ⟨151, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨955, of_decide_eq_true rfl⟩)
(.accept ⟨965, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨975, of_decide_eq_true rfl⟩)
(.accept ⟨985, of_decide_eq_true rfl⟩))))
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨535, of_decide_eq_true rfl⟩)
(.accept ⟨545, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨551, of_decide_eq_true rfl⟩)
(.accept ⟨561, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1143, of_decide_eq_true rfl⟩)
(.accept ⟨1153, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1159, of_decide_eq_true rfl⟩)
(.accept ⟨1169, of_decide_eq_true rfl⟩)))))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨123, of_decide_eq_true rfl⟩)
(.accept ⟨133, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨143, of_decide_eq_true rfl⟩)
(.accept ⟨153, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨957, of_decide_eq_true rfl⟩)
(.accept ⟨967, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨977, of_decide_eq_true rfl⟩)
(.accept ⟨987, of_decide_eq_true rfl⟩))))
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨537, of_decide_eq_true rfl⟩)
(.accept ⟨547, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨553, of_decide_eq_true rfl⟩)
(.accept ⟨563, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1145, of_decide_eq_true rfl⟩)
(.accept ⟨1155, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1161, of_decide_eq_true rfl⟩)
(.accept ⟨1171, of_decide_eq_true rfl⟩))))))
(.reject ⟨181, of_decide_eq_true rfl⟩))))))))
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨327, of_decide_eq_true rfl⟩)
(.accept ⟨335, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨343, of_decide_eq_true rfl⟩)
(.accept ⟨351, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨329, of_decide_eq_true rfl⟩)
(.accept ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨345, of_decide_eq_true rfl⟩)
(.accept ⟨353, of_decide_eq_true rfl⟩))))
(.reject ⟨181, of_decide_eq_true rfl⟩))))))))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨633, of_decide_eq_true rfl⟩)
(.accept ⟨637, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨635, of_decide_eq_true rfl⟩)
(.accept ⟨639, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩))))))))
(.reject ⟨105, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩)))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨184, of_decide_eq_true rfl⟩)
(.accept ⟨192, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨380, of_decide_eq_true rfl⟩)
(.accept ⟨388, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨186, of_decide_eq_true rfl⟩)
(.accept ⟨194, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨382, of_decide_eq_true rfl⟩)
(.accept ⟨390, of_decide_eq_true rfl⟩))))
(.reject ⟨181, of_decide_eq_true rfl⟩))))))))
(.reject ⟨66, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨216, of_decide_eq_true rfl⟩)
(.accept ⟨224, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨412, of_decide_eq_true rfl⟩)
(.accept ⟨420, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨218, of_decide_eq_true rfl⟩)
(.accept ⟨226, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨414, of_decide_eq_true rfl⟩)
(.accept ⟨422, of_decide_eq_true rfl⟩))))
(.reject ⟨181, of_decide_eq_true rfl⟩))))))))))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨185, of_decide_eq_true rfl⟩)
(.accept ⟨193, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨381, of_decide_eq_true rfl⟩)
(.accept ⟨389, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨187, of_decide_eq_true rfl⟩)
(.accept ⟨195, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨383, of_decide_eq_true rfl⟩)
(.accept ⟨391, of_decide_eq_true rfl⟩))))
(.reject ⟨181, of_decide_eq_true rfl⟩))))))))
(.reject ⟨66, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨217, of_decide_eq_true rfl⟩)
(.accept ⟨225, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨413, of_decide_eq_true rfl⟩)
(.accept ⟨421, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨219, of_decide_eq_true rfl⟩)
(.accept ⟨227, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨415, of_decide_eq_true rfl⟩)
(.accept ⟨423, of_decide_eq_true rfl⟩))))
(.reject ⟨181, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨823, of_decide_eq_true rfl⟩))
(.reject ⟨68, of_decide_eq_true rfl⟩)))
(.reject ⟨908, of_decide_eq_true rfl⟩))))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨565, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨566, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨104, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨568, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨160, of_decide_eq_true rfl⟩)
(.accept ⟨358, of_decide_eq_true rfl⟩))
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨994, of_decide_eq_true rfl⟩)
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨162, of_decide_eq_true rfl⟩)
(.accept ⟨360, of_decide_eq_true rfl⟩))
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨996, of_decide_eq_true rfl⟩)
(.reject ⟨825, of_decide_eq_true rfl⟩))))
(.reject ⟨181, of_decide_eq_true rfl⟩))))))))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨161, of_decide_eq_true rfl⟩)
(.accept ⟨359, of_decide_eq_true rfl⟩))
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨995, of_decide_eq_true rfl⟩)
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨163, of_decide_eq_true rfl⟩)
(.accept ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨997, of_decide_eq_true rfl⟩)
(.reject ⟨825, of_decide_eq_true rfl⟩))))
(.reject ⟨181, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨66, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨232, of_decide_eq_true rfl⟩)
(.accept ⟨428, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨234, of_decide_eq_true rfl⟩)
(.accept ⟨430, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩))))))))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨233, of_decide_eq_true rfl⟩)
(.accept ⟨429, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨235, of_decide_eq_true rfl⟩)
(.accept ⟨431, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨823, of_decide_eq_true rfl⟩))))
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨570, of_decide_eq_true rfl⟩)
(.accept ⟨1178, of_decide_eq_true rfl⟩))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨571, of_decide_eq_true rfl⟩)
(.accept ⟨1179, of_decide_eq_true rfl⟩))))
(.reject ⟨563, of_decide_eq_true rfl⟩))
(.reject ⟨105, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨68, of_decide_eq_true rfl⟩)))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.reject ⟨830, of_decide_eq_true rfl⟩))))))))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨701, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked191 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015040 376943658400814221792592267711202020680798296 cert191 = true := by
  decide +kernel
/-- The coverage subtree at node 192; `checked192` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert192 : Certificate 151 1510 1149 := (.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨910, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨692, of_decide_eq_true rfl⟩)
(.accept ⟨702, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨758, of_decide_eq_true rfl⟩)
(.accept ⟨766, of_decide_eq_true rfl⟩)))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1220, of_decide_eq_true rfl⟩)
(.accept ⟨1230, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨694, of_decide_eq_true rfl⟩)
(.accept ⟨704, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨760, of_decide_eq_true rfl⟩)
(.accept ⟨768, of_decide_eq_true rfl⟩)))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1222, of_decide_eq_true rfl⟩)
(.accept ⟨1232, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))))
(.reject ⟨181, of_decide_eq_true rfl⟩))))))))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨774, of_decide_eq_true rfl⟩))
(.reject ⟨773, of_decide_eq_true rfl⟩))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨686, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨69, of_decide_eq_true rfl⟩))
(.reject ⟨532, of_decide_eq_true rfl⟩))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨693, of_decide_eq_true rfl⟩)
(.accept ⟨703, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨759, of_decide_eq_true rfl⟩)
(.accept ⟨767, of_decide_eq_true rfl⟩)))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1221, of_decide_eq_true rfl⟩)
(.accept ⟨1231, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨695, of_decide_eq_true rfl⟩)
(.accept ⟨705, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨761, of_decide_eq_true rfl⟩)
(.accept ⟨769, of_decide_eq_true rfl⟩)))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1223, of_decide_eq_true rfl⟩)
(.accept ⟨1233, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))))
(.reject ⟨181, of_decide_eq_true rfl⟩))))))))
(.reject ⟨773, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨69, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨726, of_decide_eq_true rfl⟩)
(.accept ⟨729, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨732, of_decide_eq_true rfl⟩)
(.accept ⟨736, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨788, of_decide_eq_true rfl⟩)
(.accept ⟨791, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨794, of_decide_eq_true rfl⟩)
(.accept ⟨798, of_decide_eq_true rfl⟩))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1254, of_decide_eq_true rfl⟩)
(.accept ⟨1257, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1260, of_decide_eq_true rfl⟩)
(.accept ⟨1264, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨727, of_decide_eq_true rfl⟩)
(.accept ⟨730, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨733, of_decide_eq_true rfl⟩)
(.accept ⟨737, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨789, of_decide_eq_true rfl⟩)
(.accept ⟨792, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨795, of_decide_eq_true rfl⟩)
(.accept ⟨799, of_decide_eq_true rfl⟩))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1255, of_decide_eq_true rfl⟩)
(.accept ⟨1258, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1261, of_decide_eq_true rfl⟩)
(.accept ⟨1265, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩))))
(.reject ⟨181, of_decide_eq_true rfl⟩))))))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨810, of_decide_eq_true rfl⟩)
(.accept ⟨813, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨811, of_decide_eq_true rfl⟩)
(.accept ⟨814, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩))))))))
(.reject ⟨66, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨824, of_decide_eq_true rfl⟩)
(.accept ⟨828, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨825, of_decide_eq_true rfl⟩)
(.accept ⟨829, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨823, of_decide_eq_true rfl⟩))))))))
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨565, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨566, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨104, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨532, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨568, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨740, of_decide_eq_true rfl⟩)
(.accept ⟨802, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨66, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.accept ⟨832, of_decide_eq_true rfl⟩))))
(.reject ⟨370, of_decide_eq_true rfl⟩))
(.reject ⟨830, of_decide_eq_true rfl⟩))
(.reject ⟨572, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨563, of_decide_eq_true rfl⟩)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked192 : Certificate.checkMask projection candidates clauses 2185474403213140507011856208721225189999771648 376943647766990255513265284480745538438041688 cert192 = true := by
  decide +kernel
/-- The coverage subtree at node 190; `checked190` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert190 : Certificate 151 1510 1149 := .split ⟨123, of_decide_eq_true rfl⟩ cert191 cert192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked190 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015040 376943647766990255513265284480745538438041688 cert190 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2185474392579316540732529225490768707757015040 376943647766990255513265284480745538438041688 2185474403213140507011856208721225189999771648 376943658400814221792592267711202020680798296 ⟨123, of_decide_eq_true rfl⟩ cert191 cert192 (by decide +kernel) checked191 checked192
/-- The coverage subtree at node 193; `checked193` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert193 : Certificate 151 1510 1149 := (.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨11, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨12, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨16, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨41, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨739, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1010, of_decide_eq_true rfl⟩)
(.accept ⟨1014, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1030, of_decide_eq_true rfl⟩)
(.accept ⟨1034, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨565, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨568, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨1018, of_decide_eq_true rfl⟩)
(.accept ⟨1038, of_decide_eq_true rfl⟩))
(.reject ⟨830, of_decide_eq_true rfl⟩)))))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1011, of_decide_eq_true rfl⟩)
(.accept ⟨1015, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1031, of_decide_eq_true rfl⟩)
(.accept ⟨1035, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨565, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨568, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨1019, of_decide_eq_true rfl⟩)
(.accept ⟨1039, of_decide_eq_true rfl⟩))
(.reject ⟨830, of_decide_eq_true rfl⟩)))))))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨701, of_decide_eq_true rfl⟩))
(.reject ⟨412, of_decide_eq_true rfl⟩))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨532, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨910, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1272, of_decide_eq_true rfl⟩)
(.accept ⟨1274, of_decide_eq_true rfl⟩)))))))
(.reject ⟨571, of_decide_eq_true rfl⟩))))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked193 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015056 376943647766990255513265284480745538438041672 cert193 = true := by
  decide +kernel
/-- The coverage subtree at node 189; `checked189` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert189 : Certificate 151 1510 1149 := .split ⟨4, of_decide_eq_true rfl⟩ cert190 cert193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked189 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015040 376943647766990255513265284480745538438041672 cert189 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2185474392579316540732529225490768707757015040 376943647766990255513265284480745538438041672 2185474392579316540732529225490768707757015056 376943647766990255513265284480745538438041688 ⟨4, of_decide_eq_true rfl⟩ cert190 cert193 (by decide +kernel) checked190 checked193
/-- The coverage subtree at node 194; `checked194` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert194 : Certificate 151 1510 1149 := (.reject ⟨249, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked194 : Certificate.checkMask projection candidates clauses 2185474395237772532302360971298382828317704192 376943645108534263943433538673131417877352520 cert194 = true := by
  decide +kernel
/-- The coverage subtree at node 188; `checked188` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert188 : Certificate 151 1510 1149 := .split ⟨121, of_decide_eq_true rfl⟩ cert189 cert194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked188 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015040 376943645108534263943433538673131417877352520 cert188 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2185474392579316540732529225490768707757015040 376943645108534263943433538673131417877352520 2185474395237772532302360971298382828317704192 376943647766990255513265284480745538438041672 ⟨121, of_decide_eq_true rfl⟩ cert189 cert194 (by decide +kernel) checked189 checked194
/-- The coverage subtree at node 195; `checked195` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert195 : Certificate 151 1510 1149 := (.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨597, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨709, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨710, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨436, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨711, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨444, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨715, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨718, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨739, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨24, of_decide_eq_true rfl⟩)
(.accept ⟨34, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨104, of_decide_eq_true rfl⟩)
(.accept ⟨114, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨258, of_decide_eq_true rfl⟩)
(.accept ⟨266, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨318, of_decide_eq_true rfl⟩)
(.accept ⟨324, of_decide_eq_true rfl⟩))))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨458, of_decide_eq_true rfl⟩)
(.accept ⟨468, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨596, of_decide_eq_true rfl⟩)
(.accept ⟨604, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨526, of_decide_eq_true rfl⟩)
(.accept ⟨628, of_decide_eq_true rfl⟩))
(.reject ⟨404, of_decide_eq_true rfl⟩))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨858, of_decide_eq_true rfl⟩)
(.accept ⟨868, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨938, of_decide_eq_true rfl⟩)
(.accept ⟨948, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1066, of_decide_eq_true rfl⟩)
(.accept ⟨1076, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1134, of_decide_eq_true rfl⟩)
(.reject ⟨404, of_decide_eq_true rfl⟩))))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨124, of_decide_eq_true rfl⟩)
(.accept ⟨134, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨144, of_decide_eq_true rfl⟩)
(.accept ⟨154, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨958, of_decide_eq_true rfl⟩)
(.accept ⟨968, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨978, of_decide_eq_true rfl⟩)
(.accept ⟨988, of_decide_eq_true rfl⟩))))
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨538, of_decide_eq_true rfl⟩)
(.accept ⟨548, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨554, of_decide_eq_true rfl⟩)
(.accept ⟨564, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1146, of_decide_eq_true rfl⟩)
(.accept ⟨1156, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1162, of_decide_eq_true rfl⟩)
(.accept ⟨1172, of_decide_eq_true rfl⟩)))))
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨330, of_decide_eq_true rfl⟩)
(.accept ⟨338, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨346, of_decide_eq_true rfl⟩)
(.accept ⟨354, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨717, of_decide_eq_true rfl⟩)))))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨25, of_decide_eq_true rfl⟩)
(.accept ⟨35, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨105, of_decide_eq_true rfl⟩)
(.accept ⟨115, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨259, of_decide_eq_true rfl⟩)
(.accept ⟨267, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨319, of_decide_eq_true rfl⟩)
(.accept ⟨325, of_decide_eq_true rfl⟩))))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨459, of_decide_eq_true rfl⟩)
(.accept ⟨469, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨597, of_decide_eq_true rfl⟩)
(.accept ⟨605, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨527, of_decide_eq_true rfl⟩)
(.accept ⟨629, of_decide_eq_true rfl⟩))
(.reject ⟨404, of_decide_eq_true rfl⟩))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨859, of_decide_eq_true rfl⟩)
(.accept ⟨869, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨939, of_decide_eq_true rfl⟩)
(.accept ⟨949, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1067, of_decide_eq_true rfl⟩)
(.accept ⟨1077, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1135, of_decide_eq_true rfl⟩)
(.reject ⟨404, of_decide_eq_true rfl⟩))))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨125, of_decide_eq_true rfl⟩)
(.accept ⟨135, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨145, of_decide_eq_true rfl⟩)
(.accept ⟨155, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨959, of_decide_eq_true rfl⟩)
(.accept ⟨969, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨979, of_decide_eq_true rfl⟩)
(.accept ⟨989, of_decide_eq_true rfl⟩))))
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨539, of_decide_eq_true rfl⟩)
(.accept ⟨549, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨555, of_decide_eq_true rfl⟩)
(.accept ⟨565, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1147, of_decide_eq_true rfl⟩)
(.accept ⟨1157, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1163, of_decide_eq_true rfl⟩)
(.accept ⟨1173, of_decide_eq_true rfl⟩)))))
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨331, of_decide_eq_true rfl⟩)
(.accept ⟨339, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨347, of_decide_eq_true rfl⟩)
(.accept ⟨355, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨717, of_decide_eq_true rfl⟩)))))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨69, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨188, of_decide_eq_true rfl⟩)
(.accept ⟨196, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨384, of_decide_eq_true rfl⟩)
(.accept ⟨392, of_decide_eq_true rfl⟩)))
(.reject ⟨66, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨220, of_decide_eq_true rfl⟩)
(.accept ⟨228, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨416, of_decide_eq_true rfl⟩)
(.accept ⟨424, of_decide_eq_true rfl⟩)))))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨189, of_decide_eq_true rfl⟩)
(.accept ⟨197, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨385, of_decide_eq_true rfl⟩)
(.accept ⟨393, of_decide_eq_true rfl⟩)))
(.reject ⟨66, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨221, of_decide_eq_true rfl⟩)
(.accept ⟨229, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨417, of_decide_eq_true rfl⟩)
(.accept ⟨425, of_decide_eq_true rfl⟩)))))))
(.reject ⟨823, of_decide_eq_true rfl⟩))))
(.reject ⟨68, of_decide_eq_true rfl⟩)))
(.reject ⟨412, of_decide_eq_true rfl⟩))
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨910, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨696, of_decide_eq_true rfl⟩)
(.accept ⟨706, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨762, of_decide_eq_true rfl⟩)
(.accept ⟨770, of_decide_eq_true rfl⟩)))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1224, of_decide_eq_true rfl⟩)
(.accept ⟨1234, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨774, of_decide_eq_true rfl⟩))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨697, of_decide_eq_true rfl⟩)
(.accept ⟨707, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨763, of_decide_eq_true rfl⟩)
(.accept ⟨771, of_decide_eq_true rfl⟩)))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1225, of_decide_eq_true rfl⟩)
(.accept ⟨1235, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩)))))
(.reject ⟨773, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨69, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨532, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨728, of_decide_eq_true rfl⟩)
(.accept ⟨731, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨734, of_decide_eq_true rfl⟩)
(.accept ⟨738, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨790, of_decide_eq_true rfl⟩)
(.accept ⟨793, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨796, of_decide_eq_true rfl⟩)
(.accept ⟨800, of_decide_eq_true rfl⟩))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1256, of_decide_eq_true rfl⟩)
(.accept ⟨1259, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1262, of_decide_eq_true rfl⟩)
(.accept ⟨1266, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨812, of_decide_eq_true rfl⟩)
(.accept ⟨815, of_decide_eq_true rfl⟩))
(.reject ⟨66, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨826, of_decide_eq_true rfl⟩)
(.accept ⟨830, of_decide_eq_true rfl⟩))))
(.reject ⟨823, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨827, of_decide_eq_true rfl⟩))))))))
(.reject ⟨181, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨708, of_decide_eq_true rfl⟩))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨699, of_decide_eq_true rfl⟩))
(.reject ⟨570, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked195 : Certificate.checkMask projection candidates clauses 2185474392589701134449598880747829700415455232 376943645098149670226363883416070425218912328 cert195 = true := by
  decide +kernel
/-- The coverage subtree at node 187; `checked187` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert187 : Certificate 151 1510 1149 := .split ⟨113, of_decide_eq_true rfl⟩ cert188 cert195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked187 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015040 376943645098149670226363883416070425218912328 cert187 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2185474392579316540732529225490768707757015040 376943645098149670226363883416070425218912328 2185474392589701134449598880747829700415455232 376943645108534263943433538673131417877352520 ⟨113, of_decide_eq_true rfl⟩ cert188 cert195 (by decide +kernel) checked188 checked195
/-- The coverage subtree at node 196; `checked196` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert196 : Certificate 151 1510 1149 := (.reject ⟨381, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked196 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225562826301794942976 376943645098149670226363883344012831180984392 cert196 = true := by
  decide +kernel
/-- The coverage subtree at node 186; `checked186` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert186 : Certificate 151 1510 1149 := .split ⟨56, of_decide_eq_true rfl⟩ cert187 cert196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked186 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015040 376943645098149670226363883344012831180984392 cert186 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2185474392579316540732529225490768707757015040 376943645098149670226363883344012831180984392 2185474392579316540732529225562826301794942976 376943645098149670226363883416070425218912328 ⟨56, of_decide_eq_true rfl⟩ cert187 cert196 (by decide +kernel) checked187 checked196
/-- The coverage subtree at node 197; `checked197` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert197 : Certificate 151 1510 1149 := (.reject ⟨31, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked197 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015104 376943645098149670226363883344012831180984328 cert197 = true := by
  decide +kernel
/-- The coverage subtree at node 185; `checked185` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert185 : Certificate 151 1510 1149 := .split ⟨6, of_decide_eq_true rfl⟩ cert186 cert197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked185 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015040 376943645098149670226363883344012831180984328 cert185 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2185474392579316540732529225490768707757015040 376943645098149670226363883344012831180984328 2185474392579316540732529225490768707757015104 376943645098149670226363883344012831180984392 ⟨6, of_decide_eq_true rfl⟩ cert186 cert197 (by decide +kernel) checked186 checked197
/-- The coverage subtree at node 198; `checked198` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert198 : Certificate 151 1510 1149 := (.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨81, of_decide_eq_true rfl⟩)
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨218, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨75, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨76, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨219, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨220, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨221, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨222, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨226, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨436, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨444, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨739, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨26, of_decide_eq_true rfl⟩)
(.accept ⟨36, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨860, of_decide_eq_true rfl⟩)
(.accept ⟨870, of_decide_eq_true rfl⟩)))
(.reject ⟨910, of_decide_eq_true rfl⟩))
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨460, of_decide_eq_true rfl⟩)
(.accept ⟨470, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨650, of_decide_eq_true rfl⟩)
(.accept ⟨654, of_decide_eq_true rfl⟩)))
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1068, of_decide_eq_true rfl⟩)
(.accept ⟨1078, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1194, of_decide_eq_true rfl⟩)
(.accept ⟨1198, of_decide_eq_true rfl⟩)))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨230, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨260, of_decide_eq_true rfl⟩)
(.accept ⟨268, of_decide_eq_true rfl⟩))
(.reject ⟨910, of_decide_eq_true rfl⟩))
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨598, of_decide_eq_true rfl⟩)
(.accept ⟨606, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨666, of_decide_eq_true rfl⟩)
(.accept ⟨670, of_decide_eq_true rfl⟩))))
(.reject ⟨825, of_decide_eq_true rfl⟩))))
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨910, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨698, of_decide_eq_true rfl⟩)
(.accept ⟨708, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1226, of_decide_eq_true rfl⟩)
(.accept ⟨1236, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨230, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨764, of_decide_eq_true rfl⟩)
(.accept ⟨772, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))))))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨774, of_decide_eq_true rfl⟩)))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨686, of_decide_eq_true rfl⟩))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨27, of_decide_eq_true rfl⟩)
(.accept ⟨37, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨861, of_decide_eq_true rfl⟩)
(.accept ⟨871, of_decide_eq_true rfl⟩)))
(.reject ⟨910, of_decide_eq_true rfl⟩))
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨461, of_decide_eq_true rfl⟩)
(.accept ⟨471, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨651, of_decide_eq_true rfl⟩)
(.accept ⟨655, of_decide_eq_true rfl⟩)))
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1069, of_decide_eq_true rfl⟩)
(.accept ⟨1079, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1195, of_decide_eq_true rfl⟩)
(.accept ⟨1199, of_decide_eq_true rfl⟩)))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨230, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨261, of_decide_eq_true rfl⟩)
(.accept ⟨269, of_decide_eq_true rfl⟩))
(.reject ⟨910, of_decide_eq_true rfl⟩))
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨599, of_decide_eq_true rfl⟩)
(.accept ⟨607, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨667, of_decide_eq_true rfl⟩)
(.accept ⟨671, of_decide_eq_true rfl⟩))))
(.reject ⟨825, of_decide_eq_true rfl⟩))))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨701, of_decide_eq_true rfl⟩))
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨910, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨699, of_decide_eq_true rfl⟩)
(.accept ⟨709, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1227, of_decide_eq_true rfl⟩)
(.accept ⟨1237, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨230, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨765, of_decide_eq_true rfl⟩)
(.accept ⟨773, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩)))))))))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨106, of_decide_eq_true rfl⟩)
(.accept ⟨116, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨940, of_decide_eq_true rfl⟩)
(.accept ⟨950, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨528, of_decide_eq_true rfl⟩)
(.accept ⟨1136, of_decide_eq_true rfl⟩))
(.reject ⟨205, of_decide_eq_true rfl⟩)))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨107, of_decide_eq_true rfl⟩)
(.accept ⟨117, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨941, of_decide_eq_true rfl⟩)
(.accept ⟨951, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨529, of_decide_eq_true rfl⟩)
(.accept ⟨1137, of_decide_eq_true rfl⟩))
(.reject ⟨205, of_decide_eq_true rfl⟩)))))
(.reject ⟨907, of_decide_eq_true rfl⟩))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨701, of_decide_eq_true rfl⟩))
(.reject ⟨773, of_decide_eq_true rfl⟩))
(.reject ⟨209, of_decide_eq_true rfl⟩)))
(.reject ⟨212, of_decide_eq_true rfl⟩))
(.reject ⟨204, of_decide_eq_true rfl⟩))
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨709, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨28, of_decide_eq_true rfl⟩)
(.accept ⟨38, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨108, of_decide_eq_true rfl⟩)
(.accept ⟨118, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨862, of_decide_eq_true rfl⟩)
(.accept ⟨872, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨942, of_decide_eq_true rfl⟩)
(.accept ⟨952, of_decide_eq_true rfl⟩))))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨462, of_decide_eq_true rfl⟩)
(.accept ⟨472, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1070, of_decide_eq_true rfl⟩)
(.accept ⟨1080, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨530, of_decide_eq_true rfl⟩)
(.accept ⟨1138, of_decide_eq_true rfl⟩))
(.reject ⟨205, of_decide_eq_true rfl⟩))))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨29, of_decide_eq_true rfl⟩)
(.accept ⟨39, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨109, of_decide_eq_true rfl⟩)
(.accept ⟨119, of_decide_eq_true rfl⟩)))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨863, of_decide_eq_true rfl⟩)
(.accept ⟨873, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨943, of_decide_eq_true rfl⟩)
(.accept ⟨953, of_decide_eq_true rfl⟩))))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨463, of_decide_eq_true rfl⟩)
(.accept ⟨473, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1071, of_decide_eq_true rfl⟩)
(.accept ⟨1081, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨531, of_decide_eq_true rfl⟩)
(.accept ⟨1139, of_decide_eq_true rfl⟩))
(.reject ⟨205, of_decide_eq_true rfl⟩))))))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨701, of_decide_eq_true rfl⟩))
(.reject ⟨412, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨910, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨700, of_decide_eq_true rfl⟩)
(.accept ⟨710, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1228, of_decide_eq_true rfl⟩)
(.accept ⟨1238, of_decide_eq_true rfl⟩)))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨774, of_decide_eq_true rfl⟩))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨686, of_decide_eq_true rfl⟩))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨701, of_decide_eq_true rfl⟩)
(.accept ⟨711, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1229, of_decide_eq_true rfl⟩)
(.accept ⟨1239, of_decide_eq_true rfl⟩)))))))
(.reject ⟨773, of_decide_eq_true rfl⟩)))))))
(.reject ⟨213, of_decide_eq_true rfl⟩))))
(.reject ⟨566, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨69, of_decide_eq_true rfl⟩))
(.reject ⟨12, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨126, of_decide_eq_true rfl⟩)
(.accept ⟨136, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨146, of_decide_eq_true rfl⟩)
(.accept ⟨156, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨960, of_decide_eq_true rfl⟩)
(.accept ⟨970, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨980, of_decide_eq_true rfl⟩)
(.accept ⟨990, of_decide_eq_true rfl⟩))))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨540, of_decide_eq_true rfl⟩)
(.accept ⟨1148, of_decide_eq_true rfl⟩))
(.reject ⟨205, of_decide_eq_true rfl⟩))
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨556, of_decide_eq_true rfl⟩)
(.accept ⟨566, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1164, of_decide_eq_true rfl⟩)
(.accept ⟨1174, of_decide_eq_true rfl⟩)))))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨565, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨566, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨568, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨164, of_decide_eq_true rfl⟩)
(.accept ⟨998, of_decide_eq_true rfl⟩))
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨572, of_decide_eq_true rfl⟩)
(.accept ⟨1180, of_decide_eq_true rfl⟩)))))))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨127, of_decide_eq_true rfl⟩)
(.accept ⟨137, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨147, of_decide_eq_true rfl⟩)
(.accept ⟨157, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨961, of_decide_eq_true rfl⟩)
(.accept ⟨971, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨981, of_decide_eq_true rfl⟩)
(.accept ⟨991, of_decide_eq_true rfl⟩))))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨541, of_decide_eq_true rfl⟩)
(.accept ⟨1149, of_decide_eq_true rfl⟩))
(.reject ⟨205, of_decide_eq_true rfl⟩))
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨557, of_decide_eq_true rfl⟩)
(.accept ⟨567, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1165, of_decide_eq_true rfl⟩)
(.accept ⟨1175, of_decide_eq_true rfl⟩)))))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨565, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨566, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨568, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.accept ⟨165, of_decide_eq_true rfl⟩)
(.accept ⟨573, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.accept ⟨999, of_decide_eq_true rfl⟩)
(.accept ⟨1181, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨212, of_decide_eq_true rfl⟩))
(.reject ⟨210, of_decide_eq_true rfl⟩))
(.reject ⟨204, of_decide_eq_true rfl⟩))
(.reject ⟨10, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨202, of_decide_eq_true rfl⟩))
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨709, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨128, of_decide_eq_true rfl⟩)
(.accept ⟨138, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨148, of_decide_eq_true rfl⟩)
(.accept ⟨158, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨332, of_decide_eq_true rfl⟩)
(.accept ⟨340, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨348, of_decide_eq_true rfl⟩)
(.accept ⟨356, of_decide_eq_true rfl⟩))))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨190, of_decide_eq_true rfl⟩)
(.accept ⟨198, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨386, of_decide_eq_true rfl⟩)
(.accept ⟨394, of_decide_eq_true rfl⟩)))
(.reject ⟨66, of_decide_eq_true rfl⟩)))
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨962, of_decide_eq_true rfl⟩)
(.accept ⟨972, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨982, of_decide_eq_true rfl⟩)
(.accept ⟨992, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨823, of_decide_eq_true rfl⟩)))
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨41, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨222, of_decide_eq_true rfl⟩)
(.accept ⟨230, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨418, of_decide_eq_true rfl⟩)
(.accept ⟨426, of_decide_eq_true rfl⟩)))
(.reject ⟨823, of_decide_eq_true rfl⟩)))))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨565, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨566, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨568, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨166, of_decide_eq_true rfl⟩)
(.accept ⟨362, of_decide_eq_true rfl⟩))
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨1000, of_decide_eq_true rfl⟩)
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨66, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨236, of_decide_eq_true rfl⟩)
(.accept ⟨432, of_decide_eq_true rfl⟩))
(.reject ⟨823, of_decide_eq_true rfl⟩))))))))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨129, of_decide_eq_true rfl⟩)
(.accept ⟨139, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨149, of_decide_eq_true rfl⟩)
(.accept ⟨159, of_decide_eq_true rfl⟩)))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨333, of_decide_eq_true rfl⟩)
(.accept ⟨341, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨349, of_decide_eq_true rfl⟩)
(.accept ⟨357, of_decide_eq_true rfl⟩))))
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨191, of_decide_eq_true rfl⟩)
(.accept ⟨199, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨387, of_decide_eq_true rfl⟩)
(.accept ⟨395, of_decide_eq_true rfl⟩)))
(.reject ⟨66, of_decide_eq_true rfl⟩)))
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨41, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨223, of_decide_eq_true rfl⟩)
(.accept ⟨231, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨419, of_decide_eq_true rfl⟩)
(.accept ⟨427, of_decide_eq_true rfl⟩))))))
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨963, of_decide_eq_true rfl⟩)
(.accept ⟨973, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨983, of_decide_eq_true rfl⟩)
(.accept ⟨993, of_decide_eq_true rfl⟩)))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨823, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨565, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨566, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨568, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨167, of_decide_eq_true rfl⟩)
(.accept ⟨363, of_decide_eq_true rfl⟩))
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨1001, of_decide_eq_true rfl⟩)
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨66, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨237, of_decide_eq_true rfl⟩)
(.accept ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨823, of_decide_eq_true rfl⟩))))))))))
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨16, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨41, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1012, of_decide_eq_true rfl⟩)
(.accept ⟨1016, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1032, of_decide_eq_true rfl⟩)
(.accept ⟨1036, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨565, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨568, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨1020, of_decide_eq_true rfl⟩)
(.accept ⟨1040, of_decide_eq_true rfl⟩)))))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1013, of_decide_eq_true rfl⟩)
(.accept ⟨1017, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1033, of_decide_eq_true rfl⟩)
(.accept ⟨1037, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨565, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨568, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨1021, of_decide_eq_true rfl⟩)
(.accept ⟨1041, of_decide_eq_true rfl⟩)))))))))))))))
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨542, of_decide_eq_true rfl⟩)
(.accept ⟨1150, of_decide_eq_true rfl⟩))
(.reject ⟨205, of_decide_eq_true rfl⟩))
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨558, of_decide_eq_true rfl⟩)
(.accept ⟨568, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1166, of_decide_eq_true rfl⟩)
(.accept ⟨1176, of_decide_eq_true rfl⟩))))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨565, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨205, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨568, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨574, of_decide_eq_true rfl⟩)
(.accept ⟨1182, of_decide_eq_true rfl⟩))))))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨543, of_decide_eq_true rfl⟩)
(.accept ⟨1151, of_decide_eq_true rfl⟩))
(.reject ⟨205, of_decide_eq_true rfl⟩))
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨559, of_decide_eq_true rfl⟩)
(.accept ⟨569, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1167, of_decide_eq_true rfl⟩)
(.accept ⟨1177, of_decide_eq_true rfl⟩))))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨565, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨205, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨568, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨575, of_decide_eq_true rfl⟩)
(.accept ⟨1183, of_decide_eq_true rfl⟩))))))))
(.reject ⟨208, of_decide_eq_true rfl⟩))
(.reject ⟨10, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨68, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨701, of_decide_eq_true rfl⟩))
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨212, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨532, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨910, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨735, of_decide_eq_true rfl⟩)
(.accept ⟨739, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨797, of_decide_eq_true rfl⟩)
(.accept ⟨801, of_decide_eq_true rfl⟩)))
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1263, of_decide_eq_true rfl⟩)
(.accept ⟨1267, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨565, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨568, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨741, of_decide_eq_true rfl⟩)
(.accept ⟨803, of_decide_eq_true rfl⟩))
(.reject ⟨572, of_decide_eq_true rfl⟩)))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨66, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨827, of_decide_eq_true rfl⟩)
(.accept ⟨831, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨565, of_decide_eq_true rfl⟩)
(.accept ⟨833, of_decide_eq_true rfl⟩)))
(.reject ⟨823, of_decide_eq_true rfl⟩)))))
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨16, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨41, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1273, of_decide_eq_true rfl⟩)
(.accept ⟨1275, of_decide_eq_true rfl⟩))
(.reject ⟨561, of_decide_eq_true rfl⟩)))))))))))))))))))))))))
(.reject ⟨27, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨380, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨11, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨12, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨16, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨41, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨42, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨202, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.reject ⟨381, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨28, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨382, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨385, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨386, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.reject ⟨376, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨377, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨387, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨388, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨389, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨230, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨394, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨371, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.reject ⟨396, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨543, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨686, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨694, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨910, of_decide_eq_true rfl⟩)
(.accept ⟨1276, of_decide_eq_true rfl⟩))))))))))))))))))))))))
(.reject ⟨29, of_decide_eq_true rfl⟩)))))))))))))))
(.reject ⟨526, of_decide_eq_true rfl⟩))))
(.reject ⟨229, of_decide_eq_true rfl⟩))))))))
(.reject ⟨179, of_decide_eq_true rfl⟩))))
(.reject ⟨74, of_decide_eq_true rfl⟩)))
(.reject ⟨196, of_decide_eq_true rfl⟩)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked198 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768982634921984 376943645098149670226363883344012556303077384 cert198 = true := by
  decide +kernel
/-- The coverage subtree at node 184; `checked184` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert184 : Certificate 151 1510 1149 := .split ⟨38, of_decide_eq_true rfl⟩ cert185 cert198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked184 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015040 376943645098149670226363883344012556303077384 cert184 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2185474392579316540732529225490768707757015040 376943645098149670226363883344012556303077384 2185474392579316540732529225490768982634921984 376943645098149670226363883344012831180984328 ⟨38, of_decide_eq_true rfl⟩ cert185 cert198 (by decide +kernel) checked185 checked198
/-- The coverage subtree at node 199; `checked199` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert199 : Certificate 151 1510 1149 := (.reject ⟨898, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked199 : Certificate.checkMask projection candidates clauses 2191049578878949196517913155058930798133510144 371368458798517014440979953775850465926582280 cert199 = true := by
  decide +kernel
/-- The coverage subtree at node 183; `checked183` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert183 : Certificate 151 1510 1149 := .split ⟨142, of_decide_eq_true rfl⟩ cert184 cert199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked183 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015040 371368458798517014440979953775850465926582280 cert183 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2185474392579316540732529225490768707757015040 371368458798517014440979953775850465926582280 2191049578878949196517913155058930798133510144 376943645098149670226363883344012556303077384 ⟨142, of_decide_eq_true rfl⟩ cert184 cert199 (by decide +kernel) checked184 checked199
/-- The coverage subtree at node 200; `checked200` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert200 : Certificate 151 1510 1149 := (.reject ⟨500, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked200 : Certificate.checkMask projection candidates clauses 2185474392579316540733738151310383336931721216 371368458798517014439771027956235836751876104 cert200 = true := by
  decide +kernel
/-- The coverage subtree at node 182; `checked182` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert182 : Certificate 151 1510 1149 := .split ⟨80, of_decide_eq_true rfl⟩ cert183 cert200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked182 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015040 371368458798517014439771027956235836751876104 cert182 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2185474392579316540732529225490768707757015040 371368458798517014439771027956235836751876104 2185474392579316540733738151310383336931721216 371368458798517014440979953775850465926582280 ⟨80, of_decide_eq_true rfl⟩ cert183 cert200 (by decide +kernel) checked183 checked200
/-- The coverage subtree at node 201; `checked201` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert201 : Certificate 151 1510 1149 := (.reject ⟨894, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked201 : Certificate.checkMask projection candidates clauses 2188261985729132868625221190274849752945262592 368580865648700686547079063172154791563628552 cert201 = true := by
  decide +kernel
/-- The coverage subtree at node 181; `checked181` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert181 : Certificate 151 1510 1149 := .split ⟨141, of_decide_eq_true rfl⟩ cert182 cert201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked181 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015040 368580865648700686547079063172154791563628552 cert181 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2185474392579316540732529225490768707757015040 368580865648700686547079063172154791563628552 2188261985729132868625221190274849752945262592 371368458798517014439771027956235836751876104 ⟨141, of_decide_eq_true rfl⟩ cert182 cert201 (by decide +kernel) checked182 checked201
/-- The coverage subtree at node 202; `checked202` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert202 : Certificate 151 1510 1149 := (.reject ⟨742, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked202 : Certificate.checkMask projection candidates clauses 2185474392911623539678758193716720472827101184 368580865316393687600850094946203026493542408 cert202 = true := by
  decide +kernel
/-- The coverage subtree at node 180; `checked180` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert180 : Certificate 151 1510 1149 := .split ⟨118, of_decide_eq_true rfl⟩ cert181 cert202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked180 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015040 368580865316393687600850094946203026493542408 cert180 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2185474392579316540732529225490768707757015040 368580865316393687600850094946203026493542408 2185474392911623539678758193716720472827101184 368580865648700686547079063172154791563628552 ⟨118, of_decide_eq_true rfl⟩ cert181 cert202 (by decide +kernel) checked181 checked202
/-- The coverage subtree at node 203; `checked203` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert203 : Certificate 151 1510 1149 := (.reject ⟨869, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked203 : Certificate.checkMask projection candidates clauses 2185648617151180061225822473289773773081280512 368406640744530167107556847147197961169276936 cert203 = true := by
  decide +kernel
/-- The coverage subtree at node 179; `checked179` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert179 : Certificate 151 1510 1149 := .split ⟨137, of_decide_eq_true rfl⟩ cert180 cert203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked179 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015040 368406640744530167107556847147197961169276936 cert179 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2185474392579316540732529225490768707757015040 368406640744530167107556847147197961169276936 2185648617151180061225822473289773773081280512 368580865316393687600850094946203026493542408 ⟨137, of_decide_eq_true rfl⟩ cert180 cert203 (by decide +kernel) checked180 checked203
/-- The coverage subtree at node 204; `checked204` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert204 : Certificate 151 1510 1149 := (.reject ⟨106, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked204 : Certificate.checkMask projection candidates clauses 2185474392579326681937331051325980681382658048 368406640744520025902755021311985987543633928 cert204 = true := by
  decide +kernel
/-- The coverage subtree at node 178; `checked178` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert178 : Certificate 151 1510 1149 := .split ⟨103, of_decide_eq_true rfl⟩ cert179 cert204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked178 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015040 368406640744520025902755021311985987543633928 cert178 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2185474392579316540732529225490768707757015040 368406640744520025902755021311985987543633928 2185474392579326681937331051325980681382658048 368406640744530167107556847147197961169276936 ⟨103, of_decide_eq_true rfl⟩ cert179 cert204 (by decide +kernel) checked179 checked204
/-- The coverage subtree at node 205; `checked205` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert205 : Certificate 151 1510 1149 := (.reject ⟨863, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked205 : Certificate.checkMask projection candidates clauses 2185561504865248300979175849390271240419147776 368319528458588265656108397412483454881501192 cert205 = true := by
  decide +kernel
/-- The coverage subtree at node 177; `checked177` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert177 : Certificate 151 1510 1149 := .split ⟨136, of_decide_eq_true rfl⟩ cert178 cert205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked177 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015040 368319528458588265656108397412483454881501192 cert177 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2185474392579316540732529225490768707757015040 368319528458588265656108397412483454881501192 2185561504865248300979175849390271240419147776 368406640744520025902755021311985987543633928 ⟨136, of_decide_eq_true rfl⟩ cert178 cert205 (by decide +kernel) checked178 checked205
/-- The coverage subtree at node 206; `checked206` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert206 : Certificate 151 1510 1149 := (.reject ⟨780, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked206 : Certificate.checkMask projection candidates clauses 2185474413846964473291183191951681672242528256 368319507190940333097454430951570490395987976 cert206 = true := by
  decide +kernel
/-- The coverage subtree at node 176; `checked176` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert176 : Certificate 151 1510 1149 := .split ⟨124, of_decide_eq_true rfl⟩ cert177 cert206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked176 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015040 368319507190940333097454430951570490395987976 cert176 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2185474392579316540732529225490768707757015040 368319507190940333097454430951570490395987976 2185474413846964473291183191951681672242528256 368319528458588265656108397412483454881501192 ⟨124, of_decide_eq_true rfl⟩ cert177 cert206 (by decide +kernel) checked177 checked206
/-- The coverage subtree at node 207; `checked207` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert207 : Certificate 151 1510 1149 := (.reject ⟨770, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked207 : Certificate.checkMask projection candidates clauses 2185474477649908270967145091334420565699067904 368319422120348602862838565107918632453935112 cert207 = true := by
  decide +kernel
/-- The coverage subtree at node 175; `checked175` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert175 : Certificate 151 1510 1149 := .split ⟨126, of_decide_eq_true rfl⟩ cert176 cert207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked175 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015040 368319422120348602862838565107918632453935112 cert175 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2185474392579316540732529225490768707757015040 368319422120348602862838565107918632453935112 2185474477649908270967145091334420565699067904 368319507190940333097454430951570490395987976 ⟨126, of_decide_eq_true rfl⟩ cert176 cert207 (by decide +kernel) checked176 checked207
/-- The coverage subtree at node 208; `checked208` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert208 : Certificate 151 1510 1149 := (.reject ⟨642, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked208 : Certificate.checkMask projection candidates clauses 2185474392579319076033729681949571701163425792 368319422120346067561638108649115639047524360 cert208 = true := by
  decide +kernel
/-- The coverage subtree at node 174; `checked174` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert174 : Certificate 151 1510 1149 := .split ⟨101, of_decide_eq_true rfl⟩ cert175 cert208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked174 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015040 368319422120346067561638108649115639047524360 cert174 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2185474392579316540732529225490768707757015040 368319422120346067561638108649115639047524360 2185474392579319076033729681949571701163425792 368319422120348602862838565107918632453935112 ⟨101, of_decide_eq_true rfl⟩ cert175 cert208 (by decide +kernel) checked175 checked208
/-- The coverage subtree at node 209; `checked209` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert209 : Certificate 151 1510 1149 := (.reject ⟨650, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked209 : Certificate.checkMask projection candidates clauses 2185474392579336823142132877161192655008301056 368319422120325785152034456978691691796238344 cert209 = true := by
  decide +kernel
/-- The coverage subtree at node 173; `checked173` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert173 : Certificate 151 1510 1149 := .split ⟨104, of_decide_eq_true rfl⟩ cert174 cert209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked173 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015040 368319422120325785152034456978691691796238344 cert173 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2185474392579316540732529225490768707757015040 368319422120325785152034456978691691796238344 2185474392579336823142132877161192655008301056 368319422120346067561638108649115639047524360 ⟨104, of_decide_eq_true rfl⟩ cert174 cert209 (by decide +kernel) checked174 checked209
/-- The coverage subtree at node 210; `checked210` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert210 : Certificate 151 1510 1149 := (.reject ⟨65, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked210 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757019136 368319422120325785152034456978691691796234248 cert210 = true := by
  decide +kernel
/-- The coverage subtree at node 172; `checked172` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert172 : Certificate 151 1510 1149 := .split ⟨12, of_decide_eq_true rfl⟩ cert173 cert210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked172 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015040 368319422120325785152034456978691691796234248 cert172 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2185474392579316540732529225490768707757015040 368319422120325785152034456978691691796234248 2185474392579316540732529225490768707757019136 368319422120325785152034456978691691796238344 ⟨12, of_decide_eq_true rfl⟩ cert173 cert210 (by decide +kernel) checked173 checked210
/-- The coverage subtree at node 211; `checked211` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert211 : Certificate 151 1510 1149 := (.reject ⟨453, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked211 : Certificate.checkMask projection candidates clauses 2185474392579316540732680341218220536403853312 368319422120325785151883341251239863149395976 cert211 = true := by
  decide +kernel
/-- The coverage subtree at node 171; `checked171` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert171 : Certificate 151 1510 1149 := .split ⟨77, of_decide_eq_true rfl⟩ cert172 cert211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked171 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015040 368319422120325785151883341251239863149395976 cert171 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2185474392579316540732529225490768707757015040 368319422120325785151883341251239863149395976 2185474392579316540732680341218220536403853312 368319422120325785152034456978691691796234248 ⟨77, of_decide_eq_true rfl⟩ cert172 cert211 (by decide +kernel) checked172 checked211
/-- The coverage subtree at node 212; `checked212` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert212 : Certificate 151 1510 1149 := (.reject ⟨420, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked212 : Certificate.checkMask projection candidates clauses 2185474392579316540732529234714140744611790848 368319422120325785151883332027867826294620168 cert212 = true := by
  decide +kernel
/-- The coverage subtree at node 170; `checked170` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert170 : Certificate 151 1510 1149 := .split ⟨63, of_decide_eq_true rfl⟩ cert171 cert212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked170 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015040 368319422120325785151883332027867826294620168 cert170 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2185474392579316540732529225490768707757015040 368319422120325785151883332027867826294620168 2185474392579316540732529234714140744611790848 368319422120325785151883341251239863149395976 ⟨63, of_decide_eq_true rfl⟩ cert171 cert212 (by decide +kernel) checked171 checked212
/-- The coverage subtree at node 213; `checked213` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert213 : Certificate 151 1510 1149 := (.reject ⟨109, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked213 : Certificate.checkMask projection candidates clauses 2185474392579316699188854254019443894844915712 368319422120325626695558303499192639206719496 cert213 = true := by
  decide +kernel
/-- The coverage subtree at node 169; `checked169` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert169 : Certificate 151 1510 1149 := .split ⟨97, of_decide_eq_true rfl⟩ cert170 cert213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked169 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015040 368319422120325626695558303499192639206719496 cert169 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2185474392579316540732529225490768707757015040 368319422120325626695558303499192639206719496 2185474392579316699188854254019443894844915712 368319422120325785151883332027867826294620168 ⟨97, of_decide_eq_true rfl⟩ cert170 cert213 (by decide +kernel) checked170 checked213
/-- The coverage subtree at node 214; `checked214` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert214 : Certificate 151 1510 1149 := (.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨841, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨842, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1294, of_decide_eq_true rfl⟩)
(.accept ⟨1304, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1353, of_decide_eq_true rfl⟩)
(.accept ⟨1363, of_decide_eq_true rfl⟩)))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1365, of_decide_eq_true rfl⟩)
(.accept ⟨1375, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1379, of_decide_eq_true rfl⟩)
(.accept ⟨1389, of_decide_eq_true rfl⟩)))))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨85, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1296, of_decide_eq_true rfl⟩)
(.accept ⟨1306, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1355, of_decide_eq_true rfl⟩)
(.reject ⟨404, of_decide_eq_true rfl⟩)))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1367, of_decide_eq_true rfl⟩)
(.accept ⟨1377, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1381, of_decide_eq_true rfl⟩)
(.accept ⟨1391, of_decide_eq_true rfl⟩)))))
(.reject ⟨736, of_decide_eq_true rfl⟩)))))))
(.reject ⟨411, of_decide_eq_true rfl⟩))))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1295, of_decide_eq_true rfl⟩)
(.accept ⟨1305, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1354, of_decide_eq_true rfl⟩)
(.accept ⟨1364, of_decide_eq_true rfl⟩)))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1366, of_decide_eq_true rfl⟩)
(.accept ⟨1376, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1380, of_decide_eq_true rfl⟩)
(.accept ⟨1390, of_decide_eq_true rfl⟩)))))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨85, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨1297, of_decide_eq_true rfl⟩)
(.accept ⟨1356, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.accept ⟨1368, of_decide_eq_true rfl⟩)
(.accept ⟨1382, of_decide_eq_true rfl⟩))))
(.reject ⟨839, of_decide_eq_true rfl⟩))
(.reject ⟨736, of_decide_eq_true rfl⟩)))))))
(.reject ⟨411, of_decide_eq_true rfl⟩))))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))))
(.reject ⟨501, of_decide_eq_true rfl⟩))
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1407, of_decide_eq_true rfl⟩)
(.accept ⟨1411, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.accept ⟨1461, of_decide_eq_true rfl⟩)))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1408, of_decide_eq_true rfl⟩)
(.accept ⟨1412, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.accept ⟨1462, of_decide_eq_true rfl⟩)))))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.reject ⟨412, of_decide_eq_true rfl⟩)))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨701, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1429, of_decide_eq_true rfl⟩)
(.accept ⟨1439, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.accept ⟨1469, of_decide_eq_true rfl⟩)))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨686, of_decide_eq_true rfl⟩))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1430, of_decide_eq_true rfl⟩)
(.accept ⟨1440, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.accept ⟨1470, of_decide_eq_true rfl⟩)))))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨85, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.accept ⟨1431, of_decide_eq_true rfl⟩)
(.accept ⟨1432, of_decide_eq_true rfl⟩))
(.reject ⟨736, of_decide_eq_true rfl⟩)))))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.reject ⟨500, of_decide_eq_true rfl⟩))))
(.reject ⟨411, of_decide_eq_true rfl⟩))))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))
(.reject ⟨773, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨532, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.accept ⟨1450, of_decide_eq_true rfl⟩)
(.accept ⟨1453, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨85, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨734, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.accept ⟨1451, of_decide_eq_true rfl⟩)
(.accept ⟨1454, of_decide_eq_true rfl⟩))
(.reject ⟨736, of_decide_eq_true rfl⟩)))))))
(.reject ⟨411, of_decide_eq_true rfl⟩))))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))
(.reject ⟨499, of_decide_eq_true rfl⟩))
(.reject ⟨851, of_decide_eq_true rfl⟩)))))))
(.reject ⟨475, of_decide_eq_true rfl⟩)))
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨565, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨566, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨104, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨568, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.accept ⟨1395, of_decide_eq_true rfl⟩)
(.accept ⟨1396, of_decide_eq_true rfl⟩))
(.reject ⟨851, of_decide_eq_true rfl⟩))
(.reject ⟨830, of_decide_eq_true rfl⟩))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨701, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.reject ⟨572, of_decide_eq_true rfl⟩))))
(.reject ⟨498, of_decide_eq_true rfl⟩)))))
(.reject ⟨563, of_decide_eq_true rfl⟩)))
(.reject ⟨249, of_decide_eq_true rfl⟩))
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨709, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨85, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨710, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨436, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨711, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨444, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨733, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨735, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1298, of_decide_eq_true rfl⟩)
(.accept ⟨1307, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1357, of_decide_eq_true rfl⟩)
(.reject ⟨404, of_decide_eq_true rfl⟩)))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1369, of_decide_eq_true rfl⟩)
(.accept ⟨1378, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1383, of_decide_eq_true rfl⟩)
(.accept ⟨1392, of_decide_eq_true rfl⟩)))))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨1299, of_decide_eq_true rfl⟩)
(.accept ⟨1358, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.accept ⟨1370, of_decide_eq_true rfl⟩)
(.accept ⟨1384, of_decide_eq_true rfl⟩))))
(.reject ⟨839, of_decide_eq_true rfl⟩))))
(.reject ⟨412, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.accept ⟨1433, of_decide_eq_true rfl⟩)
(.accept ⟨1434, of_decide_eq_true rfl⟩))
(.reject ⟨773, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨532, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.accept ⟨1452, of_decide_eq_true rfl⟩)
(.accept ⟨1455, of_decide_eq_true rfl⟩))))))
(.reject ⟨408, of_decide_eq_true rfl⟩)))
(.reject ⟨475, of_decide_eq_true rfl⟩)))
(.reject ⟨736, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨500, of_decide_eq_true rfl⟩))))
(.reject ⟨411, of_decide_eq_true rfl⟩))))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨699, of_decide_eq_true rfl⟩))
(.reject ⟨570, of_decide_eq_true rfl⟩)))
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨81, of_decide_eq_true rfl⟩)
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨218, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨75, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨76, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨219, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨220, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨221, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨222, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨226, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨234, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨436, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨444, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨739, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨866, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨867, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨868, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨870, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨871, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨872, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1300, of_decide_eq_true rfl⟩)
(.accept ⟨1308, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1359, of_decide_eq_true rfl⟩)
(.reject ⟨205, of_decide_eq_true rfl⟩)))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1371, of_decide_eq_true rfl⟩)
(.reject ⟨205, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1385, of_decide_eq_true rfl⟩)
(.accept ⟨1393, of_decide_eq_true rfl⟩)))))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨565, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨566, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨104, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.accept ⟨1397, of_decide_eq_true rfl⟩))))))
(.reject ⟨204, of_decide_eq_true rfl⟩))
(.reject ⟨709, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨212, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1302, of_decide_eq_true rfl⟩)
(.accept ⟨1310, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1361, of_decide_eq_true rfl⟩)
(.reject ⟨205, of_decide_eq_true rfl⟩)))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1373, of_decide_eq_true rfl⟩)
(.reject ⟨205, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1387, of_decide_eq_true rfl⟩)
(.accept ⟨1394, of_decide_eq_true rfl⟩)))))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨565, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨566, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨104, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.accept ⟨1398, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨411, of_decide_eq_true rfl⟩)))))
(.reject ⟨501, of_decide_eq_true rfl⟩))
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1409, of_decide_eq_true rfl⟩)
(.accept ⟨1413, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.accept ⟨1463, of_decide_eq_true rfl⟩)))
(.reject ⟨907, of_decide_eq_true rfl⟩))
(.reject ⟨204, of_decide_eq_true rfl⟩))
(.reject ⟨709, of_decide_eq_true rfl⟩))
(.reject ⟨566, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨242, of_decide_eq_true rfl⟩))
(.reject ⟨412, of_decide_eq_true rfl⟩)))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1435, of_decide_eq_true rfl⟩)
(.accept ⟨1441, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.accept ⟨1471, of_decide_eq_true rfl⟩)))
(.reject ⟨204, of_decide_eq_true rfl⟩))
(.reject ⟨709, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨212, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1437, of_decide_eq_true rfl⟩)
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.reject ⟨500, of_decide_eq_true rfl⟩))))
(.reject ⟨411, of_decide_eq_true rfl⟩)))))
(.reject ⟨773, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨532, of_decide_eq_true rfl⟩)))
(.reject ⟨572, of_decide_eq_true rfl⟩))
(.reject ⟨475, of_decide_eq_true rfl⟩)))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨686, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨48, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨237, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨844, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1301, of_decide_eq_true rfl⟩)
(.accept ⟨1309, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1410, of_decide_eq_true rfl⟩)
(.accept ⟨1414, of_decide_eq_true rfl⟩)))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨500, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨501, of_decide_eq_true rfl⟩)
(.accept ⟨1464, of_decide_eq_true rfl⟩)))))
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨1360, of_decide_eq_true rfl⟩)
(.reject ⟨907, of_decide_eq_true rfl⟩))
(.reject ⟨499, of_decide_eq_true rfl⟩))
(.reject ⟨205, of_decide_eq_true rfl⟩)))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨701, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1436, of_decide_eq_true rfl⟩)
(.accept ⟨1442, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.accept ⟨1472, of_decide_eq_true rfl⟩))))
(.reject ⟨773, of_decide_eq_true rfl⟩)))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1372, of_decide_eq_true rfl⟩)
(.reject ⟨205, of_decide_eq_true rfl⟩))
(.split ⟨19, of_decide_eq_true rfl⟩
(.accept ⟨1386, of_decide_eq_true rfl⟩)
(.reject ⟨232, of_decide_eq_true rfl⟩)))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨701, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.reject ⟨778, of_decide_eq_true rfl⟩)))
(.reject ⟨501, of_decide_eq_true rfl⟩))
(.reject ⟨242, of_decide_eq_true rfl⟩)))
(.reject ⟨204, of_decide_eq_true rfl⟩))
(.reject ⟨709, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨212, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨1303, of_decide_eq_true rfl⟩)
(.accept ⟨1362, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.accept ⟨1374, of_decide_eq_true rfl⟩)
(.accept ⟨1388, of_decide_eq_true rfl⟩))))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨701, of_decide_eq_true rfl⟩))
(.reject ⟨412, of_decide_eq_true rfl⟩))
(.reject ⟨296, of_decide_eq_true rfl⟩))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.accept ⟨1438, of_decide_eq_true rfl⟩)
(.reject ⟨773, of_decide_eq_true rfl⟩))
(.reject ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.accept ⟨1456, of_decide_eq_true rfl⟩))))))
(.reject ⟨839, of_decide_eq_true rfl⟩)))
(.reject ⟨500, of_decide_eq_true rfl⟩))))
(.reject ⟨411, of_decide_eq_true rfl⟩)))))
(.reject ⟨898, of_decide_eq_true rfl⟩)))
(.reject ⟨786, of_decide_eq_true rfl⟩))
(.reject ⟨780, of_decide_eq_true rfl⟩))
(.reject ⟨770, of_decide_eq_true rfl⟩))
(.reject ⟨677, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.reject ⟨451, of_decide_eq_true rfl⟩))
(.reject ⟨415, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨51, of_decide_eq_true rfl⟩))
(.reject ⟨174, of_decide_eq_true rfl⟩)))
(.reject ⟨235, of_decide_eq_true rfl⟩))
(.reject ⟨200, of_decide_eq_true rfl⟩))
(.reject ⟨199, of_decide_eq_true rfl⟩))
(.reject ⟨197, of_decide_eq_true rfl⟩)))
(.reject ⟨44, of_decide_eq_true rfl⟩)))
(.reject ⟨766, of_decide_eq_true rfl⟩))
(.reject ⟨874, of_decide_eq_true rfl⟩))
(.reject ⟨873, of_decide_eq_true rfl⟩)))
(.reject ⟨655, of_decide_eq_true rfl⟩))))))))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨865, of_decide_eq_true rfl⟩))
(.reject ⟨741, of_decide_eq_true rfl⟩)))
(.reject ⟨581, of_decide_eq_true rfl⟩))
(.reject ⟨526, of_decide_eq_true rfl⟩)))))
(.reject ⟨229, of_decide_eq_true rfl⟩))))))))
(.reject ⟨179, of_decide_eq_true rfl⟩))))
(.reject ⟨74, of_decide_eq_true rfl⟩)))
(.reject ⟨196, of_decide_eq_true rfl⟩))))
(.reject ⟨901, of_decide_eq_true rfl⟩))
(.reject ⟨888, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨823, of_decide_eq_true rfl⟩)))
(.reject ⟨640, of_decide_eq_true rfl⟩))
(.reject ⟨432, of_decide_eq_true rfl⟩))
(.reject ⟨419, of_decide_eq_true rfl⟩))
(.reject ⟨422, of_decide_eq_true rfl⟩))
(.reject ⟨145, of_decide_eq_true rfl⟩))
(.reject ⟨593, of_decide_eq_true rfl⟩))))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.reject ⟨380, of_decide_eq_true rfl⟩))
(.reject ⟨33, of_decide_eq_true rfl⟩))
(.reject ⟨26, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked214 : Certificate.checkMask projection candidates clauses 2185477114838251908240236932487628161902706688 368316699861390259187850596502333185061027848 cert214 = true := by
  decide +kernel
/-- The coverage subtree at node 168; `checked168` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert168 : Certificate 151 1510 1149 := .split ⟨131, of_decide_eq_true rfl⟩ cert169 cert214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked168 : Certificate.checkMask projection candidates clauses 2185474392579316540732529225490768707757015040 368316699861390259187850596502333185061027848 cert168 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2185474392579316540732529225490768707757015040 368316699861390259187850596502333185061027848 2185477114838251908240236932487628161902706688 368319422120325626695558303499192639206719496 ⟨131, of_decide_eq_true rfl⟩ cert169 cert214 (by decide +kernel) checked169 checked214
/-- The coverage subtree at node 166; `checked166` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert166 : Certificate 151 1510 1149 := .split ⟨150, of_decide_eq_true rfl⟩ cert167 cert168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked166 : Certificate.checkMask projection candidates clauses 758226699873356659674243256041273571374268416 368316699861390259187850596502333185061027848 cert166 = true := by
  exact Certificate.checkMask_split projection candidates clauses 758226699873356659674243256041273571374268416 368316699861390259187850596502333185061027848 2185474392579316540732529225490768707757015040 1795564392567350140246136565951828321443774472 ⟨150, of_decide_eq_true rfl⟩ cert167 cert168 (by decide +kernel) checked167 checked168
/-- The coverage subtree at node 164; `checked164` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert164 : Certificate 151 1510 1149 := .split ⟨67, of_decide_eq_true rfl⟩ cert165 cert166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked164 : Certificate.checkMask projection candidates clauses 758226699873356659674243108467320981697855488 368316699861390259187850596502333185061027848 cert164 = true := by
  exact Certificate.checkMask_split projection candidates clauses 758226699873356659674243108467320981697855488 368316699861390259187850596502333185061027848 758226699873356659674243256041273571374268416 368316699861390259187850744076285774737440776 ⟨67, of_decide_eq_true rfl⟩ cert165 cert166 (by decide +kernel) checked165 checked166
/-- The coverage subtree at node 162; `checked162` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert162 : Certificate 151 1510 1149 := .split ⟨149, of_decide_eq_true rfl⟩ cert163 cert164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked162 : Certificate.checkMask projection candidates clauses 44602853520376719145100123742573413506482176 368316699861390259187850596502333185061027848 cert162 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376719145100123742573413506482176 368316699861390259187850596502333185061027848 758226699873356659674243108467320981697855488 1081940546214370199716993581227080753252401160 ⟨149, of_decide_eq_true rfl⟩ cert163 cert164 (by decide +kernel) checked163 checked164
/-- The coverage subtree at node 215; `checked215` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert215 : Certificate 151 1510 1149 := (.reject ⟨912, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked215 : Certificate.checkMask projection candidates clauses 401414776696866689409671616104947197602168832 11504776684900288923279104139959400965341192 cert215 = true := by
  decide +kernel
/-- The coverage subtree at node 161; `checked161` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert161 : Certificate 151 1510 1149 := .split ⟨148, of_decide_eq_true rfl⟩ cert162 cert215
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked161 : Certificate.checkMask projection candidates clauses 44602853520376719145100123742573413506482176 11504776684900288923279104139959400965341192 cert161 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376719145100123742573413506482176 11504776684900288923279104139959400965341192 401414776696866689409671616104947197602168832 368316699861390259187850596502333185061027848 ⟨148, of_decide_eq_true rfl⟩ cert162 cert215 (by decide +kernel) checked162 checked215
/-- The coverage subtree at node 216; `checked216` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert216 : Certificate 151 1510 1149 := (.reject ⟨902, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked216 : Certificate.checkMask projection candidates clauses 44602853520376758759181380874742210278457344 11504776684900249309197847007790604193366024 cert216 = true := by
  decide +kernel
/-- The coverage subtree at node 160; `checked160` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert160 : Certificate 151 1510 1149 := .split ⟨95, of_decide_eq_true rfl⟩ cert161 cert216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked160 : Certificate.checkMask projection candidates clauses 44602853520376719145100123742573413506482176 11504776684900249309197847007790604193366024 cert160 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376719145100123742573413506482176 11504776684900249309197847007790604193366024 44602853520376758759181380874742210278457344 11504776684900288923279104139959400965341192 ⟨95, of_decide_eq_true rfl⟩ cert161 cert216 (by decide +kernel) checked161 checked216
/-- The coverage subtree at node 217; `checked217` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert217 : Certificate 151 1510 1149 := (.reject ⟨424, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked217 : Certificate.checkMask projection candidates clauses 44602853520376719145100160636061560925585408 11504776684900249309197810114302456774262792 cert217 = true := by
  decide +kernel
/-- The coverage subtree at node 159; `checked159` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert159 : Certificate 151 1510 1149 := .split ⟨65, of_decide_eq_true rfl⟩ cert160 cert217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked159 : Certificate.checkMask projection candidates clauses 44602853520376719145100123742573413506482176 11504776684900249309197810114302456774262792 cert159 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376719145100123742573413506482176 11504776684900249309197810114302456774262792 44602853520376719145100160636061560925585408 11504776684900249309197847007790604193366024 ⟨65, of_decide_eq_true rfl⟩ cert160 cert217 (by decide +kernel) checked160 checked217
/-- The coverage subtree at node 218; `checked218` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert218 : Certificate 151 1510 1149 := (.reject ⟨900, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked218 : Certificate.checkMask projection candidates clauses 55753226119642030715867982878897594259472384 354404085634937738429950977978276021272584 cert218 = true := by
  decide +kernel
/-- The coverage subtree at node 158; `checked158` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert158 : Certificate 151 1510 1149 := .split ⟨143, of_decide_eq_true rfl⟩ cert159 cert218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked158 : Certificate.checkMask projection candidates clauses 44602853520376719145100123742573413506482176 354404085634937738429950977978276021272584 cert158 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376719145100123742573413506482176 354404085634937738429950977978276021272584 55753226119642030715867982878897594259472384 11504776684900249309197810114302456774262792 ⟨143, of_decide_eq_true rfl⟩ cert159 cert218 (by decide +kernel) checked159 checked218
/-- The coverage subtree at node 219; `checked219` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert219 : Certificate 151 1510 1149 := (.reject ⟨876, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked219 : Certificate.checkMask projection candidates clauses 44951302664103760131686619340583544155013120 5954941907896751843455379968145372741640 cert219 = true := by
  decide +kernel
/-- The coverage subtree at node 157; `checked157` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert157 : Certificate 151 1510 1149 := .split ⟨138, of_decide_eq_true rfl⟩ cert158 cert219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked157 : Certificate.checkMask projection candidates clauses 44602853520376719145100123742573413506482176 5954941907896751843455379968145372741640 cert157 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376719145100123742573413506482176 5954941907896751843455379968145372741640 44951302664103760131686619340583544155013120 354404085634937738429950977978276021272584 ⟨138, of_decide_eq_true rfl⟩ cert158 cert219 (by decide +kernel) checked158 checked219
/-- The coverage subtree at node 155; `checked155` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert155 : Certificate 151 1510 1149 := .split ⟨93, of_decide_eq_true rfl⟩ cert156 cert157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked155 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531214313488384 5954941907896751843455379968145372741640 cert155 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376709241579809459531214313488384 5954941907896751843455379968145372741640 44602853520376719145100123742573413506482176 5954941907906655363769663010344565735432 ⟨93, of_decide_eq_true rfl⟩ cert156 cert157 (by decide +kernel) checked156 checked157
/-- The coverage subtree at node 220; `checked220` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert220 : Certificate 151 1510 1149 := (.reject ⟨494, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked220 : Certificate.checkMask projection candidates clauses 44602853520376709242184272369338528900841472 5954941907896751238992470160830785388552 cert220 = true := by
  decide +kernel
/-- The coverage subtree at node 154; `checked154` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert154 : Certificate 151 1510 1149 := .split ⟨79, of_decide_eq_true rfl⟩ cert155 cert220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked154 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531214313488384 5954941907896751238992470160830785388552 cert154 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376709241579809459531214313488384 5954941907896751238992470160830785388552 44602853520376709242184272369338528900841472 5954941907896751843455379968145372741640 ⟨79, of_decide_eq_true rfl⟩ cert155 cert220 (by decide +kernel) checked155 checked220
/-- The coverage subtree at node 221; `checked221` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert221 : Certificate 151 1510 1149 := (.reject ⟨805, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked221 : Certificate.checkMask projection candidates clauses 44603193802743630180043272834138646081699840 5614659540975812775529095553399017177096 cert221 = true := by
  decide +kernel
/-- The coverage subtree at node 153; `checked153` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert153 : Certificate 151 1510 1149 := .split ⟨128, of_decide_eq_true rfl⟩ cert154 cert221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked153 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531214313488384 5614659540975812775529095553399017177096 cert153 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376709241579809459531214313488384 5614659540975812775529095553399017177096 44603193802743630180043272834138646081699840 5954941907896751238992470160830785388552 ⟨128, of_decide_eq_true rfl⟩ cert154 cert221 (by decide +kernel) checked154 checked221
/-- The coverage subtree at node 222; `checked222` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert222 : Certificate 151 1510 1149 := (.reject ⟨791, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked222 : Certificate.checkMask projection candidates clauses 44603023661560169710811541146834930197594112 5444518357515343543797408249683133071368 cert222 = true := by
  decide +kernel
/-- The coverage subtree at node 152; `checked152` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert152 : Certificate 151 1510 1149 := .split ⟨127, of_decide_eq_true rfl⟩ cert153 cert222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked152 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531214313488384 5444518357515343543797408249683133071368 cert152 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376709241579809459531214313488384 5444518357515343543797408249683133071368 44603023661560169710811541146834930197594112 5614659540975812775529095553399017177096 ⟨127, of_decide_eq_true rfl⟩ cert153 cert222 (by decide +kernel) checked153 checked222
/-- The coverage subtree at node 223; `checked223` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert223 : Certificate 151 1510 1149 := (.reject ⟨674, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked223 : Certificate.checkMask projection candidates clauses 44602853520701227795238236186314370334064640 5444518032996789885370681466527112495112 cert223 = true := by
  decide +kernel
/-- The coverage subtree at node 151; `checked151` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert151 : Certificate 151 1510 1149 := .split ⟨108, of_decide_eq_true rfl⟩ cert152 cert223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked151 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531214313488384 5444518032996789885370681466527112495112 cert151 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376709241579809459531214313488384 5444518032996789885370681466527112495112 44602853520701227795238236186314370334064640 5444518357515343543797408249683133071368 ⟨108, of_decide_eq_true rfl⟩ cert152 cert223 (by decide +kernel) checked152 checked223
/-- The coverage subtree at node 224; `checked224` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert224 : Certificate 151 1510 1149 := (.reject ⟨6, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked224 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531214313488392 5444518032996789885370681466527112495104 cert224 = true := by
  decide +kernel
/-- The coverage subtree at node 150; `checked150` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert150 : Certificate 151 1510 1149 := .split ⟨3, of_decide_eq_true rfl⟩ cert151 cert224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked150 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531214313488384 5444518032996789885370681466527112495104 cert150 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376709241579809459531214313488384 5444518032996789885370681466527112495104 44602853520376709241579809459531214313488392 5444518032996789885370681466527112495112 ⟨3, of_decide_eq_true rfl⟩ cert151 cert224 (by decide +kernel) checked151 checked224
/-- The coverage subtree at node 225; `checked225` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert225 : Certificate 151 1510 1149 := (.reject ⟨151, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked225 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531214380597248 5444518032996789885370681466527045386240 cert225 = true := by
  decide +kernel
/-- The coverage subtree at node 149; `checked149` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert149 : Certificate 151 1510 1149 := .split ⟨26, of_decide_eq_true rfl⟩ cert150 cert225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked149 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531214313488384 5444518032996789885370681466527045386240 cert149 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376709241579809459531214313488384 5444518032996789885370681466527045386240 44602853520376709241579809459531214380597248 5444518032996789885370681466527112495104 ⟨26, of_decide_eq_true rfl⟩ cert150 cert225 (by decide +kernel) checked150 checked225
/-- The coverage subtree at node 226; `checked226` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert226 : Certificate 151 1510 1149 := (.reject ⟨657, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked226 : Certificate.checkMask projection candidates clauses 44602853520538968518409022822922792323776512 5444517870737513056157318074949035098112 cert226 = true := by
  decide +kernel
/-- The coverage subtree at node 148; `checked148` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert148 : Certificate 151 1510 1149 := .split ⟨107, of_decide_eq_true rfl⟩ cert149 cert226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked148 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531214313488384 5444517870737513056157318074949035098112 cert148 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376709241579809459531214313488384 5444517870737513056157318074949035098112 44602853520538968518409022822922792323776512 5444518032996789885370681466527045386240 ⟨107, of_decide_eq_true rfl⟩ cert149 cert226 (by decide +kernel) checked149 checked226
/-- The coverage subtree at node 227; `checked227` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert227 : Certificate 151 1510 1149 := (.reject ⟨138, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked227 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531214321876992 5444517870737513056157318074949026709504 cert227 = true := by
  decide +kernel
/-- The coverage subtree at node 147; `checked147` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert147 : Certificate 151 1510 1149 := .split ⟨23, of_decide_eq_true rfl⟩ cert148 cert227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked147 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531214313488384 5444517870737513056157318074949026709504 cert147 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376709241579809459531214313488384 5444517870737513056157318074949026709504 44602853520376709241579809459531214321876992 5444517870737513056157318074949035098112 ⟨23, of_decide_eq_true rfl⟩ cert148 cert227 (by decide +kernel) checked148 checked227
/-- The coverage subtree at node 228; `checked228` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert228 : Certificate 151 1510 1149 := (.reject ⟨522, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked228 : Certificate.checkMask projection candidates clauses 44602853520376709260922622573365281108787200 5444517870737493713344204240882231410688 cert228 = true := by
  decide +kernel
/-- The coverage subtree at node 146; `checked146` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert146 : Certificate 151 1510 1149 := .split ⟨84, of_decide_eq_true rfl⟩ cert147 cert228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked146 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531214313488384 5444517870737493713344204240882231410688 cert146 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376709241579809459531214313488384 5444517870737493713344204240882231410688 44602853520376709260922622573365281108787200 5444517870737513056157318074949026709504 ⟨84, of_decide_eq_true rfl⟩ cert147 cert228 (by decide +kernel) checked147 checked228
/-- The coverage subtree at node 229; `checked229` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert229 : Certificate 151 1510 1149 := (.reject ⟨355, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked229 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459812689290199040 5444517870737493713344203959407254700032 cert229 = true := by
  decide +kernel
/-- The coverage subtree at node 145; `checked145` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert145 : Certificate 151 1510 1149 := .split ⟨48, of_decide_eq_true rfl⟩ cert146 cert229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked145 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531214313488384 5444517870737493713344203959407254700032 cert145 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376709241579809459531214313488384 5444517870737493713344203959407254700032 44602853520376709241579809459812689290199040 5444517870737493713344204240882231410688 ⟨48, of_decide_eq_true rfl⟩ cert146 cert229 (by decide +kernel) checked146 checked229
/-- The coverage subtree at node 230; `checked230` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert230 : Certificate 151 1510 1149 := (.reject ⟨345, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked230 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459671951801843712 5444517870737493713344203818669766344704 cert230 = true := by
  decide +kernel
/-- The coverage subtree at node 144; `checked144` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert144 : Certificate 151 1510 1149 := .split ⟨47, of_decide_eq_true rfl⟩ cert145 cert230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked144 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531214313488384 5444517870737493713344203818669766344704 cert144 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376709241579809459531214313488384 5444517870737493713344203818669766344704 44602853520376709241579809459671951801843712 5444517870737493713344203959407254700032 ⟨47, of_decide_eq_true rfl⟩ cert145 cert230 (by decide +kernel) checked145 checked230
/-- The coverage subtree at node 231; `checked231` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert231 : Certificate 151 1510 1149 := (.reject ⟨141, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked231 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531214330265600 5444517870737493713344203818669749567488 cert231 = true := by
  decide +kernel
/-- The coverage subtree at node 143; `checked143` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert143 : Certificate 151 1510 1149 := .split ⟨24, of_decide_eq_true rfl⟩ cert144 cert231
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked143 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531214313488384 5444517870737493713344203818669749567488 cert143 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376709241579809459531214313488384 5444517870737493713344203818669749567488 44602853520376709241579809459531214330265600 5444517870737493713344203818669766344704 ⟨24, of_decide_eq_true rfl⟩ cert144 cert231 (by decide +kernel) checked144 checked231
/-- The coverage subtree at node 232; `checked232` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert232 : Certificate 151 1510 1149 := (.reject ⟨99, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked232 : Certificate.checkMask projection candidates clauses 44602853520376711717459888030291764111736832 5444517870735017833265633058119951319040 cert232 = true := by
  decide +kernel
/-- The coverage subtree at node 142; `checked142` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert142 : Certificate 151 1510 1149 := .split ⟨91, of_decide_eq_true rfl⟩ cert143 cert232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked142 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531214313488384 5444517870735017833265633058119951319040 cert142 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376709241579809459531214313488384 5444517870735017833265633058119951319040 44602853520376711717459888030291764111736832 5444517870737493713344203818669749567488 ⟨91, of_decide_eq_true rfl⟩ cert143 cert232 (by decide +kernel) checked143 checked232
/-- The coverage subtree at node 233; `checked233` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert233 : Certificate 151 1510 1149 := (.reject ⟨338, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked233 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459601583057666048 5444517870735017833265632987751207141376 cert233 = true := by
  decide +kernel
/-- The coverage subtree at node 141; `checked141` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert141 : Certificate 151 1510 1149 := .split ⟨46, of_decide_eq_true rfl⟩ cert142 cert233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked141 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531214313488384 5444517870735017833265632987751207141376 cert141 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376709241579809459531214313488384 5444517870735017833265632987751207141376 44602853520376709241579809459601583057666048 5444517870735017833265633058119951319040 ⟨46, of_decide_eq_true rfl⟩ cert142 cert233 (by decide +kernel) checked142 checked233
/-- The coverage subtree at node 234; `checked234` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert234 : Certificate 151 1510 1149 := (.reject ⟨307, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked234 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459566398685577216 5444517870735017833265632952566835052544 cert234 = true := by
  decide +kernel
/-- The coverage subtree at node 140; `checked140` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert140 : Certificate 151 1510 1149 := .split ⟨45, of_decide_eq_true rfl⟩ cert141 cert234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked140 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531214313488384 5444517870735017833265632952566835052544 cert140 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376709241579809459531214313488384 5444517870735017833265632952566835052544 44602853520376709241579809459566398685577216 5444517870735017833265632987751207141376 ⟨45, of_decide_eq_true rfl⟩ cert141 cert234 (by decide +kernel) checked141 checked234
/-- The coverage subtree at node 235; `checked235` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert235 : Certificate 151 1510 1149 := (.reject ⟨285, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked235 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459535612359999488 5444517870735017833265632948168788541440 cert235 = true := by
  decide +kernel
/-- The coverage subtree at node 139; `checked139` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert139 : Certificate 151 1510 1149 := .split ⟨42, of_decide_eq_true rfl⟩ cert140 cert235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked139 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531214313488384 5444517870735017833265632948168788541440 cert139 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376709241579809459531214313488384 5444517870735017833265632948168788541440 44602853520376709241579809459535612359999488 5444517870735017833265632952566835052544 ⟨42, of_decide_eq_true rfl⟩ cert140 cert235 (by decide +kernel) checked140 checked235
/-- The coverage subtree at node 236; `checked236` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert236 : Certificate 151 1510 1149 := (.reject ⟨191, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked236 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531216460972032 5444517870735017833265632948166641057792 cert236 = true := by
  decide +kernel
/-- The coverage subtree at node 138; `checked138` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert138 : Certificate 151 1510 1149 := .split ⟨31, of_decide_eq_true rfl⟩ cert139 cert236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked138 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531214313488384 5444517870735017833265632948166641057792 cert138 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376709241579809459531214313488384 5444517870735017833265632948166641057792 44602853520376709241579809459531216460972032 5444517870735017833265632948168788541440 ⟨31, of_decide_eq_true rfl⟩ cert139 cert236 (by decide +kernel) checked139 checked236
/-- The coverage subtree at node 237; `checked237` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert237 : Certificate 151 1510 1149 := (.reject ⟨94, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked237 : Certificate.checkMask projection candidates clauses 44602853520376709243997661098760472662900736 5444517870735015415413993718908291645440 cert237 = true := by
  decide +kernel
/-- The coverage subtree at node 137; `checked137` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert137 : Certificate 151 1510 1149 := .split ⟨81, of_decide_eq_true rfl⟩ cert138 cert237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked137 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531214313488384 5444517870735015415413993718908291645440 cert137 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376709241579809459531214313488384 5444517870735015415413993718908291645440 44602853520376709243997661098760472662900736 5444517870735017833265632948166641057792 ⟨81, of_decide_eq_true rfl⟩ cert138 cert237 (by decide +kernel) checked138 checked237
/-- The coverage subtree at node 238; `checked238` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert238 : Certificate 151 1510 1149 := (.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨86, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.reject ⟨123, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨124, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨591, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨656, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨148, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨150, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨248, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨424, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨660, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨650, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨423, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨661, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨675, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨528, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨842, of_decide_eq_true rfl⟩)
(.split ⟨81, of_decide_eq_true rfl⟩
(.reject ⟨852, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨502, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨499, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨500, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨501, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.reject ⟨854, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨49, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨598, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.reject ⟨1081, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨108, of_decide_eq_true rfl⟩)
(.split ⟨150, of_decide_eq_true rfl⟩
(.reject ⟨1129, of_decide_eq_true rfl⟩)
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.accept ⟨1500, of_decide_eq_true rfl⟩)
(.accept ⟨1501, of_decide_eq_true rfl⟩))
(.reject ⟨791, of_decide_eq_true rfl⟩))
(.reject ⟨269, of_decide_eq_true rfl⟩))
(.reject ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨553, of_decide_eq_true rfl⟩))
(.reject ⟨356, of_decide_eq_true rfl⟩))
(.reject ⟨249, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨672, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨99, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨100, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨336, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨345, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨190, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨116, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨111, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨343, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨548, of_decide_eq_true rfl⟩)
(.accept ⟨1502, of_decide_eq_true rfl⟩)))))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨147, of_decide_eq_true rfl⟩)))
(.reject ⟨102, of_decide_eq_true rfl⟩))))))
(.reject ⟨877, of_decide_eq_true rfl⟩))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨633, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨587, of_decide_eq_true rfl⟩))
(.reject ⟨498, of_decide_eq_true rfl⟩))
(.reject ⟨364, of_decide_eq_true rfl⟩))
(.reject ⟨149, of_decide_eq_true rfl⟩))
(.reject ⟨26, of_decide_eq_true rfl⟩))
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨913, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨914, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨296, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨586, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨915, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨918, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨877, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨860, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨862, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨649, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨866, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨867, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨868, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨870, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨871, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨872, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.accept ⟨1503, of_decide_eq_true rfl⟩)
(.accept ⟨1504, of_decide_eq_true rfl⟩))
(.reject ⟨791, of_decide_eq_true rfl⟩))
(.reject ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨553, of_decide_eq_true rfl⟩))
(.reject ⟨356, of_decide_eq_true rfl⟩))
(.reject ⟨249, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨672, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨99, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨100, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨125, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨97, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨137, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨336, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨345, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨190, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨116, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨111, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨343, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨514, of_decide_eq_true rfl⟩)
(.accept ⟨1505, of_decide_eq_true rfl⟩))))
(.reject ⟨371, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨367, of_decide_eq_true rfl⟩)))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))))
(.reject ⟨342, of_decide_eq_true rfl⟩)))
(.reject ⟨18, of_decide_eq_true rfl⟩)))))))))))))))))
(.reject ⟨865, of_decide_eq_true rfl⟩))
(.reject ⟨581, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨899, of_decide_eq_true rfl⟩))
(.reject ⟨763, of_decide_eq_true rfl⟩))
(.reject ⟨653, of_decide_eq_true rfl⟩))
(.reject ⟨37, of_decide_eq_true rfl⟩))
(.reject ⟨636, of_decide_eq_true rfl⟩))
(.reject ⟨525, of_decide_eq_true rfl⟩))
(.reject ⟨543, of_decide_eq_true rfl⟩))
(.reject ⟨280, of_decide_eq_true rfl⟩))
(.reject ⟨537, of_decide_eq_true rfl⟩))
(.reject ⟨415, of_decide_eq_true rfl⟩))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨178, of_decide_eq_true rfl⟩))))))
(.reject ⟨890, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨823, of_decide_eq_true rfl⟩))
(.reject ⟨746, of_decide_eq_true rfl⟩))))
(.reject ⟨802, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨103, of_decide_eq_true rfl⟩))
(.reject ⟨784, of_decide_eq_true rfl⟩))
(.reject ⟨616, of_decide_eq_true rfl⟩))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨471, of_decide_eq_true rfl⟩))
(.reject ⟨482, of_decide_eq_true rfl⟩))
(.reject ⟨569, of_decide_eq_true rfl⟩))
(.reject ⟨380, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))
(.reject ⟨301, of_decide_eq_true rfl⟩))
(.reject ⟨31, of_decide_eq_true rfl⟩))
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨81, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨114, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨205, of_decide_eq_true rfl⟩)
(.split ⟨148, of_decide_eq_true rfl⟩
(.reject ⟨207, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨214, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨218, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨75, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨76, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨111, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨219, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨220, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨221, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨222, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨227, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨234, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨405, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨417, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨436, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨118, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨344, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨99, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨125, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨345, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨443, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨211, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨444, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨553, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨557, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨588, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨296, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨704, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨862, of_decide_eq_true rfl⟩)
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨866, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨867, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨868, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨870, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨871, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨872, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨918, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨49, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨237, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨598, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.accept ⟨1506, of_decide_eq_true rfl⟩)
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨823, of_decide_eq_true rfl⟩)))
(.reject ⟨427, of_decide_eq_true rfl⟩))))
(.reject ⟨799, of_decide_eq_true rfl⟩))
(.reject ⟨784, of_decide_eq_true rfl⟩))
(.reject ⟨780, of_decide_eq_true rfl⟩))
(.reject ⟨763, of_decide_eq_true rfl⟩))
(.reject ⟨736, of_decide_eq_true rfl⟩))
(.reject ⟨677, of_decide_eq_true rfl⟩))
(.reject ⟨668, of_decide_eq_true rfl⟩))
(.reject ⟨667, of_decide_eq_true rfl⟩))
(.reject ⟨653, of_decide_eq_true rfl⟩))
(.reject ⟨615, of_decide_eq_true rfl⟩))
(.reject ⟨37, of_decide_eq_true rfl⟩))
(.reject ⟨523, of_decide_eq_true rfl⟩))
(.reject ⟨280, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))
(.reject ⟨428, of_decide_eq_true rfl⟩))
(.reject ⟨526, of_decide_eq_true rfl⟩))
(.reject ⟨478, of_decide_eq_true rfl⟩))
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.reject ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨441, of_decide_eq_true rfl⟩))
(.reject ⟨415, of_decide_eq_true rfl⟩))
(.reject ⟨363, of_decide_eq_true rfl⟩))
(.reject ⟨367, of_decide_eq_true rfl⟩)))
(.reject ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨143, of_decide_eq_true rfl⟩))
(.reject ⟨229, of_decide_eq_true rfl⟩))
(.reject ⟨197, of_decide_eq_true rfl⟩))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨51, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨176, of_decide_eq_true rfl⟩))
(.reject ⟨102, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨235, of_decide_eq_true rfl⟩))
(.reject ⟨200, of_decide_eq_true rfl⟩))
(.reject ⟨199, of_decide_eq_true rfl⟩))
(.reject ⟨27, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨380, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨17, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨41, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨306, of_decide_eq_true rfl⟩)
(.split ⟨42, of_decide_eq_true rfl⟩
(.reject ⟨307, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨263, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨265, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨280, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.reject ⟨308, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨309, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨312, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨318, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨319, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨363, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.reject ⟨381, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨386, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.reject ⟨376, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨377, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨389, of_decide_eq_true rfl⟩)
(.accept ⟨1509, of_decide_eq_true rfl⟩))))))
(.reject ⟨368, of_decide_eq_true rfl⟩))))))))))))))))
(.reject ⟨22, of_decide_eq_true rfl⟩))))))))))))))))))))))))))))))))))))))))))))))))
(.reject ⟨74, of_decide_eq_true rfl⟩))))))
(.reject ⟨182, of_decide_eq_true rfl⟩))))))))))))))))))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked238 : Certificate.checkMask projection candidates clauses 44608298038247444256995223453250122604871680 262144 cert238 = true := by
  decide +kernel
/-- The coverage subtree at node 136; `checked136` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert136 : Certificate 151 1510 1149 := .split ⟨132, of_decide_eq_true rfl⟩ cert137 cert238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked136 : Certificate.checkMask projection candidates clauses 44602853520376709241579809459531214313488384 262144 cert136 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602853520376709241579809459531214313488384 262144 44608298038247444256995223453250122604871680 5444517870735015415413993718908291645440 ⟨132, of_decide_eq_true rfl⟩ cert137 cert238 (by decide +kernel) checked137 checked238
/-- The coverage subtree at node 134; `checked134` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert134 : Certificate 151 1510 1149 := .split ⟨120, of_decide_eq_true rfl⟩ cert135 cert136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked134 : Certificate.checkMask projection candidates clauses 44602852191148713456663936555724154033143808 262144 cert134 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602852191148713456663936555724154033143808 262144 44602853520376709241579809459531214313488384 1329227995784915872903807060280606720 ⟨120, of_decide_eq_true rfl⟩ cert135 cert136 (by decide +kernel) checked135 checked136
/-- The coverage subtree at node 132; `checked132` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert132 : Certificate 151 1510 1149 := .split ⟨83, of_decide_eq_true rfl⟩ cert133 cert134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked132 : Certificate.checkMask projection candidates clauses 44602852191148713446992529998807120635494400 262144 cert132 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602852191148713446992529998807120635494400 262144 44602852191148713456663936555724154033143808 9671406556917033397911552 ⟨83, of_decide_eq_true rfl⟩ cert133 cert134 (by decide +kernel) checked133 checked134
/-- The coverage subtree at node 130; `checked130` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert130 : Certificate 151 1510 1149 := .split ⟨90, of_decide_eq_true rfl⟩ cert131 cert132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked130 : Certificate.checkMask projection candidates clauses 44602852191148712209052490713426845736370176 262144 cert130 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602852191148712209052490713426845736370176 262144 44602852191148713446992529998807120635494400 1237940039285380274899386368 ⟨90, of_decide_eq_true rfl⟩ cert131 cert132 (by decide +kernel) checked131 checked132
/-- The coverage subtree at node 239; `checked239` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert239 : Certificate 151 1510 1149 := (.reject ⟨78, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked239 : Certificate.checkMask projection candidates clauses 44602852191148712209052490713426845736632320 0 cert239 = true := by
  decide +kernel
/-- The coverage subtree at node 129; `checked129` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert129 : Certificate 151 1510 1149 := .split ⟨18, of_decide_eq_true rfl⟩ cert130 cert239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked129 : Certificate.checkMask projection candidates clauses 44602852191148712209052490713426845736370176 0 cert129 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602852191148712209052490713426845736370176 0 44602852191148712209052490713426845736632320 262144 ⟨18, of_decide_eq_true rfl⟩ cert130 cert239 (by decide +kernel) checked130 checked239
/-- The coverage subtree at node 127; `checked127` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert127 : Certificate 151 1510 1149 := .split ⟨35, of_decide_eq_true rfl⟩ cert128 cert129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked127 : Certificate.checkMask projection candidates clauses 44602852191148712209052490713426811376631808 0 cert127 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602852191148712209052490713426811376631808 0 44602852191148712209052490713426845736370176 34359738368 ⟨35, of_decide_eq_true rfl⟩ cert128 cert129 (by decide +kernel) checked128 checked129
/-- The coverage subtree at node 125; `checked125` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert125 : Certificate 151 1510 1149 := .split ⟨40, of_decide_eq_true rfl⟩ cert126 cert127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked125 : Certificate.checkMask projection candidates clauses 44602852191148712209052490713425711865004032 0 cert125 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602852191148712209052490713425711865004032 0 44602852191148712209052490713426811376631808 1099511627776 ⟨40, of_decide_eq_true rfl⟩ cert126 cert127 (by decide +kernel) checked126 checked127
/-- The coverage subtree at node 123; `checked123` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert123 : Certificate 151 1510 1149 := .split ⟨102, of_decide_eq_true rfl⟩ cert124 cert125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked123 : Certificate.checkMask projection candidates clauses 44602852191143641606651577795819725052182528 0 cert123 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602852191143641606651577795819725052182528 0 44602852191148712209052490713425711865004032 5070602400912917605986812821504 ⟨102, of_decide_eq_true rfl⟩ cert124 cert125 (by decide +kernel) checked124 checked125
/-- The coverage subtree at node 121; `checked121` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert121 : Certificate 151 1510 1149 := .split ⟨82, of_decide_eq_true rfl⟩ cert122 cert123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked121 : Certificate.checkMask projection candidates clauses 44602852191143641601815874517361208353357824 0 cert121 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602852191143641601815874517361208353357824 0 44602852191143641606651577795819725052182528 4835703278458516698824704 ⟨82, of_decide_eq_true rfl⟩ cert122 cert123 (by decide +kernel) checked122 checked123
/-- The coverage subtree at node 119; `checked119` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert119 : Certificate 151 1510 1149 := .split ⟨41, of_decide_eq_true rfl⟩ cert120 cert121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked119 : Certificate.checkMask projection candidates clauses 44602852191143641601815874517359009330102272 0 cert119 = true := by
  exact Certificate.checkMask_split projection candidates clauses 44602852191143641601815874517359009330102272 0 44602852191143641601815874517361208353357824 2199023255552 ⟨41, of_decide_eq_true rfl⟩ cert120 cert121 (by decide +kernel) checked120 checked121
/-- The coverage subtree at node 117; `checked117` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert117 : Certificate 151 1510 1149 := .split ⟨145, of_decide_eq_true rfl⟩ cert118 cert119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked117 : Certificate.checkMask projection candidates clauses 1361794082395318744437972062286318141440 0 cert117 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1361794082395318744437972062286318141440 0 44602852191143641601815874517359009330102272 44601490397061246283071436545296723011960832 ⟨145, of_decide_eq_true rfl⟩ cert118 cert119 (by decide +kernel) checked118 checked119
/-- The coverage subtree at node 115; `checked115` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert115 : Certificate 151 1510 1149 := .split ⟨119, of_decide_eq_true rfl⟩ cert116 cert117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked115 : Certificate.checkMask projection candidates clauses 1361129468397426286501520158756177969152 0 cert115 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1361129468397426286501520158756177969152 0 1361794082395318744437972062286318141440 664613997892457936451903530140172288 ⟨119, of_decide_eq_true rfl⟩ cert116 cert117 (by decide +kernel) checked116 checked117
/-- The coverage subtree at node 113; `checked113` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert113 : Certificate 151 1510 1149 := .split ⟨99, of_decide_eq_true rfl⟩ cert114 cert115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked113 : Certificate.checkMask projection candidates clauses 1361129467763600986387405458007826366464 0 cert113 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1361129467763600986387405458007826366464 0 1361129468397426286501520158756177969152 633825300114114700748351602688 ⟨99, of_decide_eq_true rfl⟩ cert114 cert115 (by decide +kernel) checked114 checked115
/-- The coverage subtree at node 111; `checked111` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert111 : Certificate 151 1510 1149 := .split ⟨96, of_decide_eq_true rfl⟩ cert112 cert113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked111 : Certificate.checkMask projection candidates clauses 1361129467684372823873141120414282416128 0 cert111 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1361129467684372823873141120414282416128 0 1361129467763600986387405458007826366464 79228162514264337593543950336 ⟨96, of_decide_eq_true rfl⟩ cert112 cert113 (by decide +kernel) checked112 checked113
/-- The coverage subtree at node 109; `checked109` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert109 : Certificate 151 1510 1149 := .split ⟨89, of_decide_eq_true rfl⟩ cert110 cert111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked109 : Certificate.checkMask projection candidates clauses 1361129467683753853853498430276832854016 0 cert109 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1361129467683753853853498430276832854016 0 1361129467684372823873141120414282416128 618970019642690137449562112 ⟨89, of_decide_eq_true rfl⟩ cert110 cert111 (by decide +kernel) checked110 checked111
/-- The coverage subtree at node 107; `checked107` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert107 : Certificate 151 1510 1149 := .split ⟨39, of_decide_eq_true rfl⟩ cert108 cert109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked107 : Certificate.checkMask projection candidates clauses 1361129467683753853853498429727077040128 0 cert107 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1361129467683753853853498429727077040128 0 1361129467683753853853498430276832854016 549755813888 ⟨39, of_decide_eq_true rfl⟩ cert108 cert109 (by decide +kernel) checked108 checked109
/-- The coverage subtree at node 3; `checked3` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert3 : Certificate 151 1510 1149 := .split ⟨22, of_decide_eq_true rfl⟩ cert4 cert107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked3 : Certificate.checkMask projection candidates clauses 1361129467683753853853498429727072845824 0 cert3 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1361129467683753853853498429727072845824 0 1361129467683753853853498429727077040128 4194304 ⟨22, of_decide_eq_true rfl⟩ cert4 cert107 (by decide +kernel) checked4 checked107
/-- The coverage subtree at node 1; `checked1` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert1 : Certificate 151 1510 1149 := .split ⟨130, of_decide_eq_true rfl⟩ cert2 cert3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked1 : Certificate.checkMask projection candidates clauses 0 0 cert1 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 0 1361129467683753853853498429727072845824 1361129467683753853853498429727072845824 ⟨130, of_decide_eq_true rfl⟩ cert2 cert3 (by decide +kernel) checked2 checked3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem coverage (r : Row 151) (h : ∀ i, Satisfies (clauses i) r) :
    ∃ j, (fun i ↦ r (projection i)) = candidates j :=
  Certificate.coversMask projection candidates clauses cert1 checked1 r h
end TopologyByExample.Slices.NonHausdorffDomainTheory.Candidates
