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
def rowValueChunk0 (i : Fin 1768) : Nat := (if i.val < 64 then (if i.val < 32 then (if i.val < 16 then (if i.val < 8 then (if i.val < 4 then (if i.val < 2 then (if i.val < 1 then 0 else 4194304) else (if i.val < 3 then 1048576 else 5242880)) else (if i.val < 6 then (if i.val < 5 then 3145728 else 7340032) else (if i.val < 7 then 524288 else 4718592))) else (if i.val < 12 then (if i.val < 10 then (if i.val < 9 then 3670016 else 7864320) else (if i.val < 11 then 32768 else 4227072)) else (if i.val < 14 then (if i.val < 13 then 1081344 else 5275648) else (if i.val < 15 then 3178496 else 7372800)))) else (if i.val < 24 then (if i.val < 20 then (if i.val < 18 then (if i.val < 17 then 557056 else 4751360) else (if i.val < 19 then 3702784 else 7897088)) else (if i.val < 22 then (if i.val < 21 then 4096 else 4198400) else (if i.val < 23 then 1052672 else 5246976))) else (if i.val < 28 then (if i.val < 26 then (if i.val < 25 then 3149824 else 7344128) else (if i.val < 27 then 528384 else 4722688)) else (if i.val < 30 then (if i.val < 29 then 3674112 else 7868416) else (if i.val < 31 then 36864 else 4231168))))) else (if i.val < 48 then (if i.val < 40 then (if i.val < 36 then (if i.val < 34 then (if i.val < 33 then 1085440 else 5279744) else (if i.val < 35 then 3182592 else 7376896)) else (if i.val < 38 then (if i.val < 37 then 561152 else 4755456) else (if i.val < 39 then 3706880 else 7901184))) else (if i.val < 44 then (if i.val < 42 then (if i.val < 41 then 2048 else 4196352) else (if i.val < 43 then 1050624 else 5244928)) else (if i.val < 46 then (if i.val < 45 then 3147776 else 7342080) else (if i.val < 47 then 526336 else 4720640)))) else (if i.val < 56 then (if i.val < 52 then (if i.val < 50 then (if i.val < 49 then 3672064 else 7866368) else (if i.val < 51 then 34816 else 4229120)) else (if i.val < 54 then (if i.val < 53 then 1083392 else 5277696) else (if i.val < 55 then 3180544 else 7374848))) else (if i.val < 60 then (if i.val < 58 then (if i.val < 57 then 559104 else 4753408) else (if i.val < 59 then 3704832 else 7899136)) else (if i.val < 62 then (if i.val < 61 then 10240 else 4204544) else (if i.val < 63 then 1058816 else 5253120)))))) else (if i.val < 96 then (if i.val < 80 then (if i.val < 72 then (if i.val < 68 then (if i.val < 66 then (if i.val < 65 then 3155968 else 7350272) else (if i.val < 67 then 534528 else 4728832)) else (if i.val < 70 then (if i.val < 69 then 3680256 else 7874560) else (if i.val < 71 then 43008 else 4237312))) else (if i.val < 76 then (if i.val < 74 then (if i.val < 73 then 1091584 else 5285888) else (if i.val < 75 then 3188736 else 7383040)) else (if i.val < 78 then (if i.val < 77 then 567296 else 4761600) else (if i.val < 79 then 3713024 else 7907328)))) else (if i.val < 88 then (if i.val < 84 then (if i.val < 82 then (if i.val < 81 then 26624 else 4220928) else (if i.val < 83 then 1075200 else 5269504)) else (if i.val < 86 then (if i.val < 85 then 3172352 else 7366656) else (if i.val < 87 then 550912 else 4745216))) else (if i.val < 92 then (if i.val < 90 then (if i.val < 89 then 3696640 else 7890944) else (if i.val < 91 then 59392 else 4253696)) else (if i.val < 94 then (if i.val < 93 then 1107968 else 5302272) else (if i.val < 95 then 3205120 else 7399424))))) else (if i.val < 112 then (if i.val < 104 then (if i.val < 100 then (if i.val < 98 then (if i.val < 97 then 583680 else 4777984) else (if i.val < 99 then 3729408 else 7923712)) else (if i.val < 102 then (if i.val < 101 then 6144 else 4200448) else (if i.val < 103 then 1054720 else 5249024))) else (if i.val < 108 then (if i.val < 106 then (if i.val < 105 then 3151872 else 7346176) else (if i.val < 107 then 530432 else 4724736)) else (if i.val < 110 then (if i.val < 109 then 3676160 else 7870464) else (if i.val < 111 then 38912 else 4233216)))) else (if i.val < 120 then (if i.val < 116 then (if i.val < 114 then (if i.val < 113 then 1087488 else 5281792) else (if i.val < 115 then 3184640 else 7378944)) else (if i.val < 118 then (if i.val < 117 then 563200 else 4757504) else (if i.val < 119 then 3708928 else 7903232))) else (if i.val < 124 then (if i.val < 122 then (if i.val < 121 then 14336 else 4208640) else (if i.val < 123 then 1062912 else 5257216)) else (if i.val < 126 then (if i.val < 125 then 3160064 else 7354368) else (if i.val < 127 then 538624 else 4732928)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 1 of `rowValue` covering candidate indices `128` to `255`. -/
def rowValueChunk1 (i : Fin 1768) : Nat := (if i.val < 192 then (if i.val < 160 then (if i.val < 144 then (if i.val < 136 then (if i.val < 132 then (if i.val < 130 then (if i.val < 129 then 3684352 else 7878656) else (if i.val < 131 then 47104 else 4241408)) else (if i.val < 134 then (if i.val < 133 then 1095680 else 5289984) else (if i.val < 135 then 3192832 else 7387136))) else (if i.val < 140 then (if i.val < 138 then (if i.val < 137 then 571392 else 4765696) else (if i.val < 139 then 3717120 else 7911424)) else (if i.val < 142 then (if i.val < 141 then 30720 else 4225024) else (if i.val < 143 then 1079296 else 5273600)))) else (if i.val < 152 then (if i.val < 148 then (if i.val < 146 then (if i.val < 145 then 3176448 else 7370752) else (if i.val < 147 then 555008 else 4749312)) else (if i.val < 150 then (if i.val < 149 then 3700736 else 7895040) else (if i.val < 151 then 63488 else 4257792))) else (if i.val < 156 then (if i.val < 154 then (if i.val < 153 then 1112064 else 5306368) else (if i.val < 155 then 3209216 else 7403520)) else (if i.val < 158 then (if i.val < 157 then 587776 else 4782080) else (if i.val < 159 then 3733504 else 7927808))))) else (if i.val < 176 then (if i.val < 168 then (if i.val < 164 then (if i.val < 162 then (if i.val < 161 then 129024 else 4323328) else (if i.val < 163 then 1177600 else 5371904)) else (if i.val < 166 then (if i.val < 165 then 653312 else 4847616) else (if i.val < 167 then 3799040 else 7993344))) else (if i.val < 172 then (if i.val < 170 then (if i.val < 169 then 11264 else 4205568) else (if i.val < 171 then 1059840 else 5254144)) else (if i.val < 174 then (if i.val < 173 then 3156992 else 7351296) else (if i.val < 175 then 3681280 else 7875584)))) else (if i.val < 184 then (if i.val < 180 then (if i.val < 178 then (if i.val < 177 then 44032 else 4238336) else (if i.val < 179 then 1092608 else 5286912)) else (if i.val < 182 then (if i.val < 181 then 3189760 else 7384064) else (if i.val < 183 then 3714048 else 7908352))) else (if i.val < 188 then (if i.val < 186 then (if i.val < 185 then 15360 else 4209664) else (if i.val < 187 then 1063936 else 5258240)) else (if i.val < 190 then (if i.val < 189 then 3161088 else 7355392) else (if i.val < 191 then 3685376 else 7879680)))))) else (if i.val < 224 then (if i.val < 208 then (if i.val < 200 then (if i.val < 196 then (if i.val < 194 then (if i.val < 193 then 48128 else 4242432) else (if i.val < 195 then 1096704 else 5291008)) else (if i.val < 198 then (if i.val < 197 then 3193856 else 7388160) else (if i.val < 199 then 3718144 else 7912448))) else (if i.val < 204 then (if i.val < 202 then (if i.val < 201 then 28160 else 4222464) else (if i.val < 203 then 1076736 else 5271040)) else (if i.val < 206 then (if i.val < 205 then 3173888 else 7368192) else (if i.val < 207 then 3698176 else 7892480)))) else (if i.val < 216 then (if i.val < 212 then (if i.val < 210 then (if i.val < 209 then 60928 else 4255232) else (if i.val < 211 then 1109504 else 5303808)) else (if i.val < 214 then (if i.val < 213 then 3206656 else 7400960) else (if i.val < 215 then 3730944 else 7925248))) else (if i.val < 220 then (if i.val < 218 then (if i.val < 217 then 32256 else 4226560) else (if i.val < 219 then 1080832 else 5275136)) else (if i.val < 222 then (if i.val < 221 then 3177984 else 7372288) else (if i.val < 223 then 3702272 else 7896576))))) else (if i.val < 240 then (if i.val < 232 then (if i.val < 228 then (if i.val < 226 then (if i.val < 225 then 65024 else 4259328) else (if i.val < 227 then 1113600 else 5307904)) else (if i.val < 230 then (if i.val < 229 then 3210752 else 7405056) else (if i.val < 231 then 3735040 else 7929344))) else (if i.val < 236 then (if i.val < 234 then (if i.val < 233 then 130560 else 4324864) else (if i.val < 235 then 1179136 else 5373440)) else (if i.val < 238 then (if i.val < 237 then 3800576 else 7994880) else (if i.val < 239 then 256 else 4194560)))) else (if i.val < 248 then (if i.val < 244 then (if i.val < 242 then (if i.val < 241 then 1048832 else 5243136) else (if i.val < 243 then 3145984 else 7340288)) else (if i.val < 246 then (if i.val < 245 then 524544 else 4718848) else (if i.val < 247 then 3670272 else 7864576))) else (if i.val < 252 then (if i.val < 250 then (if i.val < 249 then 33024 else 4227328) else (if i.val < 251 then 1081600 else 5275904)) else (if i.val < 254 then (if i.val < 253 then 3178752 else 7373056) else (if i.val < 255 then 557312 else 4751616)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 2 of `rowValue` covering candidate indices `256` to `383`. -/
def rowValueChunk2 (i : Fin 1768) : Nat := (if i.val < 320 then (if i.val < 288 then (if i.val < 272 then (if i.val < 264 then (if i.val < 260 then (if i.val < 258 then (if i.val < 257 then 3703040 else 7897344) else (if i.val < 259 then 4352 else 4198656)) else (if i.val < 262 then (if i.val < 261 then 1052928 else 5247232) else (if i.val < 263 then 3150080 else 7344384))) else (if i.val < 268 then (if i.val < 266 then (if i.val < 265 then 528640 else 4722944) else (if i.val < 267 then 3674368 else 7868672)) else (if i.val < 270 then (if i.val < 269 then 37120 else 4231424) else (if i.val < 271 then 1085696 else 5280000)))) else (if i.val < 280 then (if i.val < 276 then (if i.val < 274 then (if i.val < 273 then 3182848 else 7377152) else (if i.val < 275 then 561408 else 4755712)) else (if i.val < 278 then (if i.val < 277 then 3707136 else 7901440) else (if i.val < 279 then 2304 else 4196608))) else (if i.val < 284 then (if i.val < 282 then (if i.val < 281 then 1050880 else 5245184) else (if i.val < 283 then 3148032 else 7342336)) else (if i.val < 286 then (if i.val < 285 then 526592 else 4720896) else (if i.val < 287 then 3672320 else 7866624))))) else (if i.val < 304 then (if i.val < 296 then (if i.val < 292 then (if i.val < 290 then (if i.val < 289 then 35072 else 4229376) else (if i.val < 291 then 1083648 else 5277952)) else (if i.val < 294 then (if i.val < 293 then 3180800 else 7375104) else (if i.val < 295 then 559360 else 4753664))) else (if i.val < 300 then (if i.val < 298 then (if i.val < 297 then 3705088 else 7899392) else (if i.val < 299 then 10496 else 4204800)) else (if i.val < 302 then (if i.val < 301 then 1059072 else 5253376) else (if i.val < 303 then 3156224 else 7350528)))) else (if i.val < 312 then (if i.val < 308 then (if i.val < 306 then (if i.val < 305 then 534784 else 4729088) else (if i.val < 307 then 3680512 else 7874816)) else (if i.val < 310 then (if i.val < 309 then 43264 else 4237568) else (if i.val < 311 then 1091840 else 5286144))) else (if i.val < 316 then (if i.val < 314 then (if i.val < 313 then 3188992 else 7383296) else (if i.val < 315 then 567552 else 4761856)) else (if i.val < 318 then (if i.val < 317 then 3713280 else 7907584) else (if i.val < 319 then 26880 else 4221184)))))) else (if i.val < 352 then (if i.val < 336 then (if i.val < 328 then (if i.val < 324 then (if i.val < 322 then (if i.val < 321 then 1075456 else 5269760) else (if i.val < 323 then 3172608 else 7366912)) else (if i.val < 326 then (if i.val < 325 then 551168 else 4745472) else (if i.val < 327 then 3696896 else 7891200))) else (if i.val < 332 then (if i.val < 330 then (if i.val < 329 then 59648 else 4253952) else (if i.val < 331 then 1108224 else 5302528)) else (if i.val < 334 then (if i.val < 333 then 3205376 else 7399680) else (if i.val < 335 then 583936 else 4778240)))) else (if i.val < 344 then (if i.val < 340 then (if i.val < 338 then (if i.val < 337 then 3729664 else 7923968) else (if i.val < 339 then 6400 else 4200704)) else (if i.val < 342 then (if i.val < 341 then 1054976 else 5249280) else (if i.val < 343 then 3152128 else 7346432))) else (if i.val < 348 then (if i.val < 346 then (if i.val < 345 then 530688 else 4724992) else (if i.val < 347 then 3676416 else 7870720)) else (if i.val < 350 then (if i.val < 349 then 39168 else 4233472) else (if i.val < 351 then 1087744 else 5282048))))) else (if i.val < 368 then (if i.val < 360 then (if i.val < 356 then (if i.val < 354 then (if i.val < 353 then 3184896 else 7379200) else (if i.val < 355 then 563456 else 4757760)) else (if i.val < 358 then (if i.val < 357 then 3709184 else 7903488) else (if i.val < 359 then 14592 else 4208896))) else (if i.val < 364 then (if i.val < 362 then (if i.val < 361 then 1063168 else 5257472) else (if i.val < 363 then 3160320 else 7354624)) else (if i.val < 366 then (if i.val < 365 then 538880 else 4733184) else (if i.val < 367 then 3684608 else 7878912)))) else (if i.val < 376 then (if i.val < 372 then (if i.val < 370 then (if i.val < 369 then 47360 else 4241664) else (if i.val < 371 then 1095936 else 5290240)) else (if i.val < 374 then (if i.val < 373 then 3193088 else 7387392) else (if i.val < 375 then 571648 else 4765952))) else (if i.val < 380 then (if i.val < 378 then (if i.val < 377 then 3717376 else 7911680) else (if i.val < 379 then 30976 else 4225280)) else (if i.val < 382 then (if i.val < 381 then 1079552 else 5273856) else (if i.val < 383 then 3176704 else 7371008)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 3 of `rowValue` covering candidate indices `384` to `511`. -/
def rowValueChunk3 (i : Fin 1768) : Nat := (if i.val < 448 then (if i.val < 416 then (if i.val < 400 then (if i.val < 392 then (if i.val < 388 then (if i.val < 386 then (if i.val < 385 then 555264 else 4749568) else (if i.val < 387 then 3700992 else 7895296)) else (if i.val < 390 then (if i.val < 389 then 63744 else 4258048) else (if i.val < 391 then 1112320 else 5306624))) else (if i.val < 396 then (if i.val < 394 then (if i.val < 393 then 3209472 else 7403776) else (if i.val < 395 then 588032 else 4782336)) else (if i.val < 398 then (if i.val < 397 then 3733760 else 7928064) else (if i.val < 399 then 129280 else 4323584)))) else (if i.val < 408 then (if i.val < 404 then (if i.val < 402 then (if i.val < 401 then 1177856 else 5372160) else (if i.val < 403 then 653568 else 4847872)) else (if i.val < 406 then (if i.val < 405 then 3799296 else 7993600) else (if i.val < 407 then 11520 else 4205824))) else (if i.val < 412 then (if i.val < 410 then (if i.val < 409 then 1060096 else 5254400) else (if i.val < 411 then 3157248 else 7351552)) else (if i.val < 414 then (if i.val < 413 then 3681536 else 7875840) else (if i.val < 415 then 44288 else 4238592))))) else (if i.val < 432 then (if i.val < 424 then (if i.val < 420 then (if i.val < 418 then (if i.val < 417 then 1092864 else 5287168) else (if i.val < 419 then 3190016 else 7384320)) else (if i.val < 422 then (if i.val < 421 then 3714304 else 7908608) else (if i.val < 423 then 15616 else 4209920))) else (if i.val < 428 then (if i.val < 426 then (if i.val < 425 then 1064192 else 5258496) else (if i.val < 427 then 3161344 else 7355648)) else (if i.val < 430 then (if i.val < 429 then 3685632 else 7879936) else (if i.val < 431 then 48384 else 4242688)))) else (if i.val < 440 then (if i.val < 436 then (if i.val < 434 then (if i.val < 433 then 1096960 else 5291264) else (if i.val < 435 then 3194112 else 7388416)) else (if i.val < 438 then (if i.val < 437 then 3718400 else 7912704) else (if i.val < 439 then 28416 else 4222720))) else (if i.val < 444 then (if i.val < 442 then (if i.val < 441 then 1076992 else 5271296) else (if i.val < 443 then 3174144 else 7368448)) else (if i.val < 446 then (if i.val < 445 then 3698432 else 7892736) else (if i.val < 447 then 61184 else 4255488)))))) else (if i.val < 480 then (if i.val < 464 then (if i.val < 456 then (if i.val < 452 then (if i.val < 450 then (if i.val < 449 then 1109760 else 5304064) else (if i.val < 451 then 3206912 else 7401216)) else (if i.val < 454 then (if i.val < 453 then 3731200 else 7925504) else (if i.val < 455 then 32512 else 4226816))) else (if i.val < 460 then (if i.val < 458 then (if i.val < 457 then 1081088 else 5275392) else (if i.val < 459 then 3178240 else 7372544)) else (if i.val < 462 then (if i.val < 461 then 3702528 else 7896832) else (if i.val < 463 then 65280 else 4259584)))) else (if i.val < 472 then (if i.val < 468 then (if i.val < 466 then (if i.val < 465 then 1113856 else 5308160) else (if i.val < 467 then 3211008 else 7405312)) else (if i.val < 470 then (if i.val < 469 then 3735296 else 7929600) else (if i.val < 471 then 130816 else 4325120))) else (if i.val < 476 then (if i.val < 474 then (if i.val < 473 then 1179392 else 5373696) else (if i.val < 475 then 3800832 else 7995136)) else (if i.val < 478 then (if i.val < 477 then 16 else 4194320) else (if i.val < 479 then 1048592 else 5242896))))) else (if i.val < 496 then (if i.val < 488 then (if i.val < 484 then (if i.val < 482 then (if i.val < 481 then 3145744 else 7340048) else (if i.val < 483 then 524304 else 4718608)) else (if i.val < 486 then (if i.val < 485 then 3670032 else 7864336) else (if i.val < 487 then 32784 else 4227088))) else (if i.val < 492 then (if i.val < 490 then (if i.val < 489 then 1081360 else 5275664) else (if i.val < 491 then 3178512 else 7372816)) else (if i.val < 494 then (if i.val < 493 then 557072 else 4751376) else (if i.val < 495 then 3702800 else 7897104)))) else (if i.val < 504 then (if i.val < 500 then (if i.val < 498 then (if i.val < 497 then 4112 else 4198416) else (if i.val < 499 then 1052688 else 5246992)) else (if i.val < 502 then (if i.val < 501 then 3149840 else 7344144) else (if i.val < 503 then 528400 else 4722704))) else (if i.val < 508 then (if i.val < 506 then (if i.val < 505 then 3674128 else 7868432) else (if i.val < 507 then 36880 else 4231184)) else (if i.val < 510 then (if i.val < 509 then 1085456 else 5279760) else (if i.val < 511 then 3182608 else 7376912)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 4 of `rowValue` covering candidate indices `512` to `639`. -/
def rowValueChunk4 (i : Fin 1768) : Nat := (if i.val < 576 then (if i.val < 544 then (if i.val < 528 then (if i.val < 520 then (if i.val < 516 then (if i.val < 514 then (if i.val < 513 then 561168 else 4755472) else (if i.val < 515 then 3706896 else 7901200)) else (if i.val < 518 then (if i.val < 517 then 2064 else 4196368) else (if i.val < 519 then 1050640 else 5244944))) else (if i.val < 524 then (if i.val < 522 then (if i.val < 521 then 3147792 else 7342096) else (if i.val < 523 then 526352 else 4720656)) else (if i.val < 526 then (if i.val < 525 then 3672080 else 7866384) else (if i.val < 527 then 34832 else 4229136)))) else (if i.val < 536 then (if i.val < 532 then (if i.val < 530 then (if i.val < 529 then 1083408 else 5277712) else (if i.val < 531 then 3180560 else 7374864)) else (if i.val < 534 then (if i.val < 533 then 559120 else 4753424) else (if i.val < 535 then 3704848 else 7899152))) else (if i.val < 540 then (if i.val < 538 then (if i.val < 537 then 10256 else 4204560) else (if i.val < 539 then 1058832 else 5253136)) else (if i.val < 542 then (if i.val < 541 then 3155984 else 7350288) else (if i.val < 543 then 534544 else 4728848))))) else (if i.val < 560 then (if i.val < 552 then (if i.val < 548 then (if i.val < 546 then (if i.val < 545 then 3680272 else 7874576) else (if i.val < 547 then 43024 else 4237328)) else (if i.val < 550 then (if i.val < 549 then 1091600 else 5285904) else (if i.val < 551 then 3188752 else 7383056))) else (if i.val < 556 then (if i.val < 554 then (if i.val < 553 then 567312 else 4761616) else (if i.val < 555 then 3713040 else 7907344)) else (if i.val < 558 then (if i.val < 557 then 26640 else 4220944) else (if i.val < 559 then 1075216 else 5269520)))) else (if i.val < 568 then (if i.val < 564 then (if i.val < 562 then (if i.val < 561 then 3172368 else 7366672) else (if i.val < 563 then 550928 else 4745232)) else (if i.val < 566 then (if i.val < 565 then 3696656 else 7890960) else (if i.val < 567 then 59408 else 4253712))) else (if i.val < 572 then (if i.val < 570 then (if i.val < 569 then 1107984 else 5302288) else (if i.val < 571 then 3205136 else 7399440)) else (if i.val < 574 then (if i.val < 573 then 583696 else 4778000) else (if i.val < 575 then 3729424 else 7923728)))))) else (if i.val < 608 then (if i.val < 592 then (if i.val < 584 then (if i.val < 580 then (if i.val < 578 then (if i.val < 577 then 6160 else 4200464) else (if i.val < 579 then 1054736 else 5249040)) else (if i.val < 582 then (if i.val < 581 then 3151888 else 7346192) else (if i.val < 583 then 530448 else 4724752))) else (if i.val < 588 then (if i.val < 586 then (if i.val < 585 then 3676176 else 7870480) else (if i.val < 587 then 38928 else 4233232)) else (if i.val < 590 then (if i.val < 589 then 1087504 else 5281808) else (if i.val < 591 then 3184656 else 7378960)))) else (if i.val < 600 then (if i.val < 596 then (if i.val < 594 then (if i.val < 593 then 563216 else 4757520) else (if i.val < 595 then 3708944 else 7903248)) else (if i.val < 598 then (if i.val < 597 then 14352 else 4208656) else (if i.val < 599 then 1062928 else 5257232))) else (if i.val < 604 then (if i.val < 602 then (if i.val < 601 then 3160080 else 7354384) else (if i.val < 603 then 538640 else 4732944)) else (if i.val < 606 then (if i.val < 605 then 3684368 else 7878672) else (if i.val < 607 then 47120 else 4241424))))) else (if i.val < 624 then (if i.val < 616 then (if i.val < 612 then (if i.val < 610 then (if i.val < 609 then 1095696 else 5290000) else (if i.val < 611 then 3192848 else 7387152)) else (if i.val < 614 then (if i.val < 613 then 571408 else 4765712) else (if i.val < 615 then 3717136 else 7911440))) else (if i.val < 620 then (if i.val < 618 then (if i.val < 617 then 30736 else 4225040) else (if i.val < 619 then 1079312 else 5273616)) else (if i.val < 622 then (if i.val < 621 then 3176464 else 7370768) else (if i.val < 623 then 555024 else 4749328)))) else (if i.val < 632 then (if i.val < 628 then (if i.val < 626 then (if i.val < 625 then 3700752 else 7895056) else (if i.val < 627 then 63504 else 4257808)) else (if i.val < 630 then (if i.val < 629 then 1112080 else 5306384) else (if i.val < 631 then 3209232 else 7403536))) else (if i.val < 636 then (if i.val < 634 then (if i.val < 633 then 587792 else 4782096) else (if i.val < 635 then 3733520 else 7927824)) else (if i.val < 638 then (if i.val < 637 then 129040 else 4323344) else (if i.val < 639 then 1177616 else 5371920)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 5 of `rowValue` covering candidate indices `640` to `767`. -/
def rowValueChunk5 (i : Fin 1768) : Nat := (if i.val < 704 then (if i.val < 672 then (if i.val < 656 then (if i.val < 648 then (if i.val < 644 then (if i.val < 642 then (if i.val < 641 then 653328 else 4847632) else (if i.val < 643 then 3799056 else 7993360)) else (if i.val < 646 then (if i.val < 645 then 272 else 4194576) else (if i.val < 647 then 1048848 else 5243152))) else (if i.val < 652 then (if i.val < 650 then (if i.val < 649 then 3146000 else 7340304) else (if i.val < 651 then 524560 else 4718864)) else (if i.val < 654 then (if i.val < 653 then 3670288 else 7864592) else (if i.val < 655 then 33040 else 4227344)))) else (if i.val < 664 then (if i.val < 660 then (if i.val < 658 then (if i.val < 657 then 1081616 else 5275920) else (if i.val < 659 then 3178768 else 7373072)) else (if i.val < 662 then (if i.val < 661 then 557328 else 4751632) else (if i.val < 663 then 3703056 else 7897360))) else (if i.val < 668 then (if i.val < 666 then (if i.val < 665 then 4368 else 4198672) else (if i.val < 667 then 1052944 else 5247248)) else (if i.val < 670 then (if i.val < 669 then 3150096 else 7344400) else (if i.val < 671 then 528656 else 4722960))))) else (if i.val < 688 then (if i.val < 680 then (if i.val < 676 then (if i.val < 674 then (if i.val < 673 then 3674384 else 7868688) else (if i.val < 675 then 37136 else 4231440)) else (if i.val < 678 then (if i.val < 677 then 1085712 else 5280016) else (if i.val < 679 then 3182864 else 7377168))) else (if i.val < 684 then (if i.val < 682 then (if i.val < 681 then 561424 else 4755728) else (if i.val < 683 then 3707152 else 7901456)) else (if i.val < 686 then (if i.val < 685 then 2320 else 4196624) else (if i.val < 687 then 1050896 else 5245200)))) else (if i.val < 696 then (if i.val < 692 then (if i.val < 690 then (if i.val < 689 then 3148048 else 7342352) else (if i.val < 691 then 526608 else 4720912)) else (if i.val < 694 then (if i.val < 693 then 3672336 else 7866640) else (if i.val < 695 then 35088 else 4229392))) else (if i.val < 700 then (if i.val < 698 then (if i.val < 697 then 1083664 else 5277968) else (if i.val < 699 then 3180816 else 7375120)) else (if i.val < 702 then (if i.val < 701 then 559376 else 4753680) else (if i.val < 703 then 3705104 else 7899408)))))) else (if i.val < 736 then (if i.val < 720 then (if i.val < 712 then (if i.val < 708 then (if i.val < 706 then (if i.val < 705 then 10512 else 4204816) else (if i.val < 707 then 1059088 else 5253392)) else (if i.val < 710 then (if i.val < 709 then 3156240 else 7350544) else (if i.val < 711 then 534800 else 4729104))) else (if i.val < 716 then (if i.val < 714 then (if i.val < 713 then 3680528 else 7874832) else (if i.val < 715 then 43280 else 4237584)) else (if i.val < 718 then (if i.val < 717 then 1091856 else 5286160) else (if i.val < 719 then 3189008 else 7383312)))) else (if i.val < 728 then (if i.val < 724 then (if i.val < 722 then (if i.val < 721 then 567568 else 4761872) else (if i.val < 723 then 3713296 else 7907600)) else (if i.val < 726 then (if i.val < 725 then 26896 else 4221200) else (if i.val < 727 then 1075472 else 5269776))) else (if i.val < 732 then (if i.val < 730 then (if i.val < 729 then 3172624 else 7366928) else (if i.val < 731 then 551184 else 4745488)) else (if i.val < 734 then (if i.val < 733 then 3696912 else 7891216) else (if i.val < 735 then 59664 else 4253968))))) else (if i.val < 752 then (if i.val < 744 then (if i.val < 740 then (if i.val < 738 then (if i.val < 737 then 1108240 else 5302544) else (if i.val < 739 then 3205392 else 7399696)) else (if i.val < 742 then (if i.val < 741 then 583952 else 4778256) else (if i.val < 743 then 3729680 else 7923984))) else (if i.val < 748 then (if i.val < 746 then (if i.val < 745 then 6416 else 4200720) else (if i.val < 747 then 1054992 else 5249296)) else (if i.val < 750 then (if i.val < 749 then 3152144 else 7346448) else (if i.val < 751 then 530704 else 4725008)))) else (if i.val < 760 then (if i.val < 756 then (if i.val < 754 then (if i.val < 753 then 3676432 else 7870736) else (if i.val < 755 then 39184 else 4233488)) else (if i.val < 758 then (if i.val < 757 then 1087760 else 5282064) else (if i.val < 759 then 3184912 else 7379216))) else (if i.val < 764 then (if i.val < 762 then (if i.val < 761 then 563472 else 4757776) else (if i.val < 763 then 3709200 else 7903504)) else (if i.val < 766 then (if i.val < 765 then 14608 else 4208912) else (if i.val < 767 then 1063184 else 5257488)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 6 of `rowValue` covering candidate indices `768` to `895`. -/
def rowValueChunk6 (i : Fin 1768) : Nat := (if i.val < 832 then (if i.val < 800 then (if i.val < 784 then (if i.val < 776 then (if i.val < 772 then (if i.val < 770 then (if i.val < 769 then 3160336 else 7354640) else (if i.val < 771 then 538896 else 4733200)) else (if i.val < 774 then (if i.val < 773 then 3684624 else 7878928) else (if i.val < 775 then 47376 else 4241680))) else (if i.val < 780 then (if i.val < 778 then (if i.val < 777 then 1095952 else 5290256) else (if i.val < 779 then 3193104 else 7387408)) else (if i.val < 782 then (if i.val < 781 then 571664 else 4765968) else (if i.val < 783 then 3717392 else 7911696)))) else (if i.val < 792 then (if i.val < 788 then (if i.val < 786 then (if i.val < 785 then 30992 else 4225296) else (if i.val < 787 then 1079568 else 5273872)) else (if i.val < 790 then (if i.val < 789 then 3176720 else 7371024) else (if i.val < 791 then 555280 else 4749584))) else (if i.val < 796 then (if i.val < 794 then (if i.val < 793 then 3701008 else 7895312) else (if i.val < 795 then 63760 else 4258064)) else (if i.val < 798 then (if i.val < 797 then 1112336 else 5306640) else (if i.val < 799 then 3209488 else 7403792))))) else (if i.val < 816 then (if i.val < 808 then (if i.val < 804 then (if i.val < 802 then (if i.val < 801 then 588048 else 4782352) else (if i.val < 803 then 3733776 else 7928080)) else (if i.val < 806 then (if i.val < 805 then 129296 else 4323600) else (if i.val < 807 then 1177872 else 5372176))) else (if i.val < 812 then (if i.val < 810 then (if i.val < 809 then 653584 else 4847888) else (if i.val < 811 then 3799312 else 7993616)) else (if i.val < 814 then (if i.val < 813 then 48 else 4194352) else (if i.val < 815 then 524336 else 4718640)))) else (if i.val < 824 then (if i.val < 820 then (if i.val < 818 then (if i.val < 817 then 32816 else 4227120) else (if i.val < 819 then 557104 else 4751408)) else (if i.val < 822 then (if i.val < 821 then 4144 else 4198448) else (if i.val < 823 then 528432 else 4722736))) else (if i.val < 828 then (if i.val < 826 then (if i.val < 825 then 36912 else 4231216) else (if i.val < 827 then 561200 else 4755504)) else (if i.val < 830 then (if i.val < 829 then 304 else 4194608) else (if i.val < 831 then 524592 else 4718896)))))) else (if i.val < 864 then (if i.val < 848 then (if i.val < 840 then (if i.val < 836 then (if i.val < 834 then (if i.val < 833 then 33072 else 4227376) else (if i.val < 835 then 557360 else 4751664)) else (if i.val < 838 then (if i.val < 837 then 4400 else 4198704) else (if i.val < 839 then 528688 else 4722992))) else (if i.val < 844 then (if i.val < 842 then (if i.val < 841 then 37168 else 4231472) else (if i.val < 843 then 561456 else 4755760)) else (if i.val < 846 then (if i.val < 845 then 112 else 4194416) else (if i.val < 847 then 1048688 else 5242992)))) else (if i.val < 856 then (if i.val < 852 then (if i.val < 850 then (if i.val < 849 then 3145840 else 7340144) else (if i.val < 851 then 524400 else 4718704)) else (if i.val < 854 then (if i.val < 853 then 3670128 else 7864432) else (if i.val < 855 then 32880 else 4227184))) else (if i.val < 860 then (if i.val < 858 then (if i.val < 857 then 1081456 else 5275760) else (if i.val < 859 then 3178608 else 7372912)) else (if i.val < 862 then (if i.val < 861 then 557168 else 4751472) else (if i.val < 863 then 3702896 else 7897200))))) else (if i.val < 880 then (if i.val < 872 then (if i.val < 868 then (if i.val < 866 then (if i.val < 865 then 4208 else 4198512) else (if i.val < 867 then 1052784 else 5247088)) else (if i.val < 870 then (if i.val < 869 then 3149936 else 7344240) else (if i.val < 871 then 528496 else 4722800))) else (if i.val < 876 then (if i.val < 874 then (if i.val < 873 then 3674224 else 7868528) else (if i.val < 875 then 36976 else 4231280)) else (if i.val < 878 then (if i.val < 877 then 1085552 else 5279856) else (if i.val < 879 then 3182704 else 7377008)))) else (if i.val < 888 then (if i.val < 884 then (if i.val < 882 then (if i.val < 881 then 561264 else 4755568) else (if i.val < 883 then 3706992 else 7901296)) else (if i.val < 886 then (if i.val < 885 then 4204656 else 5253232) else (if i.val < 887 then 7350384 else 4237424))) else (if i.val < 892 then (if i.val < 890 then (if i.val < 889 then 5286000 else 7383152) else (if i.val < 891 then 4221040 else 5269616)) else (if i.val < 894 then (if i.val < 893 then 7366768 else 7891056) else (if i.val < 895 then 4253808 else 5302384)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 7 of `rowValue` covering candidate indices `896` to `1023`. -/
def rowValueChunk7 (i : Fin 1768) : Nat := (if i.val < 960 then (if i.val < 928 then (if i.val < 912 then (if i.val < 904 then (if i.val < 900 then (if i.val < 898 then (if i.val < 897 then 7399536 else 7923824) else (if i.val < 899 then 4208752 else 5257328)) else (if i.val < 902 then (if i.val < 901 then 7354480 else 4241520) else (if i.val < 903 then 5290096 else 7387248))) else (if i.val < 908 then (if i.val < 906 then (if i.val < 905 then 4225136 else 5273712) else (if i.val < 907 then 7370864 else 7895152)) else (if i.val < 910 then (if i.val < 909 then 4257904 else 5306480) else (if i.val < 911 then 7403632 else 7927920)))) else (if i.val < 920 then (if i.val < 916 then (if i.val < 914 then (if i.val < 913 then 4323440 else 7993456) else (if i.val < 915 then 368 else 4194672)) else (if i.val < 918 then (if i.val < 917 then 1048944 else 5243248) else (if i.val < 919 then 3146096 else 7340400))) else (if i.val < 924 then (if i.val < 922 then (if i.val < 921 then 524656 else 4718960) else (if i.val < 923 then 3670384 else 7864688)) else (if i.val < 926 then (if i.val < 925 then 33136 else 4227440) else (if i.val < 927 then 1081712 else 5276016))))) else (if i.val < 944 then (if i.val < 936 then (if i.val < 932 then (if i.val < 930 then (if i.val < 929 then 3178864 else 7373168) else (if i.val < 931 then 557424 else 4751728)) else (if i.val < 934 then (if i.val < 933 then 3703152 else 7897456) else (if i.val < 935 then 4464 else 4198768))) else (if i.val < 940 then (if i.val < 938 then (if i.val < 937 then 1053040 else 5247344) else (if i.val < 939 then 3150192 else 7344496)) else (if i.val < 942 then (if i.val < 941 then 528752 else 4723056) else (if i.val < 943 then 3674480 else 7868784)))) else (if i.val < 952 then (if i.val < 948 then (if i.val < 946 then (if i.val < 945 then 37232 else 4231536) else (if i.val < 947 then 1085808 else 5280112)) else (if i.val < 950 then (if i.val < 949 then 3182960 else 7377264) else (if i.val < 951 then 561520 else 4755824))) else (if i.val < 956 then (if i.val < 954 then (if i.val < 953 then 3707248 else 7901552) else (if i.val < 955 then 4204912 else 5253488)) else (if i.val < 958 then (if i.val < 957 then 7350640 else 4237680) else (if i.val < 959 then 5286256 else 7383408)))))) else (if i.val < 992 then (if i.val < 976 then (if i.val < 968 then (if i.val < 964 then (if i.val < 962 then (if i.val < 961 then 4221296 else 5269872) else (if i.val < 963 then 7367024 else 7891312)) else (if i.val < 966 then (if i.val < 965 then 4254064 else 5302640) else (if i.val < 967 then 7399792 else 7924080))) else (if i.val < 972 then (if i.val < 970 then (if i.val < 969 then 4209008 else 5257584) else (if i.val < 971 then 7354736 else 4241776)) else (if i.val < 974 then (if i.val < 973 then 5290352 else 7387504) else (if i.val < 975 then 4225392 else 5273968)))) else (if i.val < 984 then (if i.val < 980 then (if i.val < 978 then (if i.val < 977 then 7371120 else 7895408) else (if i.val < 979 then 4258160 else 5306736)) else (if i.val < 982 then (if i.val < 981 then 7403888 else 7928176) else (if i.val < 983 then 4323696 else 7993712))) else (if i.val < 988 then (if i.val < 986 then (if i.val < 985 then 4205936 else 5254512) else (if i.val < 987 then 7351664 else 4238704)) else (if i.val < 990 then (if i.val < 989 then 5287280 else 7384432) else (if i.val < 991 then 4210032 else 5258608))))) else (if i.val < 1008 then (if i.val < 1000 then (if i.val < 996 then (if i.val < 994 then (if i.val < 993 then 7355760 else 4242800) else (if i.val < 995 then 5291376 else 7388528)) else (if i.val < 998 then (if i.val < 997 then 4222832 else 5271408) else (if i.val < 999 then 7368560 else 7892848))) else (if i.val < 1004 then (if i.val < 1002 then (if i.val < 1001 then 4255600 else 5304176) else (if i.val < 1003 then 7401328 else 7925616)) else (if i.val < 1006 then (if i.val < 1005 then 4226928 else 5275504) else (if i.val < 1007 then 7372656 else 7896944)))) else (if i.val < 1016 then (if i.val < 1012 then (if i.val < 1010 then (if i.val < 1009 then 4259696 else 5308272) else (if i.val < 1011 then 7405424 else 7929712)) else (if i.val < 1014 then (if i.val < 1013 then 4325232 else 7995248) else (if i.val < 1015 then 1 else 4194305))) else (if i.val < 1020 then (if i.val < 1018 then (if i.val < 1017 then 1048577 else 5242881) else (if i.val < 1019 then 3145729 else 7340033)) else (if i.val < 1022 then (if i.val < 1021 then 524289 else 4718593) else (if i.val < 1023 then 3670017 else 7864321)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 8 of `rowValue` covering candidate indices `1024` to `1151`. -/
def rowValueChunk8 (i : Fin 1768) : Nat := (if i.val < 1088 then (if i.val < 1056 then (if i.val < 1040 then (if i.val < 1032 then (if i.val < 1028 then (if i.val < 1026 then (if i.val < 1025 then 32769 else 4227073) else (if i.val < 1027 then 1081345 else 5275649)) else (if i.val < 1030 then (if i.val < 1029 then 3178497 else 7372801) else (if i.val < 1031 then 557057 else 4751361))) else (if i.val < 1036 then (if i.val < 1034 then (if i.val < 1033 then 3702785 else 7897089) else (if i.val < 1035 then 4097 else 4198401)) else (if i.val < 1038 then (if i.val < 1037 then 1052673 else 5246977) else (if i.val < 1039 then 3149825 else 7344129)))) else (if i.val < 1048 then (if i.val < 1044 then (if i.val < 1042 then (if i.val < 1041 then 528385 else 4722689) else (if i.val < 1043 then 3674113 else 7868417)) else (if i.val < 1046 then (if i.val < 1045 then 36865 else 4231169) else (if i.val < 1047 then 1085441 else 5279745))) else (if i.val < 1052 then (if i.val < 1050 then (if i.val < 1049 then 3182593 else 7376897) else (if i.val < 1051 then 561153 else 4755457)) else (if i.val < 1054 then (if i.val < 1053 then 3706881 else 7901185) else (if i.val < 1055 then 2049 else 4196353))))) else (if i.val < 1072 then (if i.val < 1064 then (if i.val < 1060 then (if i.val < 1058 then (if i.val < 1057 then 1050625 else 5244929) else (if i.val < 1059 then 3147777 else 7342081)) else (if i.val < 1062 then (if i.val < 1061 then 526337 else 4720641) else (if i.val < 1063 then 3672065 else 7866369))) else (if i.val < 1068 then (if i.val < 1066 then (if i.val < 1065 then 34817 else 4229121) else (if i.val < 1067 then 1083393 else 5277697)) else (if i.val < 1070 then (if i.val < 1069 then 3180545 else 7374849) else (if i.val < 1071 then 559105 else 4753409)))) else (if i.val < 1080 then (if i.val < 1076 then (if i.val < 1074 then (if i.val < 1073 then 3704833 else 7899137) else (if i.val < 1075 then 10241 else 4204545)) else (if i.val < 1078 then (if i.val < 1077 then 1058817 else 5253121) else (if i.val < 1079 then 3155969 else 7350273))) else (if i.val < 1084 then (if i.val < 1082 then (if i.val < 1081 then 534529 else 4728833) else (if i.val < 1083 then 3680257 else 7874561)) else (if i.val < 1086 then (if i.val < 1085 then 43009 else 4237313) else (if i.val < 1087 then 1091585 else 5285889)))))) else (if i.val < 1120 then (if i.val < 1104 then (if i.val < 1096 then (if i.val < 1092 then (if i.val < 1090 then (if i.val < 1089 then 3188737 else 7383041) else (if i.val < 1091 then 567297 else 4761601)) else (if i.val < 1094 then (if i.val < 1093 then 3713025 else 7907329) else (if i.val < 1095 then 26625 else 4220929))) else (if i.val < 1100 then (if i.val < 1098 then (if i.val < 1097 then 1075201 else 5269505) else (if i.val < 1099 then 3172353 else 7366657)) else (if i.val < 1102 then (if i.val < 1101 then 550913 else 4745217) else (if i.val < 1103 then 3696641 else 7890945)))) else (if i.val < 1112 then (if i.val < 1108 then (if i.val < 1106 then (if i.val < 1105 then 59393 else 4253697) else (if i.val < 1107 then 1107969 else 5302273)) else (if i.val < 1110 then (if i.val < 1109 then 3205121 else 7399425) else (if i.val < 1111 then 583681 else 4777985))) else (if i.val < 1116 then (if i.val < 1114 then (if i.val < 1113 then 3729409 else 7923713) else (if i.val < 1115 then 6145 else 4200449)) else (if i.val < 1118 then (if i.val < 1117 then 1054721 else 5249025) else (if i.val < 1119 then 3151873 else 7346177))))) else (if i.val < 1136 then (if i.val < 1128 then (if i.val < 1124 then (if i.val < 1122 then (if i.val < 1121 then 530433 else 4724737) else (if i.val < 1123 then 3676161 else 7870465)) else (if i.val < 1126 then (if i.val < 1125 then 38913 else 4233217) else (if i.val < 1127 then 1087489 else 5281793))) else (if i.val < 1132 then (if i.val < 1130 then (if i.val < 1129 then 3184641 else 7378945) else (if i.val < 1131 then 563201 else 4757505)) else (if i.val < 1134 then (if i.val < 1133 then 3708929 else 7903233) else (if i.val < 1135 then 14337 else 4208641)))) else (if i.val < 1144 then (if i.val < 1140 then (if i.val < 1138 then (if i.val < 1137 then 1062913 else 5257217) else (if i.val < 1139 then 3160065 else 7354369)) else (if i.val < 1142 then (if i.val < 1141 then 538625 else 4732929) else (if i.val < 1143 then 3684353 else 7878657))) else (if i.val < 1148 then (if i.val < 1146 then (if i.val < 1145 then 47105 else 4241409) else (if i.val < 1147 then 1095681 else 5289985)) else (if i.val < 1150 then (if i.val < 1149 then 3192833 else 7387137) else (if i.val < 1151 then 571393 else 4765697)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 9 of `rowValue` covering candidate indices `1152` to `1279`. -/
def rowValueChunk9 (i : Fin 1768) : Nat := (if i.val < 1216 then (if i.val < 1184 then (if i.val < 1168 then (if i.val < 1160 then (if i.val < 1156 then (if i.val < 1154 then (if i.val < 1153 then 3717121 else 7911425) else (if i.val < 1155 then 30721 else 4225025)) else (if i.val < 1158 then (if i.val < 1157 then 1079297 else 5273601) else (if i.val < 1159 then 3176449 else 7370753))) else (if i.val < 1164 then (if i.val < 1162 then (if i.val < 1161 then 555009 else 4749313) else (if i.val < 1163 then 3700737 else 7895041)) else (if i.val < 1166 then (if i.val < 1165 then 63489 else 4257793) else (if i.val < 1167 then 1112065 else 5306369)))) else (if i.val < 1176 then (if i.val < 1172 then (if i.val < 1170 then (if i.val < 1169 then 3209217 else 7403521) else (if i.val < 1171 then 587777 else 4782081)) else (if i.val < 1174 then (if i.val < 1173 then 3733505 else 7927809) else (if i.val < 1175 then 129025 else 4323329))) else (if i.val < 1180 then (if i.val < 1178 then (if i.val < 1177 then 1177601 else 5371905) else (if i.val < 1179 then 653313 else 4847617)) else (if i.val < 1182 then (if i.val < 1181 then 3799041 else 7993345) else (if i.val < 1183 then 1076865 else 5271169))))) else (if i.val < 1200 then (if i.val < 1192 then (if i.val < 1188 then (if i.val < 1186 then (if i.val < 1185 then 3698305 else 7892609) else (if i.val < 1187 then 1109633 else 5303937)) else (if i.val < 1190 then (if i.val < 1189 then 3731073 else 7925377) else (if i.val < 1191 then 1080961 else 5275265))) else (if i.val < 1196 then (if i.val < 1194 then (if i.val < 1193 then 3702401 else 7896705) else (if i.val < 1195 then 1113729 else 5308033)) else (if i.val < 1198 then (if i.val < 1197 then 3735169 else 7929473) else (if i.val < 1199 then 1179265 else 5373569)))) else (if i.val < 1208 then (if i.val < 1204 then (if i.val < 1202 then (if i.val < 1201 then 3800705 else 7995009) else (if i.val < 1203 then 1077121 else 5271425)) else (if i.val < 1206 then (if i.val < 1205 then 3698561 else 7892865) else (if i.val < 1207 then 1109889 else 5304193))) else (if i.val < 1212 then (if i.val < 1210 then (if i.val < 1209 then 3731329 else 7925633) else (if i.val < 1211 then 1081217 else 5275521)) else (if i.val < 1214 then (if i.val < 1213 then 3702657 else 7896961) else (if i.val < 1215 then 1113985 else 5308289)))))) else (if i.val < 1248 then (if i.val < 1232 then (if i.val < 1224 then (if i.val < 1220 then (if i.val < 1218 then (if i.val < 1217 then 3735425 else 7929729) else (if i.val < 1219 then 1179521 else 5373825)) else (if i.val < 1222 then (if i.val < 1221 then 3800961 else 7995265) else (if i.val < 1223 then 17 else 4194321))) else (if i.val < 1228 then (if i.val < 1226 then (if i.val < 1225 then 1048593 else 5242897) else (if i.val < 1227 then 3145745 else 7340049)) else (if i.val < 1230 then (if i.val < 1229 then 524305 else 4718609) else (if i.val < 1231 then 3670033 else 7864337)))) else (if i.val < 1240 then (if i.val < 1236 then (if i.val < 1234 then (if i.val < 1233 then 32785 else 4227089) else (if i.val < 1235 then 1081361 else 5275665)) else (if i.val < 1238 then (if i.val < 1237 then 3178513 else 7372817) else (if i.val < 1239 then 557073 else 4751377))) else (if i.val < 1244 then (if i.val < 1242 then (if i.val < 1241 then 3702801 else 7897105) else (if i.val < 1243 then 4113 else 4198417)) else (if i.val < 1246 then (if i.val < 1245 then 1052689 else 5246993) else (if i.val < 1247 then 3149841 else 7344145))))) else (if i.val < 1264 then (if i.val < 1256 then (if i.val < 1252 then (if i.val < 1250 then (if i.val < 1249 then 528401 else 4722705) else (if i.val < 1251 then 3674129 else 7868433)) else (if i.val < 1254 then (if i.val < 1253 then 36881 else 4231185) else (if i.val < 1255 then 1085457 else 5279761))) else (if i.val < 1260 then (if i.val < 1258 then (if i.val < 1257 then 3182609 else 7376913) else (if i.val < 1259 then 561169 else 4755473)) else (if i.val < 1262 then (if i.val < 1261 then 3706897 else 7901201) else (if i.val < 1263 then 2065 else 4196369)))) else (if i.val < 1272 then (if i.val < 1268 then (if i.val < 1266 then (if i.val < 1265 then 1050641 else 5244945) else (if i.val < 1267 then 3147793 else 7342097)) else (if i.val < 1270 then (if i.val < 1269 then 526353 else 4720657) else (if i.val < 1271 then 3672081 else 7866385))) else (if i.val < 1276 then (if i.val < 1274 then (if i.val < 1273 then 34833 else 4229137) else (if i.val < 1275 then 1083409 else 5277713)) else (if i.val < 1278 then (if i.val < 1277 then 3180561 else 7374865) else (if i.val < 1279 then 559121 else 4753425)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 10 of `rowValue` covering candidate indices `1280` to `1407`. -/
def rowValueChunk10 (i : Fin 1768) : Nat := (if i.val < 1344 then (if i.val < 1312 then (if i.val < 1296 then (if i.val < 1288 then (if i.val < 1284 then (if i.val < 1282 then (if i.val < 1281 then 3704849 else 7899153) else (if i.val < 1283 then 10257 else 4204561)) else (if i.val < 1286 then (if i.val < 1285 then 1058833 else 5253137) else (if i.val < 1287 then 3155985 else 7350289))) else (if i.val < 1292 then (if i.val < 1290 then (if i.val < 1289 then 534545 else 4728849) else (if i.val < 1291 then 3680273 else 7874577)) else (if i.val < 1294 then (if i.val < 1293 then 43025 else 4237329) else (if i.val < 1295 then 1091601 else 5285905)))) else (if i.val < 1304 then (if i.val < 1300 then (if i.val < 1298 then (if i.val < 1297 then 3188753 else 7383057) else (if i.val < 1299 then 567313 else 4761617)) else (if i.val < 1302 then (if i.val < 1301 then 3713041 else 7907345) else (if i.val < 1303 then 26641 else 4220945))) else (if i.val < 1308 then (if i.val < 1306 then (if i.val < 1305 then 1075217 else 5269521) else (if i.val < 1307 then 3172369 else 7366673)) else (if i.val < 1310 then (if i.val < 1309 then 550929 else 4745233) else (if i.val < 1311 then 3696657 else 7890961))))) else (if i.val < 1328 then (if i.val < 1320 then (if i.val < 1316 then (if i.val < 1314 then (if i.val < 1313 then 59409 else 4253713) else (if i.val < 1315 then 1107985 else 5302289)) else (if i.val < 1318 then (if i.val < 1317 then 3205137 else 7399441) else (if i.val < 1319 then 583697 else 4778001))) else (if i.val < 1324 then (if i.val < 1322 then (if i.val < 1321 then 3729425 else 7923729) else (if i.val < 1323 then 6161 else 4200465)) else (if i.val < 1326 then (if i.val < 1325 then 1054737 else 5249041) else (if i.val < 1327 then 3151889 else 7346193)))) else (if i.val < 1336 then (if i.val < 1332 then (if i.val < 1330 then (if i.val < 1329 then 530449 else 4724753) else (if i.val < 1331 then 3676177 else 7870481)) else (if i.val < 1334 then (if i.val < 1333 then 38929 else 4233233) else (if i.val < 1335 then 1087505 else 5281809))) else (if i.val < 1340 then (if i.val < 1338 then (if i.val < 1337 then 3184657 else 7378961) else (if i.val < 1339 then 563217 else 4757521)) else (if i.val < 1342 then (if i.val < 1341 then 3708945 else 7903249) else (if i.val < 1343 then 14353 else 4208657)))))) else (if i.val < 1376 then (if i.val < 1360 then (if i.val < 1352 then (if i.val < 1348 then (if i.val < 1346 then (if i.val < 1345 then 1062929 else 5257233) else (if i.val < 1347 then 3160081 else 7354385)) else (if i.val < 1350 then (if i.val < 1349 then 538641 else 4732945) else (if i.val < 1351 then 3684369 else 7878673))) else (if i.val < 1356 then (if i.val < 1354 then (if i.val < 1353 then 47121 else 4241425) else (if i.val < 1355 then 1095697 else 5290001)) else (if i.val < 1358 then (if i.val < 1357 then 3192849 else 7387153) else (if i.val < 1359 then 571409 else 4765713)))) else (if i.val < 1368 then (if i.val < 1364 then (if i.val < 1362 then (if i.val < 1361 then 3717137 else 7911441) else (if i.val < 1363 then 30737 else 4225041)) else (if i.val < 1366 then (if i.val < 1365 then 1079313 else 5273617) else (if i.val < 1367 then 3176465 else 7370769))) else (if i.val < 1372 then (if i.val < 1370 then (if i.val < 1369 then 555025 else 4749329) else (if i.val < 1371 then 3700753 else 7895057)) else (if i.val < 1374 then (if i.val < 1373 then 63505 else 4257809) else (if i.val < 1375 then 1112081 else 5306385))))) else (if i.val < 1392 then (if i.val < 1384 then (if i.val < 1380 then (if i.val < 1378 then (if i.val < 1377 then 3209233 else 7403537) else (if i.val < 1379 then 587793 else 4782097)) else (if i.val < 1382 then (if i.val < 1381 then 3733521 else 7927825) else (if i.val < 1383 then 129041 else 4323345))) else (if i.val < 1388 then (if i.val < 1386 then (if i.val < 1385 then 653329 else 4847633) else (if i.val < 1387 then 3799057 else 7993361)) else (if i.val < 1390 then (if i.val < 1389 then 49 else 4194353) else (if i.val < 1391 then 524337 else 4718641)))) else (if i.val < 1400 then (if i.val < 1396 then (if i.val < 1394 then (if i.val < 1393 then 32817 else 4227121) else (if i.val < 1395 then 557105 else 4751409)) else (if i.val < 1398 then (if i.val < 1397 then 4145 else 4198449) else (if i.val < 1399 then 528433 else 4722737))) else (if i.val < 1404 then (if i.val < 1402 then (if i.val < 1401 then 36913 else 4231217) else (if i.val < 1403 then 561201 else 4755505)) else (if i.val < 1406 then (if i.val < 1405 then 113 else 4194417) else (if i.val < 1407 then 1048689 else 5242993)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 11 of `rowValue` covering candidate indices `1408` to `1535`. -/
def rowValueChunk11 (i : Fin 1768) : Nat := (if i.val < 1472 then (if i.val < 1440 then (if i.val < 1424 then (if i.val < 1416 then (if i.val < 1412 then (if i.val < 1410 then (if i.val < 1409 then 3145841 else 7340145) else (if i.val < 1411 then 524401 else 4718705)) else (if i.val < 1414 then (if i.val < 1413 then 3670129 else 7864433) else (if i.val < 1415 then 32881 else 4227185))) else (if i.val < 1420 then (if i.val < 1418 then (if i.val < 1417 then 1081457 else 5275761) else (if i.val < 1419 then 3178609 else 7372913)) else (if i.val < 1422 then (if i.val < 1421 then 557169 else 4751473) else (if i.val < 1423 then 3702897 else 7897201)))) else (if i.val < 1432 then (if i.val < 1428 then (if i.val < 1426 then (if i.val < 1425 then 4209 else 4198513) else (if i.val < 1427 then 1052785 else 5247089)) else (if i.val < 1430 then (if i.val < 1429 then 3149937 else 7344241) else (if i.val < 1431 then 528497 else 4722801))) else (if i.val < 1436 then (if i.val < 1434 then (if i.val < 1433 then 3674225 else 7868529) else (if i.val < 1435 then 36977 else 4231281)) else (if i.val < 1438 then (if i.val < 1437 then 1085553 else 5279857) else (if i.val < 1439 then 3182705 else 7377009))))) else (if i.val < 1456 then (if i.val < 1448 then (if i.val < 1444 then (if i.val < 1442 then (if i.val < 1441 then 561265 else 4755569) else (if i.val < 1443 then 3706993 else 7901297)) else (if i.val < 1446 then (if i.val < 1445 then 4204657 else 5253233) else (if i.val < 1447 then 7350385 else 4237425))) else (if i.val < 1452 then (if i.val < 1450 then (if i.val < 1449 then 5286001 else 7383153) else (if i.val < 1451 then 4221041 else 5269617)) else (if i.val < 1454 then (if i.val < 1453 then 7366769 else 7891057) else (if i.val < 1455 then 4253809 else 5302385)))) else (if i.val < 1464 then (if i.val < 1460 then (if i.val < 1458 then (if i.val < 1457 then 7399537 else 7923825) else (if i.val < 1459 then 4208753 else 5257329)) else (if i.val < 1462 then (if i.val < 1461 then 7354481 else 4241521) else (if i.val < 1463 then 5290097 else 7387249))) else (if i.val < 1468 then (if i.val < 1466 then (if i.val < 1465 then 4225137 else 5273713) else (if i.val < 1467 then 7370865 else 7895153)) else (if i.val < 1470 then (if i.val < 1469 then 4257905 else 5306481) else (if i.val < 1471 then 7403633 else 7927921)))))) else (if i.val < 1504 then (if i.val < 1488 then (if i.val < 1480 then (if i.val < 1476 then (if i.val < 1474 then (if i.val < 1473 then 5271537 else 7892977) else (if i.val < 1475 then 5304305 else 7925745)) else (if i.val < 1478 then (if i.val < 1477 then 5275633 else 7897073) else (if i.val < 1479 then 5308401 else 7929841))) else (if i.val < 1484 then (if i.val < 1482 then (if i.val < 1481 then 8257521 else 19) else (if i.val < 1483 then 4194323 else 1048595)) else (if i.val < 1486 then (if i.val < 1485 then 5242899 else 3145747) else (if i.val < 1487 then 7340051 else 524307)))) else (if i.val < 1496 then (if i.val < 1492 then (if i.val < 1490 then (if i.val < 1489 then 4718611 else 3670035) else (if i.val < 1491 then 7864339 else 32787)) else (if i.val < 1494 then (if i.val < 1493 then 4227091 else 1081363) else (if i.val < 1495 then 5275667 else 3178515))) else (if i.val < 1500 then (if i.val < 1498 then (if i.val < 1497 then 7372819 else 557075) else (if i.val < 1499 then 4751379 else 3702803)) else (if i.val < 1502 then (if i.val < 1501 then 7897107 else 4115) else (if i.val < 1503 then 4198419 else 1052691))))) else (if i.val < 1520 then (if i.val < 1512 then (if i.val < 1508 then (if i.val < 1506 then (if i.val < 1505 then 5246995 else 3149843) else (if i.val < 1507 then 7344147 else 528403)) else (if i.val < 1510 then (if i.val < 1509 then 4722707 else 3674131) else (if i.val < 1511 then 7868435 else 36883))) else (if i.val < 1516 then (if i.val < 1514 then (if i.val < 1513 then 4231187 else 1085459) else (if i.val < 1515 then 5279763 else 3182611)) else (if i.val < 1518 then (if i.val < 1517 then 7376915 else 561171) else (if i.val < 1519 then 4755475 else 3706899)))) else (if i.val < 1528 then (if i.val < 1524 then (if i.val < 1522 then (if i.val < 1521 then 7901203 else 2067) else (if i.val < 1523 then 4196371 else 1050643)) else (if i.val < 1526 then (if i.val < 1525 then 5244947 else 3147795) else (if i.val < 1527 then 7342099 else 526355))) else (if i.val < 1532 then (if i.val < 1530 then (if i.val < 1529 then 4720659 else 3672083) else (if i.val < 1531 then 7866387 else 34835)) else (if i.val < 1534 then (if i.val < 1533 then 4229139 else 1083411) else (if i.val < 1535 then 5277715 else 3180563)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 12 of `rowValue` covering candidate indices `1536` to `1663`. -/
def rowValueChunk12 (i : Fin 1768) : Nat := (if i.val < 1600 then (if i.val < 1568 then (if i.val < 1552 then (if i.val < 1544 then (if i.val < 1540 then (if i.val < 1538 then (if i.val < 1537 then 7374867 else 559123) else (if i.val < 1539 then 4753427 else 3704851)) else (if i.val < 1542 then (if i.val < 1541 then 7899155 else 10259) else (if i.val < 1543 then 4204563 else 1058835))) else (if i.val < 1548 then (if i.val < 1546 then (if i.val < 1545 then 5253139 else 3155987) else (if i.val < 1547 then 7350291 else 534547)) else (if i.val < 1550 then (if i.val < 1549 then 4728851 else 3680275) else (if i.val < 1551 then 7874579 else 43027)))) else (if i.val < 1560 then (if i.val < 1556 then (if i.val < 1554 then (if i.val < 1553 then 4237331 else 1091603) else (if i.val < 1555 then 5285907 else 3188755)) else (if i.val < 1558 then (if i.val < 1557 then 7383059 else 567315) else (if i.val < 1559 then 4761619 else 3713043))) else (if i.val < 1564 then (if i.val < 1562 then (if i.val < 1561 then 7907347 else 26643) else (if i.val < 1563 then 4220947 else 1075219)) else (if i.val < 1566 then (if i.val < 1565 then 5269523 else 3172371) else (if i.val < 1567 then 7366675 else 550931))))) else (if i.val < 1584 then (if i.val < 1576 then (if i.val < 1572 then (if i.val < 1570 then (if i.val < 1569 then 4745235 else 3696659) else (if i.val < 1571 then 7890963 else 59411)) else (if i.val < 1574 then (if i.val < 1573 then 4253715 else 1107987) else (if i.val < 1575 then 5302291 else 3205139))) else (if i.val < 1580 then (if i.val < 1578 then (if i.val < 1577 then 7399443 else 583699) else (if i.val < 1579 then 4778003 else 3729427)) else (if i.val < 1582 then (if i.val < 1581 then 7923731 else 6163) else (if i.val < 1583 then 4200467 else 1054739)))) else (if i.val < 1592 then (if i.val < 1588 then (if i.val < 1586 then (if i.val < 1585 then 5249043 else 3151891) else (if i.val < 1587 then 7346195 else 530451)) else (if i.val < 1590 then (if i.val < 1589 then 4724755 else 3676179) else (if i.val < 1591 then 7870483 else 38931))) else (if i.val < 1596 then (if i.val < 1594 then (if i.val < 1593 then 4233235 else 1087507) else (if i.val < 1595 then 5281811 else 3184659)) else (if i.val < 1598 then (if i.val < 1597 then 7378963 else 563219) else (if i.val < 1599 then 4757523 else 3708947)))))) else (if i.val < 1632 then (if i.val < 1616 then (if i.val < 1608 then (if i.val < 1604 then (if i.val < 1602 then (if i.val < 1601 then 7903251 else 14355) else (if i.val < 1603 then 4208659 else 1062931)) else (if i.val < 1606 then (if i.val < 1605 then 5257235 else 3160083) else (if i.val < 1607 then 7354387 else 538643))) else (if i.val < 1612 then (if i.val < 1610 then (if i.val < 1609 then 4732947 else 3684371) else (if i.val < 1611 then 7878675 else 47123)) else (if i.val < 1614 then (if i.val < 1613 then 4241427 else 1095699) else (if i.val < 1615 then 5290003 else 3192851)))) else (if i.val < 1624 then (if i.val < 1620 then (if i.val < 1618 then (if i.val < 1617 then 7387155 else 571411) else (if i.val < 1619 then 4765715 else 3717139)) else (if i.val < 1622 then (if i.val < 1621 then 7911443 else 30739) else (if i.val < 1623 then 4225043 else 1079315))) else (if i.val < 1628 then (if i.val < 1626 then (if i.val < 1625 then 5273619 else 3176467) else (if i.val < 1627 then 7370771 else 555027)) else (if i.val < 1630 then (if i.val < 1629 then 4749331 else 3700755) else (if i.val < 1631 then 7895059 else 63507))))) else (if i.val < 1648 then (if i.val < 1640 then (if i.val < 1636 then (if i.val < 1634 then (if i.val < 1633 then 4257811 else 1112083) else (if i.val < 1635 then 5306387 else 3209235)) else (if i.val < 1638 then (if i.val < 1637 then 7403539 else 587795) else (if i.val < 1639 then 4782099 else 3733523))) else (if i.val < 1644 then (if i.val < 1642 then (if i.val < 1641 then 7927827 else 129043) else (if i.val < 1643 then 4323347 else 653331)) else (if i.val < 1646 then (if i.val < 1645 then 3799059 else 51) else (if i.val < 1647 then 4194355 else 524339)))) else (if i.val < 1656 then (if i.val < 1652 then (if i.val < 1650 then (if i.val < 1649 then 4718643 else 32819) else (if i.val < 1651 then 4227123 else 557107)) else (if i.val < 1654 then (if i.val < 1653 then 4751411 else 4147) else (if i.val < 1655 then 4198451 else 528435))) else (if i.val < 1660 then (if i.val < 1658 then (if i.val < 1657 then 4722739 else 36915) else (if i.val < 1659 then 4231219 else 561203)) else (if i.val < 1662 then (if i.val < 1661 then 4755507 else 115) else (if i.val < 1663 then 4194419 else 1048691)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 13 of `rowValue` covering candidate indices `1664` to `1767`. -/
def rowValueChunk13 (i : Fin 1768) : Nat := (if i.val < 1716 then (if i.val < 1690 then (if i.val < 1677 then (if i.val < 1670 then (if i.val < 1667 then (if i.val < 1665 then 5242995 else (if i.val < 1666 then 3145843 else 7340147)) else (if i.val < 1668 then 524403 else (if i.val < 1669 then 4718707 else 3670131))) else (if i.val < 1673 then (if i.val < 1671 then 7864435 else (if i.val < 1672 then 32883 else 4227187)) else (if i.val < 1675 then (if i.val < 1674 then 1081459 else 5275763) else (if i.val < 1676 then 3178611 else 7372915)))) else (if i.val < 1683 then (if i.val < 1680 then (if i.val < 1678 then 557171 else (if i.val < 1679 then 4751475 else 3702899)) else (if i.val < 1681 then 7897203 else (if i.val < 1682 then 4211 else 4198515))) else (if i.val < 1686 then (if i.val < 1684 then 1052787 else (if i.val < 1685 then 5247091 else 3149939)) else (if i.val < 1688 then (if i.val < 1687 then 7344243 else 528499) else (if i.val < 1689 then 4722803 else 3674227))))) else (if i.val < 1703 then (if i.val < 1696 then (if i.val < 1693 then (if i.val < 1691 then 7868531 else (if i.val < 1692 then 36979 else 4231283)) else (if i.val < 1694 then 1085555 else (if i.val < 1695 then 5279859 else 3182707))) else (if i.val < 1699 then (if i.val < 1697 then 7377011 else (if i.val < 1698 then 561267 else 4755571)) else (if i.val < 1701 then (if i.val < 1700 then 3706995 else 7901299) else (if i.val < 1702 then 4204659 else 5253235)))) else (if i.val < 1709 then (if i.val < 1706 then (if i.val < 1704 then 7350387 else (if i.val < 1705 then 4221043 else 5269619)) else (if i.val < 1707 then 7366771 else (if i.val < 1708 then 7891059 else 4208755))) else (if i.val < 1712 then (if i.val < 1710 then 5257331 else (if i.val < 1711 then 7354483 else 4225139)) else (if i.val < 1714 then (if i.val < 1713 then 5273715 else 7370867) else (if i.val < 1715 then 7895155 else 32823)))))) else (if i.val < 1742 then (if i.val < 1729 then (if i.val < 1722 then (if i.val < 1719 then (if i.val < 1717 then 4227127 else (if i.val < 1718 then 557111 else 4751415)) else (if i.val < 1720 then 36919 else (if i.val < 1721 then 4231223 else 561207))) else (if i.val < 1725 then (if i.val < 1723 then 4755511 else (if i.val < 1724 then 32887 else 4227191)) else (if i.val < 1727 then (if i.val < 1726 then 557175 else 4751479) else (if i.val < 1728 then 36983 else 4231287)))) else (if i.val < 1735 then (if i.val < 1732 then (if i.val < 1730 then 561271 else (if i.val < 1731 then 4755575 else 32895)) else (if i.val < 1733 then 4227199 else (if i.val < 1734 then 1081471 else 5275775))) else (if i.val < 1738 then (if i.val < 1736 then 3178623 else (if i.val < 1737 then 7372927 else 557183)) else (if i.val < 1740 then (if i.val < 1739 then 4751487 else 3702911) else (if i.val < 1741 then 7897215 else 163967))))) else (if i.val < 1755 then (if i.val < 1748 then (if i.val < 1745 then (if i.val < 1743 then 4358271 else (if i.val < 1744 then 1212543 else 5406847)) else (if i.val < 1746 then 3309695 else (if i.val < 1747 then 7503999 else 688255))) else (if i.val < 1751 then (if i.val < 1749 then 4882559 else (if i.val < 1750 then 3833983 else 8028287)) else (if i.val < 1753 then (if i.val < 1752 then 4237439 else 5286015) else (if i.val < 1754 then 7383167 else 4384895)))) else (if i.val < 1761 then (if i.val < 1758 then (if i.val < 1756 then 5433471 else (if i.val < 1757 then 7530623 else 8054911)) else (if i.val < 1759 then 4241535 else (if i.val < 1760 then 5290111 else 7387263))) else (if i.val < 1764 then (if i.val < 1762 then 4388991 else (if i.val < 1763 then 5437567 else 7534719)) else (if i.val < 1766 then (if i.val < 1765 then 8059007 else 5435391) else (if i.val < 1767 then 8056831 else 8388607)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The natural-number encoding of each candidate, with the first coordinate as bit zero. -/
def rowValue (i : Fin 1768) : Nat := (if i.val < 896 then (if i.val < 384 then (if i.val < 128 then rowValueChunk0 i else (if i.val < 256 then rowValueChunk1 i else rowValueChunk2 i)) else (if i.val < 640 then (if i.val < 512 then rowValueChunk3 i else rowValueChunk4 i) else (if i.val < 768 then rowValueChunk5 i else rowValueChunk6 i))) else (if i.val < 1280 then (if i.val < 1024 then rowValueChunk7 i else (if i.val < 1152 then rowValueChunk8 i else rowValueChunk9 i)) else (if i.val < 1536 then (if i.val < 1408 then rowValueChunk10 i else rowValueChunk11 i) else (if i.val < 1664 then rowValueChunk12 i else rowValueChunk13 i))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The finite table of candidate assignments to the projected study coordinates. -/
def candidates (i : Fin 1768) (j : Fin 23) : Bool := (rowValue i).testBit j.val
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The inclusion of the ordered study coordinates into the full Boolean theory. -/
def projection (i : Fin 23) : Fin 183 := (if i.val < 11 then (if i.val < 5 then (if i.val < 2 then (if i.val < 1 then ⟨157, of_decide_eq_true rfl⟩ else ⟨159, of_decide_eq_true rfl⟩) else (if i.val < 3 then ⟨98, of_decide_eq_true rfl⟩ else (if i.val < 4 then ⟨160, of_decide_eq_true rfl⟩ else ⟨56, of_decide_eq_true rfl⟩))) else (if i.val < 8 then (if i.val < 6 then ⟨178, of_decide_eq_true rfl⟩ else (if i.val < 7 then ⟨149, of_decide_eq_true rfl⟩ else ⟨4, of_decide_eq_true rfl⟩)) else (if i.val < 9 then ⟨136, of_decide_eq_true rfl⟩ else (if i.val < 10 then ⟨11, of_decide_eq_true rfl⟩ else ⟨16, of_decide_eq_true rfl⟩)))) else (if i.val < 17 then (if i.val < 14 then (if i.val < 12 then ⟨38, of_decide_eq_true rfl⟩ else (if i.val < 13 then ⟨28, of_decide_eq_true rfl⟩ else ⟨103, of_decide_eq_true rfl⟩)) else (if i.val < 15 then ⟨26, of_decide_eq_true rfl⟩ else (if i.val < 16 then ⟨25, of_decide_eq_true rfl⟩ else ⟨113, of_decide_eq_true rfl⟩))) else (if i.val < 20 then (if i.val < 18 then ⟨179, of_decide_eq_true rfl⟩ else (if i.val < 19 then ⟨71, of_decide_eq_true rfl⟩ else ⟨48, of_decide_eq_true rfl⟩)) else (if i.val < 21 then ⟨75, of_decide_eq_true rfl⟩ else (if i.val < 22 then ⟨138, of_decide_eq_true rfl⟩ else ⟨12, of_decide_eq_true rfl⟩)))))
end
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The clauses of the encoded Boolean theory, indexed in certificate order. -/
@[expose]
noncomputable def clauses (i : Fin 1145) : List (Literal 183) := (if i.val < 572 then (if i.val < 286 then (if i.val < 143 then (if i.val < 71 then (if i.val < 35 then (if i.val < 17 then (if i.val < 8 then (if i.val < 4 then (if i.val < 2 then (if i.val < 1 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)]) else (if i.val < 3 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)])) else (if i.val < 6 then (if i.val < 5 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)]) else (if i.val < 7 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 12 then (if i.val < 10 then (if i.val < 9 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)]) else (if i.val < 11 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)])) else (if i.val < 14 then (if i.val < 13 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]) else (if i.val < 15 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else (if i.val < 16 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 26 then (if i.val < 21 then (if i.val < 19 then (if i.val < 18 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)]) else (if i.val < 20 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false)])) else (if i.val < 23 then (if i.val < 22 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true), (⟨65, of_decide_eq_true rfl⟩, true)]) else (if i.val < 24 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 25 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 30 then (if i.val < 28 then (if i.val < 27 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)]) else (if i.val < 29 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)])) else (if i.val < 32 then (if i.val < 31 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)]) else (if i.val < 33 then [(⟨9, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else (if i.val < 34 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false)] else [(⟨20, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 53 then (if i.val < 44 then (if i.val < 39 then (if i.val < 37 then (if i.val < 36 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)]) else (if i.val < 38 then [(⟨159, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, false)] else [(⟨12, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, false)])) else (if i.val < 41 then (if i.val < 40 then [(⟨12, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 42 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else (if i.val < 43 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 48 then (if i.val < 46 then (if i.val < 45 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)]) else (if i.val < 47 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true), (⟨135, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)])) else (if i.val < 50 then (if i.val < 49 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true), (⟨135, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true), (⟨32, of_decide_eq_true rfl⟩, true)]) else (if i.val < 51 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 52 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 62 then (if i.val < 57 then (if i.val < 55 then (if i.val < 54 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)]) else (if i.val < 56 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)])) else (if i.val < 59 then (if i.val < 58 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]) else (if i.val < 60 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else (if i.val < 61 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 66 then (if i.val < 64 then (if i.val < 63 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨18, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)]) else (if i.val < 65 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false)] else [(⟨20, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)])) else (if i.val < 68 then (if i.val < 67 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)]) else (if i.val < 69 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else (if i.val < 70 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false)] else [(⟨23, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 107 then (if i.val < 89 then (if i.val < 80 then (if i.val < 75 then (if i.val < 73 then (if i.val < 72 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)]) else (if i.val < 74 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])) else (if i.val < 77 then (if i.val < 76 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)]) else (if i.val < 78 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 79 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 84 then (if i.val < 82 then (if i.val < 81 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)]) else (if i.val < 83 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)])) else (if i.val < 86 then (if i.val < 85 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)]) else (if i.val < 87 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else (if i.val < 88 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 98 then (if i.val < 93 then (if i.val < 91 then (if i.val < 90 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, false)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)]) else (if i.val < 92 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])) else (if i.val < 95 then (if i.val < 94 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)]) else (if i.val < 96 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else (if i.val < 97 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, false)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 102 then (if i.val < 100 then (if i.val < 99 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true), (⟨177, of_decide_eq_true rfl⟩, true)]) else (if i.val < 101 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])) else (if i.val < 104 then (if i.val < 103 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)]) else (if i.val < 105 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else (if i.val < 106 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 125 then (if i.val < 116 then (if i.val < 111 then (if i.val < 109 then (if i.val < 108 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]) else (if i.val < 110 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])) else (if i.val < 113 then (if i.val < 112 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)]) else (if i.val < 114 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else (if i.val < 115 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, false)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 120 then (if i.val < 118 then (if i.val < 117 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true), (⟨41, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, false)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, false)]) else (if i.val < 119 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)])) else (if i.val < 122 then (if i.val < 121 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)]) else (if i.val < 123 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else (if i.val < 124 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 134 then (if i.val < 129 then (if i.val < 127 then (if i.val < 126 then [(⟨32, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)]) else (if i.val < 128 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 131 then (if i.val < 130 then [(⟨32, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨33, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 132 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else (if i.val < 133 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨33, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 138 then (if i.val < 136 then (if i.val < 135 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)]) else (if i.val < 137 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)])) else (if i.val < 140 then (if i.val < 139 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)]) else (if i.val < 141 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else (if i.val < 142 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 214 then (if i.val < 178 then (if i.val < 160 then (if i.val < 151 then (if i.val < 147 then (if i.val < 145 then (if i.val < 144 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)]) else (if i.val < 146 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, false)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])) else (if i.val < 149 then (if i.val < 148 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]) else (if i.val < 150 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 155 then (if i.val < 153 then (if i.val < 152 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]) else (if i.val < 154 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])) else (if i.val < 157 then (if i.val < 156 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)]) else (if i.val < 158 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 159 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 169 then (if i.val < 164 then (if i.val < 162 then (if i.val < 161 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)]) else (if i.val < 163 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, false)])) else (if i.val < 166 then (if i.val < 165 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, false)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]) else (if i.val < 167 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else (if i.val < 168 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 173 then (if i.val < 171 then (if i.val < 170 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)]) else (if i.val < 172 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, false)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false)])) else (if i.val < 175 then (if i.val < 174 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false)]) else (if i.val < 176 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else (if i.val < 177 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 196 then (if i.val < 187 then (if i.val < 182 then (if i.val < 180 then (if i.val < 179 then [(⟨37, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨37, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)]) else (if i.val < 181 then [(⟨37, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨37, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)])) else (if i.val < 184 then (if i.val < 183 then [(⟨37, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)]) else (if i.val < 185 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else (if i.val < 186 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 191 then (if i.val < 189 then (if i.val < 188 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)]) else (if i.val < 190 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])) else (if i.val < 193 then (if i.val < 192 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)]) else (if i.val < 194 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else (if i.val < 195 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨175, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 205 then (if i.val < 200 then (if i.val < 198 then (if i.val < 197 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)]) else (if i.val < 199 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨174, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 202 then (if i.val < 201 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)]) else (if i.val < 203 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 204 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 209 then (if i.val < 207 then (if i.val < 206 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)]) else (if i.val < 208 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 211 then (if i.val < 210 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)]) else (if i.val < 212 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else (if i.val < 213 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 250 then (if i.val < 232 then (if i.val < 223 then (if i.val < 218 then (if i.val < 216 then (if i.val < 215 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true), (⟨41, of_decide_eq_true rfl⟩, false)]) else (if i.val < 217 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)])) else (if i.val < 220 then (if i.val < 219 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]) else (if i.val < 221 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else (if i.val < 222 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 227 then (if i.val < 225 then (if i.val < 224 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)]) else (if i.val < 226 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)])) else (if i.val < 229 then (if i.val < 228 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]) else (if i.val < 230 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else (if i.val < 231 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 241 then (if i.val < 236 then (if i.val < 234 then (if i.val < 233 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 235 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)])) else (if i.val < 238 then (if i.val < 237 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨54, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)]) else (if i.val < 239 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 240 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 245 then (if i.val < 243 then (if i.val < 242 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true)]) else (if i.val < 244 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, false)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)])) else (if i.val < 247 then (if i.val < 246 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, true), (⟨76, of_decide_eq_true rfl⟩, false)]) else (if i.val < 248 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true), (⟨37, of_decide_eq_true rfl⟩, true)] else (if i.val < 249 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 268 then (if i.val < 259 then (if i.val < 254 then (if i.val < 252 then (if i.val < 251 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)]) else (if i.val < 253 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)])) else (if i.val < 256 then (if i.val < 255 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)]) else (if i.val < 257 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else (if i.val < 258 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, false)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 263 then (if i.val < 261 then (if i.val < 260 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true), (⟨76, of_decide_eq_true rfl⟩, false)]) else (if i.val < 262 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)])) else (if i.val < 265 then (if i.val < 264 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)]) else (if i.val < 266 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] else (if i.val < 267 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true), (⟨72, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 277 then (if i.val < 272 then (if i.val < 270 then (if i.val < 269 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true), (⟨161, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 271 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true), (⟨167, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])) else (if i.val < 274 then (if i.val < 273 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)]) else (if i.val < 275 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else (if i.val < 276 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨58, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 281 then (if i.val < 279 then (if i.val < 278 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨58, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)]) else (if i.val < 280 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨58, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)])) else (if i.val < 283 then (if i.val < 282 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨58, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)]) else (if i.val < 284 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 285 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨58, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 429 then (if i.val < 357 then (if i.val < 321 then (if i.val < 303 then (if i.val < 294 then (if i.val < 290 then (if i.val < 288 then (if i.val < 287 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else [(⟨58, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]) else (if i.val < 289 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨58, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)])) else (if i.val < 292 then (if i.val < 291 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨58, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 293 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨58, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 298 then (if i.val < 296 then (if i.val < 295 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨58, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 297 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨58, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)])) else (if i.val < 300 then (if i.val < 299 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else [(⟨58, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)]) else (if i.val < 301 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else (if i.val < 302 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, false)] else [(⟨58, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 312 then (if i.val < 307 then (if i.val < 305 then (if i.val < 304 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨58, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)]) else (if i.val < 306 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 309 then (if i.val < 308 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)]) else (if i.val < 310 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 311 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨59, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 316 then (if i.val < 314 then (if i.val < 313 then [(⟨59, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨59, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)]) else (if i.val < 315 then [(⟨59, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨59, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)])) else (if i.val < 318 then (if i.val < 317 then [(⟨59, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] else [(⟨59, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨89, of_decide_eq_true rfl⟩, true)]) else (if i.val < 319 then [(⟨59, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true), (⟨35, of_decide_eq_true rfl⟩, true)] else (if i.val < 320 then [(⟨59, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨59, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 339 then (if i.val < 330 then (if i.val < 325 then (if i.val < 323 then (if i.val < 322 then [(⟨59, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)]) else (if i.val < 324 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨61, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)])) else (if i.val < 327 then (if i.val < 326 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true), (⟨41, of_decide_eq_true rfl⟩, true)]) else (if i.val < 328 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true)] else (if i.val < 329 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true), (⟨103, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 334 then (if i.val < 332 then (if i.val < 331 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true), (⟨28, of_decide_eq_true rfl⟩, false)]) else (if i.val < 333 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 336 then (if i.val < 335 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 337 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else (if i.val < 338 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, false)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 348 then (if i.val < 343 then (if i.val < 341 then (if i.val < 340 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)]) else (if i.val < 342 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨63, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)])) else (if i.val < 345 then (if i.val < 344 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)]) else (if i.val < 346 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else (if i.val < 347 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 352 then (if i.val < 350 then (if i.val < 349 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)]) else (if i.val < 351 then [(⟨66, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨66, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false)])) else (if i.val < 354 then (if i.val < 353 then [(⟨66, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨67, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)]) else (if i.val < 355 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 356 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 393 then (if i.val < 375 then (if i.val < 366 then (if i.val < 361 then (if i.val < 359 then (if i.val < 358 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)]) else (if i.val < 360 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)])) else (if i.val < 363 then (if i.val < 362 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)]) else (if i.val < 364 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else (if i.val < 365 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 370 then (if i.val < 368 then (if i.val < 367 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 369 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)])) else (if i.val < 372 then (if i.val < 371 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)]) else (if i.val < 373 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false)] else (if i.val < 374 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 384 then (if i.val < 379 then (if i.val < 377 then (if i.val < 376 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)]) else (if i.val < 378 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])) else (if i.val < 381 then (if i.val < 380 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)]) else (if i.val < 382 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else (if i.val < 383 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨75, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 388 then (if i.val < 386 then (if i.val < 385 then [(⟨75, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨75, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 387 then [(⟨75, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] else [(⟨158, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])) else (if i.val < 390 then (if i.val < 389 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)]) else (if i.val < 391 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else (if i.val < 392 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 411 then (if i.val < 402 then (if i.val < 397 then (if i.val < 395 then (if i.val < 394 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)]) else (if i.val < 396 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 399 then (if i.val < 398 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)]) else (if i.val < 400 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else (if i.val < 401 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 406 then (if i.val < 404 then (if i.val < 403 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)]) else (if i.val < 405 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)])) else (if i.val < 408 then (if i.val < 407 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)]) else (if i.val < 409 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else (if i.val < 410 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 420 then (if i.val < 415 then (if i.val < 413 then (if i.val < 412 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)]) else (if i.val < 414 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false)] else [(⟨160, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)])) else (if i.val < 417 then (if i.val < 416 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)]) else (if i.val < 418 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else (if i.val < 419 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 424 then (if i.val < 422 then (if i.val < 421 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)]) else (if i.val < 423 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)])) else (if i.val < 426 then (if i.val < 425 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)]) else (if i.val < 427 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 428 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 500 then (if i.val < 464 then (if i.val < 446 then (if i.val < 437 then (if i.val < 433 then (if i.val < 431 then (if i.val < 430 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)]) else (if i.val < 432 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨93, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)])) else (if i.val < 435 then (if i.val < 434 then [(⟨93, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨93, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)]) else (if i.val < 436 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] else [(⟨160, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨104, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 441 then (if i.val < 439 then (if i.val < 438 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)]) else (if i.val < 440 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)])) else (if i.val < 443 then (if i.val < 442 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]) else (if i.val < 444 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else (if i.val < 445 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 455 then (if i.val < 450 then (if i.val < 448 then (if i.val < 447 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]) else (if i.val < 449 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])) else (if i.val < 452 then (if i.val < 451 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)]) else (if i.val < 453 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 454 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 459 then (if i.val < 457 then (if i.val < 456 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)]) else (if i.val < 458 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)])) else (if i.val < 461 then (if i.val < 460 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]) else (if i.val < 462 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else (if i.val < 463 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 482 then (if i.val < 473 then (if i.val < 468 then (if i.val < 466 then (if i.val < 465 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)]) else (if i.val < 467 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)])) else (if i.val < 470 then (if i.val < 469 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)]) else (if i.val < 471 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else (if i.val < 472 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 477 then (if i.val < 475 then (if i.val < 474 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, false)]) else (if i.val < 476 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true), (⟨82, of_decide_eq_true rfl⟩, false)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)])) else (if i.val < 479 then (if i.val < 478 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, true), (⟨9, of_decide_eq_true rfl⟩, true)]) else (if i.val < 480 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else (if i.val < 481 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 491 then (if i.val < 486 then (if i.val < 484 then (if i.val < 483 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 485 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)])) else (if i.val < 488 then (if i.val < 487 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true), (⟨179, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true), (⟨179, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true)]) else (if i.val < 489 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true), (⟨179, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, false)] else (if i.val < 490 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 495 then (if i.val < 493 then (if i.val < 492 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)]) else (if i.val < 494 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨175, of_decide_eq_true rfl⟩, true)])) else (if i.val < 497 then (if i.val < 496 then [(⟨112, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)]) else (if i.val < 498 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else (if i.val < 499 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 536 then (if i.val < 518 then (if i.val < 509 then (if i.val < 504 then (if i.val < 502 then (if i.val < 501 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)]) else (if i.val < 503 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)])) else (if i.val < 506 then (if i.val < 505 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 507 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] else (if i.val < 508 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 513 then (if i.val < 511 then (if i.val < 510 then [(⟨102, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨102, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)]) else (if i.val < 512 then [(⟨102, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 515 then (if i.val < 514 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)]) else (if i.val < 516 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else (if i.val < 517 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 527 then (if i.val < 522 then (if i.val < 520 then (if i.val < 519 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]) else (if i.val < 521 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)])) else (if i.val < 524 then (if i.val < 523 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)]) else (if i.val < 525 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else (if i.val < 526 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 531 then (if i.val < 529 then (if i.val < 528 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]) else (if i.val < 530 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)])) else (if i.val < 533 then (if i.val < 532 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]) else (if i.val < 534 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else (if i.val < 535 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 554 then (if i.val < 545 then (if i.val < 540 then (if i.val < 538 then (if i.val < 537 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)]) else (if i.val < 539 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨112, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)])) else (if i.val < 542 then (if i.val < 541 then [(⟨112, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨112, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)]) else (if i.val < 543 then [(⟨112, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else (if i.val < 544 then [(⟨112, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨112, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 549 then (if i.val < 547 then (if i.val < 546 then [(⟨112, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨112, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]) else (if i.val < 548 then [(⟨112, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] else [(⟨112, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)])) else (if i.val < 551 then (if i.val < 550 then [(⟨112, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, false)]) else (if i.val < 552 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, false)] else (if i.val < 553 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 563 then (if i.val < 558 then (if i.val < 556 then (if i.val < 555 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 557 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)])) else (if i.val < 560 then (if i.val < 559 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨158, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 561 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else (if i.val < 562 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 567 then (if i.val < 565 then (if i.val < 564 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, false)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, false)]) else (if i.val < 566 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, false)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, false)])) else (if i.val < 569 then (if i.val < 568 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, false)] else [(⟨170, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 570 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else (if i.val < 571 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)])))))))))) else (if i.val < 858 then (if i.val < 715 then (if i.val < 643 then (if i.val < 607 then (if i.val < 589 then (if i.val < 580 then (if i.val < 576 then (if i.val < 574 then (if i.val < 573 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]) else (if i.val < 575 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)])) else (if i.val < 578 then (if i.val < 577 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]) else (if i.val < 579 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 584 then (if i.val < 582 then (if i.val < 581 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else [(⟨159, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true), (⟨144, of_decide_eq_true rfl⟩, true)]) else (if i.val < 583 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, true), (⟨41, of_decide_eq_true rfl⟩, true)])) else (if i.val < 586 then (if i.val < 585 then [(⟨159, of_decide_eq_true rfl⟩, true), (⟨14, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨159, of_decide_eq_true rfl⟩, true), (⟨14, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true), (⟨71, of_decide_eq_true rfl⟩, true)]) else (if i.val < 587 then [(⟨159, of_decide_eq_true rfl⟩, true), (⟨14, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true), (⟨104, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else (if i.val < 588 then [(⟨159, of_decide_eq_true rfl⟩, true), (⟨14, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true), (⟨104, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨159, of_decide_eq_true rfl⟩, true), (⟨14, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true), (⟨121, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 598 then (if i.val < 593 then (if i.val < 591 then (if i.val < 590 then [(⟨159, of_decide_eq_true rfl⟩, true), (⟨14, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true), (⟨121, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 592 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)])) else (if i.val < 595 then (if i.val < 594 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)]) else (if i.val < 596 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 597 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 602 then (if i.val < 600 then (if i.val < 599 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)]) else (if i.val < 601 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)])) else (if i.val < 604 then (if i.val < 603 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 605 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 606 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 625 then (if i.val < 616 then (if i.val < 611 then (if i.val < 609 then (if i.val < 608 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 610 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)])) else (if i.val < 613 then (if i.val < 612 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]) else (if i.val < 614 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else (if i.val < 615 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 620 then (if i.val < 618 then (if i.val < 617 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, false)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)]) else (if i.val < 619 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])) else (if i.val < 622 then (if i.val < 621 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true), (⟨169, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true), (⟨169, of_decide_eq_true rfl⟩, true)]) else (if i.val < 623 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else (if i.val < 624 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 634 then (if i.val < 629 then (if i.val < 627 then (if i.val < 626 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)]) else (if i.val < 628 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 631 then (if i.val < 630 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 632 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else (if i.val < 633 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 638 then (if i.val < 636 then (if i.val < 635 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true), (⟨76, of_decide_eq_true rfl⟩, false)] else [(⟨33, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)]) else (if i.val < 637 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, false)])) else (if i.val < 640 then (if i.val < 639 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)]) else (if i.val < 641 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else (if i.val < 642 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 679 then (if i.val < 661 then (if i.val < 652 then (if i.val < 647 then (if i.val < 645 then (if i.val < 644 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)]) else (if i.val < 646 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)])) else (if i.val < 649 then (if i.val < 648 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 650 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] else (if i.val < 651 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 656 then (if i.val < 654 then (if i.val < 653 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]) else (if i.val < 655 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)])) else (if i.val < 658 then (if i.val < 657 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]) else (if i.val < 659 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else (if i.val < 660 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 670 then (if i.val < 665 then (if i.val < 663 then (if i.val < 662 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)]) else (if i.val < 664 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)])) else (if i.val < 667 then (if i.val < 666 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]) else (if i.val < 668 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else (if i.val < 669 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 674 then (if i.val < 672 then (if i.val < 671 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, false)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, true)]) else (if i.val < 673 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)])) else (if i.val < 676 then (if i.val < 675 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]) else (if i.val < 677 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 678 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true), (⟨37, of_decide_eq_true rfl⟩, false)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true), (⟨85, of_decide_eq_true rfl⟩, false)])))))) else (if i.val < 697 then (if i.val < 688 then (if i.val < 683 then (if i.val < 681 then (if i.val < 680 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true), (⟨76, of_decide_eq_true rfl⟩, false)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, false)]) else (if i.val < 682 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, true)])) else (if i.val < 685 then (if i.val < 684 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 686 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else (if i.val < 687 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 692 then (if i.val < 690 then (if i.val < 689 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)]) else (if i.val < 691 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)])) else (if i.val < 694 then (if i.val < 693 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)]) else (if i.val < 695 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 696 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 706 then (if i.val < 701 then (if i.val < 699 then (if i.val < 698 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)]) else (if i.val < 700 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])) else (if i.val < 703 then (if i.val < 702 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 704 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else (if i.val < 705 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 710 then (if i.val < 708 then (if i.val < 707 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]) else (if i.val < 709 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)])) else (if i.val < 712 then (if i.val < 711 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨112, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)]) else (if i.val < 713 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else (if i.val < 714 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 786 then (if i.val < 750 then (if i.val < 732 then (if i.val < 723 then (if i.val < 719 then (if i.val < 717 then (if i.val < 716 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨142, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)]) else (if i.val < 718 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨142, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)])) else (if i.val < 721 then (if i.val < 720 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨89, of_decide_eq_true rfl⟩, true)]) else (if i.val < 722 then [(⟨144, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨144, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 727 then (if i.val < 725 then (if i.val < 724 then [(⟨144, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else [(⟨144, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)]) else (if i.val < 726 then [(⟨145, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨145, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 729 then (if i.val < 728 then [(⟨145, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨145, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]) else (if i.val < 730 then [(⟨145, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else (if i.val < 731 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false)] else [(⟨160, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 741 then (if i.val < 736 then (if i.val < 734 then (if i.val < 733 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false)] else [(⟨160, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false)]) else (if i.val < 735 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨145, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)])) else (if i.val < 738 then (if i.val < 737 then [(⟨145, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨145, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]) else (if i.val < 739 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else (if i.val < 740 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else [(⟨147, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 745 then (if i.val < 743 then (if i.val < 742 then [(⟨148, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨148, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)]) else (if i.val < 744 then [(⟨148, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨148, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)])) else (if i.val < 747 then (if i.val < 746 then [(⟨148, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false)] else [(⟨148, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)]) else (if i.val < 748 then [(⟨148, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, true)] else (if i.val < 749 then [(⟨148, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)] else [(⟨148, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 768 then (if i.val < 759 then (if i.val < 754 then (if i.val < 752 then (if i.val < 751 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)]) else (if i.val < 753 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)])) else (if i.val < 756 then (if i.val < 755 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨149, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)]) else (if i.val < 757 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)] else (if i.val < 758 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 763 then (if i.val < 761 then (if i.val < 760 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)]) else (if i.val < 762 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)])) else (if i.val < 765 then (if i.val < 764 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)]) else (if i.val < 766 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 767 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true), (⟨166, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨165, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 777 then (if i.val < 772 then (if i.val < 770 then (if i.val < 769 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)]) else (if i.val < 771 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)])) else (if i.val < 774 then (if i.val < 773 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)]) else (if i.val < 775 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else (if i.val < 776 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 781 then (if i.val < 779 then (if i.val < 778 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)]) else (if i.val < 780 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)])) else (if i.val < 783 then (if i.val < 782 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)]) else (if i.val < 784 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else (if i.val < 785 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 822 then (if i.val < 804 then (if i.val < 795 then (if i.val < 790 then (if i.val < 788 then (if i.val < 787 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]) else (if i.val < 789 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)])) else (if i.val < 792 then (if i.val < 791 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 793 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else (if i.val < 794 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 799 then (if i.val < 797 then (if i.val < 796 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)]) else (if i.val < 798 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)])) else (if i.val < 801 then (if i.val < 800 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)]) else (if i.val < 802 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else (if i.val < 803 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 813 then (if i.val < 808 then (if i.val < 806 then (if i.val < 805 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)]) else (if i.val < 807 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true), (⟨64, of_decide_eq_true rfl⟩, true)])) else (if i.val < 810 then (if i.val < 809 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)]) else (if i.val < 811 then [(⟨157, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 812 then [(⟨157, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)] else [(⟨157, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 817 then (if i.val < 815 then (if i.val < 814 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] else [(⟨158, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 816 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)] else [(⟨158, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)])) else (if i.val < 819 then (if i.val < 818 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨158, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)]) else (if i.val < 820 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] else (if i.val < 821 then [(⟨159, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else [(⟨159, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 840 then (if i.val < 831 then (if i.val < 826 then (if i.val < 824 then (if i.val < 823 then [(⟨159, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨159, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 825 then [(⟨159, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨159, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)])) else (if i.val < 828 then (if i.val < 827 then [(⟨159, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)] else [(⟨159, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)]) else (if i.val < 829 then [(⟨159, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 830 then [(⟨159, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, false)] else [(⟨159, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 835 then (if i.val < 833 then (if i.val < 832 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨160, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)]) else (if i.val < 834 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨160, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)])) else (if i.val < 837 then (if i.val < 836 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨160, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)]) else (if i.val < 838 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 839 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨164, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 849 then (if i.val < 844 then (if i.val < 842 then (if i.val < 841 then [(⟨164, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨164, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 843 then [(⟨164, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)] else [(⟨164, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)])) else (if i.val < 846 then (if i.val < 845 then [(⟨165, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)] else [(⟨165, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)]) else (if i.val < 847 then [(⟨165, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else (if i.val < 848 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨166, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 853 then (if i.val < 851 then (if i.val < 850 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else [(⟨166, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)]) else (if i.val < 852 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨168, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)])) else (if i.val < 855 then (if i.val < 854 then [(⟨169, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨169, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true), (⟨71, of_decide_eq_true rfl⟩, true)]) else (if i.val < 856 then [(⟨169, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else (if i.val < 857 then [(⟨169, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else [(⟨169, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 1001 then (if i.val < 929 then (if i.val < 893 then (if i.val < 875 then (if i.val < 866 then (if i.val < 862 then (if i.val < 860 then (if i.val < 859 then [(⟨169, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨169, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]) else (if i.val < 861 then [(⟨169, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨169, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])) else (if i.val < 864 then (if i.val < 863 then [(⟨169, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨169, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)]) else (if i.val < 865 then [(⟨169, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨170, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 870 then (if i.val < 868 then (if i.val < 867 then [(⟨171, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)] else [(⟨172, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)]) else (if i.val < 869 then [(⟨172, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨173, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)])) else (if i.val < 872 then (if i.val < 871 then [(⟨175, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨175, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)]) else (if i.val < 873 then [(⟨176, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else (if i.val < 874 then [(⟨176, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨158, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 884 then (if i.val < 879 then (if i.val < 877 then (if i.val < 876 then [(⟨178, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨158, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)]) else (if i.val < 878 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨158, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])) else (if i.val < 881 then (if i.val < 880 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)]) else (if i.val < 882 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 883 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 888 then (if i.val < 886 then (if i.val < 885 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 887 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else [(⟨180, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)])) else (if i.val < 890 then (if i.val < 889 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]) else (if i.val < 891 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 892 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 911 then (if i.val < 902 then (if i.val < 897 then (if i.val < 895 then (if i.val < 894 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)]) else (if i.val < 896 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, false)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false)])) else (if i.val < 899 then (if i.val < 898 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)]) else (if i.val < 900 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else (if i.val < 901 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 906 then (if i.val < 904 then (if i.val < 903 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false)]) else (if i.val < 905 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])) else (if i.val < 908 then (if i.val < 907 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 909 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)] else (if i.val < 910 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 920 then (if i.val < 915 then (if i.val < 913 then (if i.val < 912 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)]) else (if i.val < 914 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 917 then (if i.val < 916 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)]) else (if i.val < 918 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else (if i.val < 919 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 924 then (if i.val < 922 then (if i.val < 921 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 923 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)])) else (if i.val < 926 then (if i.val < 925 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]) else (if i.val < 927 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 928 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 965 then (if i.val < 947 then (if i.val < 938 then (if i.val < 933 then (if i.val < 931 then (if i.val < 930 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 932 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)])) else (if i.val < 935 then (if i.val < 934 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)]) else (if i.val < 936 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else (if i.val < 937 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 942 then (if i.val < 940 then (if i.val < 939 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 941 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)])) else (if i.val < 944 then (if i.val < 943 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)]) else (if i.val < 945 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else (if i.val < 946 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 956 then (if i.val < 951 then (if i.val < 949 then (if i.val < 948 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)]) else (if i.val < 950 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)])) else (if i.val < 953 then (if i.val < 952 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)]) else (if i.val < 954 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)] else (if i.val < 955 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 960 then (if i.val < 958 then (if i.val < 957 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)]) else (if i.val < 959 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)])) else (if i.val < 962 then (if i.val < 961 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 963 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false)] else (if i.val < 964 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 983 then (if i.val < 974 then (if i.val < 969 then (if i.val < 967 then (if i.val < 966 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]) else (if i.val < 968 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)])) else (if i.val < 971 then (if i.val < 970 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)]) else (if i.val < 972 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else (if i.val < 973 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 978 then (if i.val < 976 then (if i.val < 975 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]) else (if i.val < 977 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)])) else (if i.val < 980 then (if i.val < 979 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 981 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else (if i.val < 982 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 992 then (if i.val < 987 then (if i.val < 985 then (if i.val < 984 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]) else (if i.val < 986 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)])) else (if i.val < 989 then (if i.val < 988 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]) else (if i.val < 990 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else (if i.val < 991 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 996 then (if i.val < 994 then (if i.val < 993 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)]) else (if i.val < 995 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)])) else (if i.val < 998 then (if i.val < 997 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)]) else (if i.val < 999 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else (if i.val < 1000 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1073 then (if i.val < 1037 then (if i.val < 1019 then (if i.val < 1010 then (if i.val < 1005 then (if i.val < 1003 then (if i.val < 1002 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1004 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1007 then (if i.val < 1006 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1008 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else (if i.val < 1009 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1014 then (if i.val < 1012 then (if i.val < 1011 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1013 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1016 then (if i.val < 1015 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1017 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else (if i.val < 1018 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1028 then (if i.val < 1023 then (if i.val < 1021 then (if i.val < 1020 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1022 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1025 then (if i.val < 1024 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1026 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else (if i.val < 1027 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1032 then (if i.val < 1030 then (if i.val < 1029 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1031 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1034 then (if i.val < 1033 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1035 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else (if i.val < 1036 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1055 then (if i.val < 1046 then (if i.val < 1041 then (if i.val < 1039 then (if i.val < 1038 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1040 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1043 then (if i.val < 1042 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨174, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1044 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨175, of_decide_eq_true rfl⟩, true)] else (if i.val < 1045 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1050 then (if i.val < 1048 then (if i.val < 1047 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1049 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨75, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1052 then (if i.val < 1051 then [(⟨138, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1053 then [(⟨100, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 1054 then [(⟨112, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨160, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1064 then (if i.val < 1059 then (if i.val < 1057 then (if i.val < 1056 then [(⟨28, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨145, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1058 then [(⟨49, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1061 then (if i.val < 1060 then [(⟨176, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨158, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1062 then [(⟨159, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 1063 then [(⟨173, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1068 then (if i.val < 1066 then (if i.val < 1065 then [(⟨33, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1067 then [(⟨32, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1070 then (if i.val < 1069 then [(⟨34, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1071 then [(⟨104, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 1072 then [(⟨109, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨164, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1109 then (if i.val < 1091 then (if i.val < 1082 then (if i.val < 1077 then (if i.val < 1075 then (if i.val < 1074 then [(⟨166, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1076 then [(⟨99, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1079 then (if i.val < 1078 then [(⟨58, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1080 then [(⟨139, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 1081 then [(⟨125, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1086 then (if i.val < 1084 then (if i.val < 1083 then [(⟨146, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1085 then [(⟨52, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1088 then (if i.val < 1087 then [(⟨169, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1089 then [(⟨165, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 1090 then [(⟨65, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1100 then (if i.val < 1095 then (if i.val < 1093 then (if i.val < 1092 then [(⟨30, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨137, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1094 then [(⟨4, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1097 then (if i.val < 1096 then [(⟨6, of_decide_eq_true rfl⟩, true), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1098 then [(⟨75, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else (if i.val < 1099 then [(⟨138, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1104 then (if i.val < 1102 then (if i.val < 1101 then [(⟨100, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨112, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1103 then [(⟨160, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1106 then (if i.val < 1105 then [(⟨145, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1107 then [(⟨143, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else (if i.val < 1108 then [(⟨176, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨158, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1127 then (if i.val < 1118 then (if i.val < 1113 then (if i.val < 1111 then (if i.val < 1110 then [(⟨159, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨173, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1112 then [(⟨133, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨33, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1115 then (if i.val < 1114 then [(⟨115, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1116 then [(⟨123, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else (if i.val < 1117 then [(⟨34, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1122 then (if i.val < 1120 then (if i.val < 1119 then [(⟨104, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1121 then [(⟨164, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨166, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1124 then (if i.val < 1123 then [(⟨179, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1125 then [(⟨40, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else (if i.val < 1126 then [(⟨58, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1136 then (if i.val < 1131 then (if i.val < 1129 then (if i.val < 1128 then [(⟨139, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨125, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1130 then [(⟨110, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1133 then (if i.val < 1132 then [(⟨120, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨52, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1134 then [(⟨96, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else (if i.val < 1135 then [(⟨169, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1140 then (if i.val < 1138 then (if i.val < 1137 then [(⟨165, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1139 then [(⟨135, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨30, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1142 then (if i.val < 1141 then [(⟨4, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1143 then [(⟨6, of_decide_eq_true rfl⟩, true), (⟨182, of_decide_eq_true rfl⟩, true)] else (if i.val < 1144 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨158, of_decide_eq_true rfl⟩, true)])))))))))))
/-- The coverage subtree at node 2; `checked2` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert2 : Certificate 183 1768 1145 := (.reject ⟨1144, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked2 : Certificate.checkMask projection candidates clauses 0 365375409332725729550921208179070754913983135744 cert2 = true := by
  decide +kernel
/-- The coverage subtree at node 13; `checked13` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert13 : Certificate 183 1768 1145 := (.reject ⟨478, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked13 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179070754913983135744 158533698643896635765282570752 cert13 = true := by
  decide +kernel
/-- The coverage subtree at node 15; `checked15` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert15 : Certificate 183 1768 1145 := (.reject ⟨32, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked15 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179070754913983136256 158533698643896635765282571264 cert15 = true := by
  decide +kernel
/-- The coverage subtree at node 22; `checked22` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert22 : Certificate 183 1768 1145 := (.reject ⟨1055, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked22 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179070754913983137280 3064991177357373128026390837456546628730721176807014400 cert22 = true := by
  decide +kernel
/-- The coverage subtree at node 24; `checked24` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert24 : Certificate 183 1768 1145 := (.reject ⟨1103, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked24 : Certificate.checkMask projection candidates clauses 3064991447107187049442423605221826546308233158350341632 6129982259089150844743084891757164995968199421174218752 cert24 = true := by
  decide +kernel
/-- The coverage subtree at node 67; `checked67` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert67 : Certificate 183 1768 1145 := (.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨0, of_decide_eq_true rfl⟩)
(.accept ⟨10, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨40, of_decide_eq_true rfl⟩)
(.accept ⟨50, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨238, of_decide_eq_true rfl⟩)
(.accept ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨278, of_decide_eq_true rfl⟩)
(.accept ⟨288, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨476, of_decide_eq_true rfl⟩)
(.accept ⟨486, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨516, of_decide_eq_true rfl⟩)
(.accept ⟨526, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨644, of_decide_eq_true rfl⟩)
(.accept ⟨654, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨684, of_decide_eq_true rfl⟩)
(.accept ⟨694, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1014, of_decide_eq_true rfl⟩)
(.accept ⟨1024, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1054, of_decide_eq_true rfl⟩)
(.accept ⟨1064, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1222, of_decide_eq_true rfl⟩)
(.accept ⟨1232, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1262, of_decide_eq_true rfl⟩)
(.accept ⟨1272, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨740, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨2, of_decide_eq_true rfl⟩)
(.accept ⟨12, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨42, of_decide_eq_true rfl⟩)
(.accept ⟨52, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨240, of_decide_eq_true rfl⟩)
(.accept ⟨250, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨280, of_decide_eq_true rfl⟩)
(.accept ⟨290, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨478, of_decide_eq_true rfl⟩)
(.accept ⟨488, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨518, of_decide_eq_true rfl⟩)
(.accept ⟨528, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨646, of_decide_eq_true rfl⟩)
(.accept ⟨656, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨686, of_decide_eq_true rfl⟩)
(.accept ⟨696, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1016, of_decide_eq_true rfl⟩)
(.accept ⟨1026, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1056, of_decide_eq_true rfl⟩)
(.accept ⟨1066, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1224, of_decide_eq_true rfl⟩)
(.accept ⟨1234, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1264, of_decide_eq_true rfl⟩)
(.accept ⟨1274, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨173, of_decide_eq_true rfl⟩)))))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1, of_decide_eq_true rfl⟩)
(.accept ⟨11, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨41, of_decide_eq_true rfl⟩)
(.accept ⟨51, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨239, of_decide_eq_true rfl⟩)
(.accept ⟨249, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨279, of_decide_eq_true rfl⟩)
(.accept ⟨289, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨477, of_decide_eq_true rfl⟩)
(.accept ⟨487, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨517, of_decide_eq_true rfl⟩)
(.accept ⟨527, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨645, of_decide_eq_true rfl⟩)
(.accept ⟨655, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨685, of_decide_eq_true rfl⟩)
(.accept ⟨695, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1015, of_decide_eq_true rfl⟩)
(.accept ⟨1025, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1055, of_decide_eq_true rfl⟩)
(.accept ⟨1065, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1223, of_decide_eq_true rfl⟩)
(.accept ⟨1233, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1263, of_decide_eq_true rfl⟩)
(.accept ⟨1273, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨740, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨3, of_decide_eq_true rfl⟩)
(.accept ⟨13, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨43, of_decide_eq_true rfl⟩)
(.accept ⟨53, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨241, of_decide_eq_true rfl⟩)
(.accept ⟨251, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨281, of_decide_eq_true rfl⟩)
(.accept ⟨291, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨479, of_decide_eq_true rfl⟩)
(.accept ⟨489, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨519, of_decide_eq_true rfl⟩)
(.accept ⟨529, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨647, of_decide_eq_true rfl⟩)
(.accept ⟨657, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨687, of_decide_eq_true rfl⟩)
(.accept ⟨697, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1017, of_decide_eq_true rfl⟩)
(.accept ⟨1027, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1057, of_decide_eq_true rfl⟩)
(.accept ⟨1067, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1225, of_decide_eq_true rfl⟩)
(.accept ⟨1235, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1265, of_decide_eq_true rfl⟩)
(.accept ⟨1275, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨173, of_decide_eq_true rfl⟩)))))))))
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨812, of_decide_eq_true rfl⟩)
(.accept ⟨816, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨828, of_decide_eq_true rfl⟩)
(.accept ⟨832, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1388, of_decide_eq_true rfl⟩)
(.accept ⟨1392, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨813, of_decide_eq_true rfl⟩)
(.accept ⟨817, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨829, of_decide_eq_true rfl⟩)
(.accept ⟨833, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1389, of_decide_eq_true rfl⟩)
(.accept ⟨1393, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩))))))
(.reject ⟨875, of_decide_eq_true rfl⟩))
(.reject ⟨740, of_decide_eq_true rfl⟩))
(.reject ⟨387, of_decide_eq_true rfl⟩)))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨757, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨844, of_decide_eq_true rfl⟩)
(.accept ⟨854, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨914, of_decide_eq_true rfl⟩)
(.accept ⟨924, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1404, of_decide_eq_true rfl⟩)
(.accept ⟨1414, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨740, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨846, of_decide_eq_true rfl⟩)
(.accept ⟨856, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨916, of_decide_eq_true rfl⟩)
(.accept ⟨926, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1406, of_decide_eq_true rfl⟩)
(.accept ⟨1416, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨173, of_decide_eq_true rfl⟩)))))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨845, of_decide_eq_true rfl⟩)
(.accept ⟨855, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨915, of_decide_eq_true rfl⟩)
(.accept ⟨925, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1405, of_decide_eq_true rfl⟩)
(.accept ⟨1415, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨740, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨847, of_decide_eq_true rfl⟩)
(.accept ⟨857, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨917, of_decide_eq_true rfl⟩)
(.accept ⟨927, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1407, of_decide_eq_true rfl⟩)
(.accept ⟨1417, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨173, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨754, of_decide_eq_true rfl⟩)))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.reject ⟨62, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.reject ⟨513, of_decide_eq_true rfl⟩)
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨60, of_decide_eq_true rfl⟩)
(.accept ⟨70, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨80, of_decide_eq_true rfl⟩)
(.accept ⟨90, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨298, of_decide_eq_true rfl⟩)
(.accept ⟨308, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨318, of_decide_eq_true rfl⟩)
(.accept ⟨328, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨536, of_decide_eq_true rfl⟩)
(.accept ⟨546, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨556, of_decide_eq_true rfl⟩)
(.accept ⟨566, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨704, of_decide_eq_true rfl⟩)
(.accept ⟨714, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨724, of_decide_eq_true rfl⟩)
(.accept ⟨734, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1074, of_decide_eq_true rfl⟩)
(.accept ⟨1084, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1094, of_decide_eq_true rfl⟩)
(.accept ⟨1104, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1282, of_decide_eq_true rfl⟩)
(.accept ⟨1292, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1302, of_decide_eq_true rfl⟩)
(.accept ⟨1312, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨740, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨62, of_decide_eq_true rfl⟩)
(.accept ⟨72, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨82, of_decide_eq_true rfl⟩)
(.accept ⟨92, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨300, of_decide_eq_true rfl⟩)
(.accept ⟨310, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨320, of_decide_eq_true rfl⟩)
(.accept ⟨330, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨538, of_decide_eq_true rfl⟩)
(.accept ⟨548, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨558, of_decide_eq_true rfl⟩)
(.accept ⟨568, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨706, of_decide_eq_true rfl⟩)
(.accept ⟨716, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨726, of_decide_eq_true rfl⟩)
(.accept ⟨736, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1076, of_decide_eq_true rfl⟩)
(.accept ⟨1086, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1096, of_decide_eq_true rfl⟩)
(.accept ⟨1106, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1284, of_decide_eq_true rfl⟩)
(.accept ⟨1294, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1304, of_decide_eq_true rfl⟩)
(.accept ⟨1314, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨173, of_decide_eq_true rfl⟩)))))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨61, of_decide_eq_true rfl⟩)
(.accept ⟨71, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨81, of_decide_eq_true rfl⟩)
(.accept ⟨91, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨299, of_decide_eq_true rfl⟩)
(.accept ⟨309, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨319, of_decide_eq_true rfl⟩)
(.accept ⟨329, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨537, of_decide_eq_true rfl⟩)
(.accept ⟨547, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨557, of_decide_eq_true rfl⟩)
(.accept ⟨567, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨705, of_decide_eq_true rfl⟩)
(.accept ⟨715, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨725, of_decide_eq_true rfl⟩)
(.accept ⟨735, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1075, of_decide_eq_true rfl⟩)
(.accept ⟨1085, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1095, of_decide_eq_true rfl⟩)
(.accept ⟨1105, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1283, of_decide_eq_true rfl⟩)
(.accept ⟨1293, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1303, of_decide_eq_true rfl⟩)
(.accept ⟨1313, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨740, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨63, of_decide_eq_true rfl⟩)
(.accept ⟨73, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨83, of_decide_eq_true rfl⟩)
(.accept ⟨93, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨301, of_decide_eq_true rfl⟩)
(.accept ⟨311, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨321, of_decide_eq_true rfl⟩)
(.accept ⟨331, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨539, of_decide_eq_true rfl⟩)
(.accept ⟨549, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨559, of_decide_eq_true rfl⟩)
(.accept ⟨569, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨707, of_decide_eq_true rfl⟩)
(.accept ⟨717, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨727, of_decide_eq_true rfl⟩)
(.accept ⟨737, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1077, of_decide_eq_true rfl⟩)
(.accept ⟨1087, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1097, of_decide_eq_true rfl⟩)
(.accept ⟨1107, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1285, of_decide_eq_true rfl⟩)
(.accept ⟨1295, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1305, of_decide_eq_true rfl⟩)
(.accept ⟨1315, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨173, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨168, of_decide_eq_true rfl⟩)
(.accept ⟨176, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨406, of_decide_eq_true rfl⟩)
(.accept ⟨414, of_decide_eq_true rfl⟩)))
(.reject ⟨740, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨170, of_decide_eq_true rfl⟩)
(.accept ⟨178, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨408, of_decide_eq_true rfl⟩)
(.accept ⟨416, of_decide_eq_true rfl⟩)))
(.reject ⟨173, of_decide_eq_true rfl⟩)))))))
(.reject ⟨59, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨200, of_decide_eq_true rfl⟩)
(.accept ⟨208, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨438, of_decide_eq_true rfl⟩)
(.accept ⟨446, of_decide_eq_true rfl⟩)))
(.reject ⟨740, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨202, of_decide_eq_true rfl⟩)
(.accept ⟨210, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨440, of_decide_eq_true rfl⟩)
(.accept ⟨448, of_decide_eq_true rfl⟩)))
(.reject ⟨173, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨169, of_decide_eq_true rfl⟩)
(.accept ⟨177, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨407, of_decide_eq_true rfl⟩)
(.accept ⟨415, of_decide_eq_true rfl⟩)))
(.reject ⟨740, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨171, of_decide_eq_true rfl⟩)
(.accept ⟨179, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨409, of_decide_eq_true rfl⟩)
(.accept ⟨417, of_decide_eq_true rfl⟩)))
(.reject ⟨173, of_decide_eq_true rfl⟩)))))))
(.reject ⟨59, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨201, of_decide_eq_true rfl⟩)
(.accept ⟨209, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨439, of_decide_eq_true rfl⟩)
(.accept ⟨447, of_decide_eq_true rfl⟩)))
(.reject ⟨740, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨203, of_decide_eq_true rfl⟩)
(.accept ⟨211, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨441, of_decide_eq_true rfl⟩)
(.accept ⟨449, of_decide_eq_true rfl⟩)))
(.reject ⟨173, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨810, of_decide_eq_true rfl⟩))
(.reject ⟨61, of_decide_eq_true rfl⟩)))
(.reject ⟨876, of_decide_eq_true rfl⟩))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨757, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨516, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨884, of_decide_eq_true rfl⟩)
(.accept ⟨887, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨890, of_decide_eq_true rfl⟩)
(.accept ⟨894, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨954, of_decide_eq_true rfl⟩)
(.accept ⟨957, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨960, of_decide_eq_true rfl⟩)
(.accept ⟨964, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1444, of_decide_eq_true rfl⟩)
(.accept ⟨1447, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1450, of_decide_eq_true rfl⟩)
(.accept ⟨1454, of_decide_eq_true rfl⟩)))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨740, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨885, of_decide_eq_true rfl⟩)
(.accept ⟨888, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨891, of_decide_eq_true rfl⟩)
(.accept ⟨895, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨955, of_decide_eq_true rfl⟩)
(.accept ⟨958, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨961, of_decide_eq_true rfl⟩)
(.accept ⟨965, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1445, of_decide_eq_true rfl⟩)
(.accept ⟨1448, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1451, of_decide_eq_true rfl⟩)
(.accept ⟨1455, of_decide_eq_true rfl⟩)))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨173, of_decide_eq_true rfl⟩)))))))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨984, of_decide_eq_true rfl⟩)
(.accept ⟨987, of_decide_eq_true rfl⟩))
(.reject ⟨740, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨985, of_decide_eq_true rfl⟩)
(.accept ⟨988, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩)))))))
(.reject ⟨59, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨996, of_decide_eq_true rfl⟩)
(.accept ⟨1000, of_decide_eq_true rfl⟩))
(.reject ⟨740, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨997, of_decide_eq_true rfl⟩)
(.accept ⟨1001, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨810, of_decide_eq_true rfl⟩)))))))))))))
(.reject ⟨527, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨9, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨11, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨12, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.reject ⟨513, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨534, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨40, of_decide_eq_true rfl⟩)
(.split ⟨180, of_decide_eq_true rfl⟩
(.reject ⟨41, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨887, of_decide_eq_true rfl⟩)
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1182, of_decide_eq_true rfl⟩)
(.accept ⟨1186, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1202, of_decide_eq_true rfl⟩)
(.accept ⟨1206, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1183, of_decide_eq_true rfl⟩)
(.accept ⟨1187, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1203, of_decide_eq_true rfl⟩)
(.accept ⟨1207, of_decide_eq_true rfl⟩)))))
(.reject ⟨529, of_decide_eq_true rfl⟩))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.reject ⟨387, of_decide_eq_true rfl⟩))
(.reject ⟨61, of_decide_eq_true rfl⟩))
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨757, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨516, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1472, of_decide_eq_true rfl⟩)
(.accept ⟨1474, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨173, of_decide_eq_true rfl⟩)))))))))))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked67 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 781753719084781501741615057179750530213752444280668168 cert67 = true := by
  decide +kernel
/-- The coverage subtree at node 68; `checked68` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert68 : Certificate 183 1768 1145 := (.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨691, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨692, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨424, of_decide_eq_true rfl⟩)
(.split ⟨175, of_decide_eq_true rfl⟩
(.reject ⟨195, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨218, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.reject ⟨426, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨693, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨433, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨696, of_decide_eq_true rfl⟩)
(.split ⟨177, of_decide_eq_true rfl⟩
(.reject ⟨697, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨699, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨700, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨4, of_decide_eq_true rfl⟩)
(.accept ⟨14, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨44, of_decide_eq_true rfl⟩)
(.accept ⟨54, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨242, of_decide_eq_true rfl⟩)
(.accept ⟨252, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨282, of_decide_eq_true rfl⟩)
(.accept ⟨292, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨480, of_decide_eq_true rfl⟩)
(.accept ⟨490, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨520, of_decide_eq_true rfl⟩)
(.accept ⟨530, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨648, of_decide_eq_true rfl⟩)
(.accept ⟨658, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨688, of_decide_eq_true rfl⟩)
(.accept ⟨698, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1018, of_decide_eq_true rfl⟩)
(.accept ⟨1028, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1058, of_decide_eq_true rfl⟩)
(.accept ⟨1068, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1226, of_decide_eq_true rfl⟩)
(.accept ⟨1236, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1266, of_decide_eq_true rfl⟩)
(.accept ⟨1276, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨5, of_decide_eq_true rfl⟩)
(.accept ⟨15, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨45, of_decide_eq_true rfl⟩)
(.accept ⟨55, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨243, of_decide_eq_true rfl⟩)
(.accept ⟨253, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨283, of_decide_eq_true rfl⟩)
(.accept ⟨293, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨481, of_decide_eq_true rfl⟩)
(.accept ⟨491, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨521, of_decide_eq_true rfl⟩)
(.accept ⟨531, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨649, of_decide_eq_true rfl⟩)
(.accept ⟨659, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨689, of_decide_eq_true rfl⟩)
(.accept ⟨699, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1019, of_decide_eq_true rfl⟩)
(.accept ⟨1029, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1059, of_decide_eq_true rfl⟩)
(.accept ⟨1069, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1227, of_decide_eq_true rfl⟩)
(.accept ⟨1237, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1267, of_decide_eq_true rfl⟩)
(.accept ⟨1277, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.reject ⟨513, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨497, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨737, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨64, of_decide_eq_true rfl⟩)
(.accept ⟨74, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨84, of_decide_eq_true rfl⟩)
(.accept ⟨94, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨302, of_decide_eq_true rfl⟩)
(.accept ⟨312, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨322, of_decide_eq_true rfl⟩)
(.accept ⟨332, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨540, of_decide_eq_true rfl⟩)
(.accept ⟨550, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨560, of_decide_eq_true rfl⟩)
(.accept ⟨570, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨708, of_decide_eq_true rfl⟩)
(.accept ⟨718, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨728, of_decide_eq_true rfl⟩)
(.accept ⟨738, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1078, of_decide_eq_true rfl⟩)
(.accept ⟨1088, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1098, of_decide_eq_true rfl⟩)
(.accept ⟨1108, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1286, of_decide_eq_true rfl⟩)
(.accept ⟨1296, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1306, of_decide_eq_true rfl⟩)
(.accept ⟨1316, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨65, of_decide_eq_true rfl⟩)
(.accept ⟨75, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨85, of_decide_eq_true rfl⟩)
(.accept ⟨95, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨303, of_decide_eq_true rfl⟩)
(.accept ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨323, of_decide_eq_true rfl⟩)
(.accept ⟨333, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨541, of_decide_eq_true rfl⟩)
(.accept ⟨551, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨561, of_decide_eq_true rfl⟩)
(.accept ⟨571, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨709, of_decide_eq_true rfl⟩)
(.accept ⟨719, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨729, of_decide_eq_true rfl⟩)
(.accept ⟨739, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1079, of_decide_eq_true rfl⟩)
(.accept ⟨1089, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1099, of_decide_eq_true rfl⟩)
(.accept ⟨1109, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1287, of_decide_eq_true rfl⟩)
(.accept ⟨1297, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1307, of_decide_eq_true rfl⟩)
(.accept ⟨1317, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩))))))
(.reject ⟨24, of_decide_eq_true rfl⟩))))))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.reject ⟨513, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨497, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨737, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨172, of_decide_eq_true rfl⟩)
(.accept ⟨180, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨410, of_decide_eq_true rfl⟩)
(.accept ⟨418, of_decide_eq_true rfl⟩)))
(.reject ⟨59, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨204, of_decide_eq_true rfl⟩)
(.accept ⟨212, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨442, of_decide_eq_true rfl⟩)
(.accept ⟨450, of_decide_eq_true rfl⟩)))))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨173, of_decide_eq_true rfl⟩)
(.accept ⟨181, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨411, of_decide_eq_true rfl⟩)
(.accept ⟨419, of_decide_eq_true rfl⟩)))
(.reject ⟨59, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨205, of_decide_eq_true rfl⟩)
(.accept ⟨213, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨443, of_decide_eq_true rfl⟩)
(.accept ⟨451, of_decide_eq_true rfl⟩)))))))
(.reject ⟨810, of_decide_eq_true rfl⟩)))
(.reject ⟨24, of_decide_eq_true rfl⟩))))))
(.reject ⟨61, of_decide_eq_true rfl⟩)))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.reject ⟨387, of_decide_eq_true rfl⟩))
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨757, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨848, of_decide_eq_true rfl⟩)
(.accept ⟨858, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨918, of_decide_eq_true rfl⟩)
(.accept ⟨928, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1408, of_decide_eq_true rfl⟩)
(.accept ⟨1418, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨849, of_decide_eq_true rfl⟩)
(.accept ⟨859, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨919, of_decide_eq_true rfl⟩)
(.accept ⟨929, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1409, of_decide_eq_true rfl⟩)
(.accept ⟨1419, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩)))))
(.reject ⟨754, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.reject ⟨62, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.reject ⟨513, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨497, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨516, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨737, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨886, of_decide_eq_true rfl⟩)
(.accept ⟨889, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨892, of_decide_eq_true rfl⟩)
(.accept ⟨896, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨956, of_decide_eq_true rfl⟩)
(.accept ⟨959, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨962, of_decide_eq_true rfl⟩)
(.accept ⟨966, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1446, of_decide_eq_true rfl⟩)
(.accept ⟨1449, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1452, of_decide_eq_true rfl⟩)
(.accept ⟨1456, of_decide_eq_true rfl⟩)))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨986, of_decide_eq_true rfl⟩)
(.accept ⟨989, of_decide_eq_true rfl⟩))
(.reject ⟨59, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨998, of_decide_eq_true rfl⟩)
(.accept ⟨1002, of_decide_eq_true rfl⟩))))
(.reject ⟨810, of_decide_eq_true rfl⟩)))))))
(.reject ⟨24, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨814, of_decide_eq_true rfl⟩))
(.reject ⟨719, of_decide_eq_true rfl⟩))))))))
(.reject ⟨173, of_decide_eq_true rfl⟩))))
(.reject ⟨591, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨526, of_decide_eq_true rfl⟩))
(.reject ⟨490, of_decide_eq_true rfl⟩)))
(.reject ⟨73, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨684, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked68 : Certificate.checkMask projection candidates clauses 9194973610571090932019538754809649776381199777733281280 781753719084433052597888016193164034615742313632137224 cert68 = true := by
  decide +kernel
/-- The coverage subtree at node 66; `checked66` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert66 : Certificate 183 1768 1145 := .split ⟨138, of_decide_eq_true rfl⟩ cert67 cert68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked66 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 781753719084433052597888016193164034615742313632137224 cert66 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 781753719084433052597888016193164034615742313632137224 9194973610571090932019538754809649776381199777733281280 781753719084781501741615057179750530213752444280668168 ⟨138, of_decide_eq_true rfl⟩ cert67 cert68 (by decide +kernel) checked67 checked68
/-- The coverage subtree at node 69; `checked69` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert69 : Certificate 183 1768 1145 := (.reject ⟨233, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked69 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280784315546991592960 781753719084433052597888016193164034614616413725294600 cert69 = true := by
  decide +kernel
/-- The coverage subtree at node 65; `checked65` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert65 : Certificate 183 1768 1145 := .split ⟨50, of_decide_eq_true rfl⟩ cert66 cert69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked65 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 781753719084433052597888016193164034614616413725294600 cert65 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 781753719084433052597888016193164034614616413725294600 9194973610570742482875811713823063280784315546991592960 781753719084433052597888016193164034615742313632137224 ⟨50, of_decide_eq_true rfl⟩ cert66 cert69 (by decide +kernel) checked66 checked69
/-- The coverage subtree at node 70; `checked70` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert70 : Certificate 183 1768 1145 := (.reject ⟨200, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked70 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783198443177772544 781753719084433052597888016193164034614607617632272392 cert70 = true := by
  decide +kernel
/-- The coverage subtree at node 64; `checked64` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert64 : Certificate 183 1768 1145 := .split ⟨43, of_decide_eq_true rfl⟩ cert65 cert70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked64 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 781753719084433052597888016193164034614607617632272392 cert64 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 781753719084433052597888016193164034614607617632272392 9194973610570742482875811713823063280783198443177772544 781753719084433052597888016193164034614616413725294600 ⟨43, of_decide_eq_true rfl⟩ cert65 cert70 (by decide +kernel) checked65 checked70
/-- The coverage subtree at node 71; `checked71` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert71 : Certificate 183 1768 1145 := (.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨204, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨205, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨206, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨207, of_decide_eq_true rfl⟩)
(.split ⟨100, of_decide_eq_true rfl⟩
(.reject ⟨208, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨209, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨210, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨211, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.reject ⟨212, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨424, of_decide_eq_true rfl⟩)
(.split ⟨175, of_decide_eq_true rfl⟩
(.reject ⟨195, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨218, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨433, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨6, of_decide_eq_true rfl⟩)
(.accept ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨46, of_decide_eq_true rfl⟩)
(.accept ⟨56, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨244, of_decide_eq_true rfl⟩)
(.accept ⟨254, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨284, of_decide_eq_true rfl⟩)
(.accept ⟨294, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨482, of_decide_eq_true rfl⟩)
(.accept ⟨492, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨522, of_decide_eq_true rfl⟩)
(.accept ⟨532, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨650, of_decide_eq_true rfl⟩)
(.accept ⟨660, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨690, of_decide_eq_true rfl⟩)
(.accept ⟨700, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1020, of_decide_eq_true rfl⟩)
(.accept ⟨1030, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1060, of_decide_eq_true rfl⟩)
(.accept ⟨1070, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1228, of_decide_eq_true rfl⟩)
(.accept ⟨1238, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1268, of_decide_eq_true rfl⟩)
(.accept ⟨1278, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨7, of_decide_eq_true rfl⟩)
(.accept ⟨17, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨47, of_decide_eq_true rfl⟩)
(.accept ⟨57, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨245, of_decide_eq_true rfl⟩)
(.accept ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨285, of_decide_eq_true rfl⟩)
(.accept ⟨295, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨483, of_decide_eq_true rfl⟩)
(.accept ⟨493, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨523, of_decide_eq_true rfl⟩)
(.accept ⟨533, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨651, of_decide_eq_true rfl⟩)
(.accept ⟨661, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨691, of_decide_eq_true rfl⟩)
(.accept ⟨701, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1021, of_decide_eq_true rfl⟩)
(.accept ⟨1031, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1061, of_decide_eq_true rfl⟩)
(.accept ⟨1071, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1229, of_decide_eq_true rfl⟩)
(.accept ⟨1239, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1269, of_decide_eq_true rfl⟩)
(.accept ⟨1279, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨814, of_decide_eq_true rfl⟩)
(.accept ⟨818, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨830, of_decide_eq_true rfl⟩)
(.accept ⟨834, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1390, of_decide_eq_true rfl⟩)
(.accept ⟨1394, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨815, of_decide_eq_true rfl⟩)
(.accept ⟨819, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨831, of_decide_eq_true rfl⟩)
(.accept ⟨835, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1391, of_decide_eq_true rfl⟩)
(.accept ⟨1395, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩))))))
(.reject ⟨875, of_decide_eq_true rfl⟩)))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨757, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨850, of_decide_eq_true rfl⟩)
(.accept ⟨860, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨920, of_decide_eq_true rfl⟩)
(.accept ⟨930, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1410, of_decide_eq_true rfl⟩)
(.accept ⟨1420, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨851, of_decide_eq_true rfl⟩)
(.accept ⟨861, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨921, of_decide_eq_true rfl⟩)
(.accept ⟨931, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1411, of_decide_eq_true rfl⟩)
(.accept ⟨1421, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩))))))))
(.reject ⟨754, of_decide_eq_true rfl⟩)))
(.reject ⟨201, of_decide_eq_true rfl⟩))
(.reject ⟨196, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨691, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨696, of_decide_eq_true rfl⟩)
(.split ⟨177, of_decide_eq_true rfl⟩
(.reject ⟨697, of_decide_eq_true rfl⟩)
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨8, of_decide_eq_true rfl⟩)
(.accept ⟨18, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨48, of_decide_eq_true rfl⟩)
(.accept ⟨58, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨246, of_decide_eq_true rfl⟩)
(.accept ⟨256, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨286, of_decide_eq_true rfl⟩)
(.accept ⟨296, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨484, of_decide_eq_true rfl⟩)
(.accept ⟨494, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨524, of_decide_eq_true rfl⟩)
(.accept ⟨534, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨652, of_decide_eq_true rfl⟩)
(.accept ⟨662, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨692, of_decide_eq_true rfl⟩)
(.accept ⟨702, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1022, of_decide_eq_true rfl⟩)
(.accept ⟨1032, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1062, of_decide_eq_true rfl⟩)
(.accept ⟨1072, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1230, of_decide_eq_true rfl⟩)
(.accept ⟨1240, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1270, of_decide_eq_true rfl⟩)
(.accept ⟨1280, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨9, of_decide_eq_true rfl⟩)
(.accept ⟨19, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨49, of_decide_eq_true rfl⟩)
(.accept ⟨59, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨247, of_decide_eq_true rfl⟩)
(.accept ⟨257, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨287, of_decide_eq_true rfl⟩)
(.accept ⟨297, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨485, of_decide_eq_true rfl⟩)
(.accept ⟨495, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨525, of_decide_eq_true rfl⟩)
(.accept ⟨535, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨653, of_decide_eq_true rfl⟩)
(.accept ⟨663, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨693, of_decide_eq_true rfl⟩)
(.accept ⟨703, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1023, of_decide_eq_true rfl⟩)
(.accept ⟨1033, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1063, of_decide_eq_true rfl⟩)
(.accept ⟨1073, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1231, of_decide_eq_true rfl⟩)
(.accept ⟨1241, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1271, of_decide_eq_true rfl⟩)
(.accept ⟨1281, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.reject ⟨387, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨757, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨852, of_decide_eq_true rfl⟩)
(.accept ⟨862, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨922, of_decide_eq_true rfl⟩)
(.accept ⟨932, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1412, of_decide_eq_true rfl⟩)
(.accept ⟨1422, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨853, of_decide_eq_true rfl⟩)
(.accept ⟨863, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨923, of_decide_eq_true rfl⟩)
(.accept ⟨933, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1413, of_decide_eq_true rfl⟩)
(.accept ⟨1423, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩))))))))
(.reject ⟨754, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨527, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.reject ⟨62, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.reject ⟨513, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨737, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨66, of_decide_eq_true rfl⟩)
(.accept ⟨76, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨86, of_decide_eq_true rfl⟩)
(.accept ⟨96, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨304, of_decide_eq_true rfl⟩)
(.accept ⟨314, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨324, of_decide_eq_true rfl⟩)
(.accept ⟨334, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨542, of_decide_eq_true rfl⟩)
(.accept ⟨552, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨562, of_decide_eq_true rfl⟩)
(.accept ⟨572, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨710, of_decide_eq_true rfl⟩)
(.accept ⟨720, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨730, of_decide_eq_true rfl⟩)
(.accept ⟨740, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1080, of_decide_eq_true rfl⟩)
(.accept ⟨1090, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1100, of_decide_eq_true rfl⟩)
(.accept ⟨1110, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1288, of_decide_eq_true rfl⟩)
(.accept ⟨1298, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1308, of_decide_eq_true rfl⟩)
(.accept ⟨1318, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨67, of_decide_eq_true rfl⟩)
(.accept ⟨77, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨87, of_decide_eq_true rfl⟩)
(.accept ⟨97, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨305, of_decide_eq_true rfl⟩)
(.accept ⟨315, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨325, of_decide_eq_true rfl⟩)
(.accept ⟨335, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨543, of_decide_eq_true rfl⟩)
(.accept ⟨553, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨563, of_decide_eq_true rfl⟩)
(.accept ⟨573, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨711, of_decide_eq_true rfl⟩)
(.accept ⟨721, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨731, of_decide_eq_true rfl⟩)
(.accept ⟨741, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1081, of_decide_eq_true rfl⟩)
(.accept ⟨1091, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1101, of_decide_eq_true rfl⟩)
(.accept ⟨1111, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1289, of_decide_eq_true rfl⟩)
(.accept ⟨1299, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1309, of_decide_eq_true rfl⟩)
(.accept ⟨1319, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.reject ⟨757, of_decide_eq_true rfl⟩))
(.reject ⟨527, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩))
(.reject ⟨201, of_decide_eq_true rfl⟩))
(.reject ⟨196, of_decide_eq_true rfl⟩))
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.reject ⟨193, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨691, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨696, of_decide_eq_true rfl⟩)
(.split ⟨177, of_decide_eq_true rfl⟩
(.reject ⟨697, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨68, of_decide_eq_true rfl⟩)
(.accept ⟨78, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨88, of_decide_eq_true rfl⟩)
(.accept ⟨98, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨306, of_decide_eq_true rfl⟩)
(.accept ⟨316, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨326, of_decide_eq_true rfl⟩)
(.accept ⟨336, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨544, of_decide_eq_true rfl⟩)
(.accept ⟨554, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨564, of_decide_eq_true rfl⟩)
(.accept ⟨574, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨712, of_decide_eq_true rfl⟩)
(.accept ⟨722, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨732, of_decide_eq_true rfl⟩)
(.accept ⟨742, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1082, of_decide_eq_true rfl⟩)
(.accept ⟨1092, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1102, of_decide_eq_true rfl⟩)
(.accept ⟨1112, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1290, of_decide_eq_true rfl⟩)
(.accept ⟨1300, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1310, of_decide_eq_true rfl⟩)
(.accept ⟨1320, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨69, of_decide_eq_true rfl⟩)
(.accept ⟨79, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨89, of_decide_eq_true rfl⟩)
(.accept ⟨99, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨307, of_decide_eq_true rfl⟩)
(.accept ⟨317, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨327, of_decide_eq_true rfl⟩)
(.accept ⟨337, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨545, of_decide_eq_true rfl⟩)
(.accept ⟨555, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨565, of_decide_eq_true rfl⟩)
(.accept ⟨575, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨713, of_decide_eq_true rfl⟩)
(.accept ⟨723, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨733, of_decide_eq_true rfl⟩)
(.accept ⟨743, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1083, of_decide_eq_true rfl⟩)
(.accept ⟨1093, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1103, of_decide_eq_true rfl⟩)
(.accept ⟨1113, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1291, of_decide_eq_true rfl⟩)
(.accept ⟨1301, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1311, of_decide_eq_true rfl⟩)
(.accept ⟨1321, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨174, of_decide_eq_true rfl⟩)
(.accept ⟨182, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨412, of_decide_eq_true rfl⟩)
(.accept ⟨420, of_decide_eq_true rfl⟩)))
(.reject ⟨59, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨206, of_decide_eq_true rfl⟩)
(.accept ⟨214, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨444, of_decide_eq_true rfl⟩)
(.accept ⟨452, of_decide_eq_true rfl⟩)))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨175, of_decide_eq_true rfl⟩)
(.accept ⟨183, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨413, of_decide_eq_true rfl⟩)
(.accept ⟨421, of_decide_eq_true rfl⟩)))
(.reject ⟨59, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨207, of_decide_eq_true rfl⟩)
(.accept ⟨215, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨445, of_decide_eq_true rfl⟩)
(.accept ⟨453, of_decide_eq_true rfl⟩)))))))
(.reject ⟨810, of_decide_eq_true rfl⟩))
(.reject ⟨61, of_decide_eq_true rfl⟩)))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨9, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨12, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨534, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨40, of_decide_eq_true rfl⟩)
(.split ⟨180, of_decide_eq_true rfl⟩
(.reject ⟨41, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨887, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1184, of_decide_eq_true rfl⟩)
(.accept ⟨1188, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1204, of_decide_eq_true rfl⟩)
(.accept ⟨1208, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1185, of_decide_eq_true rfl⟩)
(.accept ⟨1189, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1205, of_decide_eq_true rfl⟩)
(.accept ⟨1209, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨61, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨529, of_decide_eq_true rfl⟩))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.reject ⟨757, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨149, of_decide_eq_true rfl⟩
(.reject ⟨387, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨516, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨893, of_decide_eq_true rfl⟩)
(.accept ⟨897, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨963, of_decide_eq_true rfl⟩)
(.accept ⟨967, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1453, of_decide_eq_true rfl⟩)
(.accept ⟨1457, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨999, of_decide_eq_true rfl⟩)
(.accept ⟨1003, of_decide_eq_true rfl⟩))
(.reject ⟨810, of_decide_eq_true rfl⟩)))))
(.reject ⟨527, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨9, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨12, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨534, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨40, of_decide_eq_true rfl⟩)
(.split ⟨180, of_decide_eq_true rfl⟩
(.reject ⟨41, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨887, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1473, of_decide_eq_true rfl⟩)
(.accept ⟨1475, of_decide_eq_true rfl⟩))))))))))))))))))))))))))))))))
(.reject ⟨719, of_decide_eq_true rfl⟩))
(.reject ⟨591, of_decide_eq_true rfl⟩))
(.reject ⟨510, of_decide_eq_true rfl⟩))
(.reject ⟨490, of_decide_eq_true rfl⟩)))
(.reject ⟨73, of_decide_eq_true rfl⟩))))))
(.reject ⟨215, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨171, of_decide_eq_true rfl⟩)))))
(.reject ⟨69, of_decide_eq_true rfl⟩)))
(.reject ⟨191, of_decide_eq_true rfl⟩))
(.reject ⟨64, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked71 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783471122061460992 781753719084433052597888016193164034614326142655561736 cert71 = true := by
  decide +kernel
/-- The coverage subtree at node 63; `checked63` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert63 : Certificate 183 1768 1145 := .split ⟨48, of_decide_eq_true rfl⟩ cert64 cert71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked63 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 781753719084433052597888016193164034614326142655561736 cert63 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 781753719084433052597888016193164034614326142655561736 9194973610570742482875811713823063280783471122061460992 781753719084433052597888016193164034614607617632272392 ⟨48, of_decide_eq_true rfl⟩ cert64 cert71 (by decide +kernel) checked64 checked71
/-- The coverage subtree at node 72; `checked72` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert72 : Certificate 183 1768 1145 := (.reject ⟨484, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked72 : Certificate.checkMask projection candidates clauses 9194973610570742482875812030735713337840540021260551680 781753719084433052597887699280513977556975768479760392 cert72 = true := by
  decide +kernel
/-- The coverage subtree at node 62; `checked62` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert62 : Certificate 183 1768 1145 := .split ⟨98, of_decide_eq_true rfl⟩ cert63 cert72
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked62 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 781753719084433052597887699280513977556975768479760392 cert62 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 781753719084433052597887699280513977556975768479760392 9194973610570742482875812030735713337840540021260551680 781753719084433052597888016193164034614326142655561736 ⟨98, of_decide_eq_true rfl⟩ cert63 cert72 (by decide +kernel) checked63 checked72
/-- The coverage subtree at node 73; `checked73` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert73 : Certificate 183 1768 1145 := (.reject ⟨866, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked73 : Certificate.checkMask projection candidates clauses 9197966765923996172052292860360466228407444996932765184 778760563731179363421406552743111029932720418631745544 cert73 = true := by
  decide +kernel
/-- The coverage subtree at node 61; `checked61` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert61 : Certificate 183 1768 1145 := .split ⟨171, of_decide_eq_true rfl⟩ cert62 cert73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked61 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778760563731179363421406552743111029932720418631745544 cert61 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778760563731179363421406552743111029932720418631745544 9197966765923996172052292860360466228407444996932765184 781753719084433052597887699280513977556975768479760392 ⟨171, of_decide_eq_true rfl⟩ cert62 cert73 (by decide +kernel) checked62 checked73
/-- The coverage subtree at node 74; `checked74` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert74 : Certificate 183 1768 1145 := (.reject ⟨723, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked74 : Certificate.checkMask projection candidates clauses 9194973610593043228074342336964598999055838008590730752 778760563708878618222875929601575311660072057125765128 cert74 = true := by
  decide +kernel
/-- The coverage subtree at node 60; `checked60` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert60 : Certificate 183 1768 1145 := .split ⟨144, of_decide_eq_true rfl⟩ cert61 cert74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked60 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778760563708878618222875929601575311660072057125765128 cert60 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778760563708878618222875929601575311660072057125765128 9194973610593043228074342336964598999055838008590730752 778760563731179363421406552743111029932720418631745544 ⟨144, of_decide_eq_true rfl⟩ cert61 cert74 (by decide +kernel) checked61 checked74
/-- The coverage subtree at node 75; `checked75` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert75 : Certificate 183 1768 1145 := (.reject ⟨636, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked75 : Certificate.checkMask projection candidates clauses 9194973610570742567946403444057679146626841505026803200 778760563708878533152284199366959445816420199183712264 cert75 = true := by
  decide +kernel
/-- The coverage subtree at node 59; `checked59` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert59 : Certificate 183 1768 1145 := .split ⟨126, of_decide_eq_true rfl⟩ cert60 cert75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked59 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778760563708878533152284199366959445816420199183712264 cert59 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778760563708878533152284199366959445816420199183712264 9194973610570742567946403444057679146626841505026803200 778760563708878618222875929601575311660072057125765128 ⟨126, of_decide_eq_true rfl⟩ cert60 cert75 (by decide +kernel) checked60 checked75
/-- The coverage subtree at node 76; `checked76` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert76 : Certificate 183 1768 1145 := (.reject ⟨844, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked76 : Certificate.checkMask projection candidates clauses 9195020378623137071769194231737710201839818636926125568 778713795656483944258901681452312524759791209342337032 cert76 = true := by
  decide +kernel
/-- The coverage subtree at node 58; `checked58` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert58 : Certificate 183 1768 1145 := .split ⟨165, of_decide_eq_true rfl⟩ cert59 cert76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked58 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778713795656483944258901681452312524759791209342337032 cert58 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778713795656483944258901681452312524759791209342337032 9195020378623137071769194231737710201839818636926125568 778760563708878533152284199366959445816420199183712264 ⟨165, of_decide_eq_true rfl⟩ cert59 cert76 (by decide +kernel) checked59 checked76
/-- The coverage subtree at node 77; `checked77` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert77 : Certificate 183 1768 1145 := (.reject ⟨842, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked77 : Certificate.checkMask projection candidates clauses 9194996994596939777322502972780386741311504142005437952 778690411630286649812210422494989064231476714421649416 cert77 = true := by
  decide +kernel
/-- The coverage subtree at node 57; `checked57` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert57 : Certificate 183 1768 1145 := .split ⟨164, of_decide_eq_true rfl⟩ cert58 cert77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked57 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778690411630286649812210422494989064231476714421649416 cert57 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778690411630286649812210422494989064231476714421649416 9194996994596939777322502972780386741311504142005437952 778713795656483944258901681452312524759791209342337032 ⟨164, of_decide_eq_true rfl⟩ cert58 cert77 (by decide +kernel) checked58 checked77
/-- The coverage subtree at node 78; `checked78` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert78 : Certificate 183 1768 1145 := (.reject ⟨765, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked78 : Certificate.checkMask projection candidates clauses 9194973616279733253699651238056207158581170192615736832 778690405921295878988370898261845186433496168890662920 cert78 = true := by
  decide +kernel
/-- The coverage subtree at node 56; `checked56` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert56 : Certificate 183 1768 1145 := .split ⟨152, of_decide_eq_true rfl⟩ cert57 cert78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked56 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778690405921295878988370898261845186433496168890662920 cert56 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778690405921295878988370898261845186433496168890662920 9194973616279733253699651238056207158581170192615736832 778690411630286649812210422494989064231476714421649416 ⟨152, of_decide_eq_true rfl⟩ cert57 cert78 (by decide +kernel) checked57 checked78
/-- The coverage subtree at node 79; `checked79` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert79 : Certificate 183 1768 1145 := (.reject ⟨815, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked79 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084783104 778690405921295878988370898261845186433496168890630152 cert79 = true := by
  decide +kernel
/-- The coverage subtree at node 55; `checked55` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert55 : Certificate 183 1768 1145 := .split ⟨15, of_decide_eq_true rfl⟩ cert56 cert79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked55 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778690405921295878988370898261845186433496168890630152 cert55 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778690405921295878988370898261845186433496168890630152 9194973610570742482875811713823063280783189647084783104 778690405921295878988370898261845186433496168890662920 ⟨15, of_decide_eq_true rfl⟩ cert56 cert79 (by decide +kernel) checked56 checked79
/-- The coverage subtree at node 80; `checked80` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert80 : Certificate 183 1768 1145 := (.reject ⟨625, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked80 : Certificate.checkMask projection candidates clauses 9194973610570742493509635680102390264013646129327506944 778690405921295868354546931982518203203039686647873544 cert80 = true := by
  decide +kernel
/-- The coverage subtree at node 54; `checked54` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert54 : Certificate 183 1768 1145 := .split ⟨123, of_decide_eq_true rfl⟩ cert55 cert80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked54 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778690405921295868354546931982518203203039686647873544 cert54 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778690405921295868354546931982518203203039686647873544 9194973610570742493509635680102390264013646129327506944 778690405921295878988370898261845186433496168890630152 ⟨123, of_decide_eq_true rfl⟩ cert55 cert80 (by decide +kernel) checked55 checked80
/-- The coverage subtree at node 81; `checked81` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert81 : Certificate 183 1768 1145 := (.reject ⟨639, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked81 : Certificate.checkMask projection candidates clauses 9194973610570742823158178634761526744157797078852961792 778690405921295528072180011044054739828432254879662088 cert81 = true := by
  decide +kernel
/-- The coverage subtree at node 53; `checked53` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert53 : Certificate 183 1768 1145 := .split ⟨128, of_decide_eq_true rfl⟩ cert54 cert81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked53 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778690405921295528072180011044054739828432254879662088 cert53 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778690405921295528072180011044054739828432254879662088 9194973610570742823158178634761526744157797078852961792 778690405921295868354546931982518203203039686647873544 ⟨128, of_decide_eq_true rfl⟩ cert54 cert81 (by decide +kernel) checked54 checked81
/-- The coverage subtree at node 82; `checked82` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert82 : Certificate 183 1768 1145 := (.reject ⟨627, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked82 : Certificate.checkMask projection candidates clauses 9194973610570742488192723696962726772398417888206128640 778690405921295522755268027904391248213204013758283784 cert82 = true := by
  decide +kernel
/-- The coverage subtree at node 52; `checked52` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert52 : Certificate 183 1768 1145 := .split ⟨122, of_decide_eq_true rfl⟩ cert53 cert82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked52 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778690405921295522755268027904391248213204013758283784 cert52 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778690405921295522755268027904391248213204013758283784 9194973610570742488192723696962726772398417888206128640 778690405921295528072180011044054739828432254879662088 ⟨122, of_decide_eq_true rfl⟩ cert53 cert82 (by decide +kernel) checked53 checked82
/-- The coverage subtree at node 83; `checked83` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert83 : Certificate 183 1768 1145 := (.reject ⟨533, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked83 : Certificate.checkMask projection candidates clauses 9194973610570742482876136232376721707509972803105326592 778690405921295522754943509350732821486420857737707528 cert83 = true := by
  decide +kernel
/-- The coverage subtree at node 51; `checked51` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert51 : Certificate 183 1768 1145 := .split ⟨108, of_decide_eq_true rfl⟩ cert52 cert83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked51 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778690405921295522754943509350732821486420857737707528 cert51 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778690405921295522754943509350732821486420857737707528 9194973610570742482876136232376721707509972803105326592 778690405921295522755268027904391248213204013758283784 ⟨108, of_decide_eq_true rfl⟩ cert52 cert83 (by decide +kernel) checked52 checked83
/-- The coverage subtree at node 84; `checked84` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert84 : Certificate 183 1768 1145 := (.reject ⟨531, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked84 : Certificate.checkMask projection candidates clauses 9194973610570742482875973973099892494146581225095038464 778690405921295522754781250073903608123029279727419400 cert84 = true := by
  decide +kernel
/-- The coverage subtree at node 50; `checked50` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert50 : Certificate 183 1768 1145 := .split ⟨107, of_decide_eq_true rfl⟩ cert51 cert84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked50 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778690405921295522754781250073903608123029279727419400 cert50 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778690405921295522754781250073903608123029279727419400 9194973610570742482875973973099892494146581225095038464 778690405921295522754943509350732821486420857737707528 ⟨107, of_decide_eq_true rfl⟩ cert51 cert84 (by decide +kernel) checked51 checked84
/-- The coverage subtree at node 85; `checked85` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert85 : Certificate 183 1768 1145 := (.reject ⟨394, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked85 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823365512238093304378426880 778690405921295522754781250073601376668125622433742856 cert85 = true := by
  decide +kernel
/-- The coverage subtree at node 49; `checked49` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert49 : Certificate 183 1768 1145 := .split ⟨78, of_decide_eq_true rfl⟩ cert50 cert85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked49 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778690405921295522754781250073601376668125622433742856 cert49 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778690405921295522754781250073601376668125622433742856 9194973610570742482875811713823365512238093304378426880 778690405921295522754781250073903608123029279727419400 ⟨78, of_decide_eq_true rfl⟩ cert50 cert85 (by decide +kernel) checked50 checked85
/-- The coverage subtree at node 89; `checked89` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert89 : Certificate 183 1768 1145 := (.reject ⟨823, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked89 : Certificate.checkMask projection candidates clauses 9194974341321561148327270815665479638924699475051021824 778689675170476857303403277869599625280369177510543384 cert89 = true := by
  decide +kernel
/-- The coverage subtree at node 91; `checked91` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert91 : Certificate 183 1768 1145 := (.reject ⟨824, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked91 : Certificate.checkMask projection candidates clauses 9194974341321561148327270815665479638996757069088949760 778689675170477197585770198808063088582919015240826904 cert91 = true := by
  decide +kernel
/-- The coverage subtree at node 102; `checked102` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert102 : Certificate 183 1768 1145 := (.reject ⟨825, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked102 : Certificate.checkMask projection candidates clauses 9194974341321561488609637736603943102371364500857161216 778689857858181539658542379011062049178381519899590712 cert102 = true := by
  decide +kernel
/-- The coverage subtree at node 106; `checked106` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert106 : Certificate 183 1768 1145 := (.split ⟨82, of_decide_eq_true rfl⟩
(.reject ⟨829, of_decide_eq_true rfl⟩)
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1481, of_decide_eq_true rfl⟩)
(.accept ⟨1491, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1521, of_decide_eq_true rfl⟩)
(.accept ⟨1531, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1645, of_decide_eq_true rfl⟩)
(.accept ⟨1649, of_decide_eq_true rfl⟩))
(.reject ⟨875, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1482, of_decide_eq_true rfl⟩)
(.accept ⟨1492, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1522, of_decide_eq_true rfl⟩)
(.accept ⟨1532, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1646, of_decide_eq_true rfl⟩)
(.accept ⟨1650, of_decide_eq_true rfl⟩))
(.reject ⟨875, of_decide_eq_true rfl⟩)))))
(.reject ⟨606, of_decide_eq_true rfl⟩))
(.reject ⟨25, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨483, of_decide_eq_true rfl⟩)
(.split ⟨171, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.accept ⟨1715, of_decide_eq_true rfl⟩)
(.accept ⟨1716, of_decide_eq_true rfl⟩))
(.reject ⟨875, of_decide_eq_true rfl⟩))))))
(.reject ⟨530, of_decide_eq_true rfl⟩))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨757, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1661, of_decide_eq_true rfl⟩)
(.accept ⟨1671, of_decide_eq_true rfl⟩))
(.reject ⟨606, of_decide_eq_true rfl⟩))
(.reject ⟨25, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨483, of_decide_eq_true rfl⟩)
(.accept ⟨1723, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1662, of_decide_eq_true rfl⟩)
(.accept ⟨1672, of_decide_eq_true rfl⟩))
(.reject ⟨606, of_decide_eq_true rfl⟩))
(.reject ⟨25, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨483, of_decide_eq_true rfl⟩)
(.accept ⟨1724, of_decide_eq_true rfl⟩))))))
(.reject ⟨637, of_decide_eq_true rfl⟩)))
(.reject ⟨754, of_decide_eq_true rfl⟩)))
(.reject ⟨740, of_decide_eq_true rfl⟩))
(.reject ⟨532, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1483, of_decide_eq_true rfl⟩)
(.accept ⟨1493, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1523, of_decide_eq_true rfl⟩)
(.accept ⟨1533, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1484, of_decide_eq_true rfl⟩)
(.accept ⟨1494, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1524, of_decide_eq_true rfl⟩)
(.accept ⟨1534, of_decide_eq_true rfl⟩)))))
(.reject ⟨533, of_decide_eq_true rfl⟩))
(.reject ⟨530, of_decide_eq_true rfl⟩))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.reject ⟨387, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨757, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1663, of_decide_eq_true rfl⟩)
(.accept ⟨1673, of_decide_eq_true rfl⟩))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1664, of_decide_eq_true rfl⟩)
(.accept ⟨1674, of_decide_eq_true rfl⟩)))))
(.reject ⟨637, of_decide_eq_true rfl⟩)))
(.reject ⟨754, of_decide_eq_true rfl⟩))))
(.reject ⟨718, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩)))
(.reject ⟨599, of_decide_eq_true rfl⟩))
(.reject ⟨25, of_decide_eq_true rfl⟩))
(.reject ⟨484, of_decide_eq_true rfl⟩))))
(.reject ⟨386, of_decide_eq_true rfl⟩))))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.reject ⟨513, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1541, of_decide_eq_true rfl⟩)
(.accept ⟨1551, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1561, of_decide_eq_true rfl⟩)
(.accept ⟨1571, of_decide_eq_true rfl⟩)))
(.reject ⟨740, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1543, of_decide_eq_true rfl⟩)
(.accept ⟨1553, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1563, of_decide_eq_true rfl⟩)
(.accept ⟨1573, of_decide_eq_true rfl⟩))))
(.reject ⟨718, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩)))))
(.reject ⟨386, of_decide_eq_true rfl⟩))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1542, of_decide_eq_true rfl⟩)
(.accept ⟨1552, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1562, of_decide_eq_true rfl⟩)
(.accept ⟨1572, of_decide_eq_true rfl⟩)))
(.reject ⟨740, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1544, of_decide_eq_true rfl⟩)
(.accept ⟨1554, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1564, of_decide_eq_true rfl⟩)
(.accept ⟨1574, of_decide_eq_true rfl⟩))))
(.reject ⟨718, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩)))))
(.reject ⟨386, of_decide_eq_true rfl⟩))))))
(.reject ⟨533, of_decide_eq_true rfl⟩))
(.reject ⟨530, of_decide_eq_true rfl⟩))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.reject ⟨757, of_decide_eq_true rfl⟩))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨516, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.reject ⟨876, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨1701, of_decide_eq_true rfl⟩)
(.accept ⟨1704, of_decide_eq_true rfl⟩))
(.reject ⟨740, of_decide_eq_true rfl⟩))
(.reject ⟨532, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨1702, of_decide_eq_true rfl⟩)
(.accept ⟨1705, of_decide_eq_true rfl⟩)))
(.reject ⟨718, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩)))))
(.reject ⟨386, of_decide_eq_true rfl⟩))))
(.reject ⟨637, of_decide_eq_true rfl⟩))))
(.reject ⟨483, of_decide_eq_true rfl⟩))
(.reject ⟨830, of_decide_eq_true rfl⟩)))))
(.reject ⟨606, of_decide_eq_true rfl⟩))
(.reject ⟨27, of_decide_eq_true rfl⟩)))))
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨691, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨692, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨424, of_decide_eq_true rfl⟩)
(.split ⟨175, of_decide_eq_true rfl⟩
(.reject ⟨195, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨218, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.reject ⟨426, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨693, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨433, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨696, of_decide_eq_true rfl⟩)
(.split ⟨177, of_decide_eq_true rfl⟩
(.reject ⟨697, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨699, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨700, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1485, of_decide_eq_true rfl⟩)
(.accept ⟨1495, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1525, of_decide_eq_true rfl⟩)
(.accept ⟨1535, of_decide_eq_true rfl⟩)))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1486, of_decide_eq_true rfl⟩)
(.accept ⟨1496, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1526, of_decide_eq_true rfl⟩)
(.accept ⟨1536, of_decide_eq_true rfl⟩)))))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.reject ⟨513, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨497, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨737, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1545, of_decide_eq_true rfl⟩)
(.accept ⟨1555, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1565, of_decide_eq_true rfl⟩)
(.accept ⟨1575, of_decide_eq_true rfl⟩)))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1546, of_decide_eq_true rfl⟩)
(.accept ⟨1556, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1566, of_decide_eq_true rfl⟩)
(.accept ⟨1576, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨533, of_decide_eq_true rfl⟩))
(.reject ⟨530, of_decide_eq_true rfl⟩))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.reject ⟨387, of_decide_eq_true rfl⟩))
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨757, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1665, of_decide_eq_true rfl⟩)
(.accept ⟨1675, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1666, of_decide_eq_true rfl⟩)
(.accept ⟨1676, of_decide_eq_true rfl⟩))))
(.reject ⟨754, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.reject ⟨513, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨497, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨516, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨737, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨1703, of_decide_eq_true rfl⟩)
(.accept ⟨1706, of_decide_eq_true rfl⟩))
(.reject ⟨830, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨637, of_decide_eq_true rfl⟩))))
(.reject ⟨827, of_decide_eq_true rfl⟩))
(.reject ⟨719, of_decide_eq_true rfl⟩)))
(.reject ⟨718, of_decide_eq_true rfl⟩))))))))
(.reject ⟨173, of_decide_eq_true rfl⟩))))
(.reject ⟨591, of_decide_eq_true rfl⟩))
(.reject ⟨526, of_decide_eq_true rfl⟩))
(.reject ⟨490, of_decide_eq_true rfl⟩)))
(.reject ⟨73, of_decide_eq_true rfl⟩)))))))
(.reject ⟨599, of_decide_eq_true rfl⟩))
(.reject ⟨25, of_decide_eq_true rfl⟩))
(.reject ⟨484, of_decide_eq_true rfl⟩))))
(.reject ⟨386, of_decide_eq_true rfl⟩))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨684, of_decide_eq_true rfl⟩)))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨200, of_decide_eq_true rfl⟩))
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨204, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨205, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨206, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨207, of_decide_eq_true rfl⟩)
(.split ⟨100, of_decide_eq_true rfl⟩
(.reject ⟨208, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨209, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨210, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨211, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.reject ⟨212, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨219, of_decide_eq_true rfl⟩)
(.split ⟨165, of_decide_eq_true rfl⟩
(.reject ⟨220, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨424, of_decide_eq_true rfl⟩)
(.split ⟨175, of_decide_eq_true rfl⟩
(.reject ⟨195, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨218, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨433, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨538, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1487, of_decide_eq_true rfl⟩)
(.accept ⟨1497, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1527, of_decide_eq_true rfl⟩)
(.accept ⟨1537, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1647, of_decide_eq_true rfl⟩)
(.accept ⟨1651, of_decide_eq_true rfl⟩))
(.reject ⟨875, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1488, of_decide_eq_true rfl⟩)
(.accept ⟨1498, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1528, of_decide_eq_true rfl⟩)
(.accept ⟨1538, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1648, of_decide_eq_true rfl⟩)
(.accept ⟨1652, of_decide_eq_true rfl⟩))
(.reject ⟨875, of_decide_eq_true rfl⟩)))
(.reject ⟨868, of_decide_eq_true rfl⟩))
(.reject ⟨772, of_decide_eq_true rfl⟩))
(.reject ⟨765, of_decide_eq_true rfl⟩))
(.reject ⟨642, of_decide_eq_true rfl⟩))
(.reject ⟨449, of_decide_eq_true rfl⟩))
(.reject ⟨58, of_decide_eq_true rfl⟩))
(.reject ⟨441, of_decide_eq_true rfl⟩))
(.reject ⟨413, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨401, of_decide_eq_true rfl⟩))
(.reject ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨305, of_decide_eq_true rfl⟩))
(.reject ⟨44, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩)))))
(.reject ⟨25, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨483, of_decide_eq_true rfl⟩)
(.split ⟨171, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.accept ⟨1717, of_decide_eq_true rfl⟩)
(.accept ⟨1718, of_decide_eq_true rfl⟩))
(.reject ⟨875, of_decide_eq_true rfl⟩))))))
(.reject ⟨530, of_decide_eq_true rfl⟩))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨757, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1667, of_decide_eq_true rfl⟩)
(.accept ⟨1677, of_decide_eq_true rfl⟩))
(.reject ⟨25, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨483, of_decide_eq_true rfl⟩)
(.accept ⟨1725, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1668, of_decide_eq_true rfl⟩)
(.accept ⟨1678, of_decide_eq_true rfl⟩))
(.reject ⟨25, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨483, of_decide_eq_true rfl⟩)
(.accept ⟨1726, of_decide_eq_true rfl⟩)))
(.reject ⟨868, of_decide_eq_true rfl⟩))
(.reject ⟨772, of_decide_eq_true rfl⟩))
(.reject ⟨765, of_decide_eq_true rfl⟩))
(.reject ⟨642, of_decide_eq_true rfl⟩))
(.reject ⟨58, of_decide_eq_true rfl⟩))
(.reject ⟨441, of_decide_eq_true rfl⟩))
(.reject ⟨413, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨401, of_decide_eq_true rfl⟩))
(.reject ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨305, of_decide_eq_true rfl⟩))
(.reject ⟨44, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩))))))
(.reject ⟨637, of_decide_eq_true rfl⟩)))
(.reject ⟨754, of_decide_eq_true rfl⟩)))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.reject ⟨513, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨737, of_decide_eq_true rfl⟩)
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1547, of_decide_eq_true rfl⟩)
(.accept ⟨1557, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1567, of_decide_eq_true rfl⟩)
(.accept ⟨1577, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1548, of_decide_eq_true rfl⟩)
(.accept ⟨1558, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1568, of_decide_eq_true rfl⟩)
(.accept ⟨1578, of_decide_eq_true rfl⟩)))
(.reject ⟨868, of_decide_eq_true rfl⟩))
(.reject ⟨772, of_decide_eq_true rfl⟩))
(.reject ⟨765, of_decide_eq_true rfl⟩))
(.reject ⟨642, of_decide_eq_true rfl⟩))
(.reject ⟨449, of_decide_eq_true rfl⟩))
(.reject ⟨58, of_decide_eq_true rfl⟩))
(.reject ⟨441, of_decide_eq_true rfl⟩))
(.reject ⟨413, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨401, of_decide_eq_true rfl⟩))
(.reject ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨305, of_decide_eq_true rfl⟩))
(.reject ⟨44, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩)))))
(.reject ⟨530, of_decide_eq_true rfl⟩))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.reject ⟨757, of_decide_eq_true rfl⟩)))))
(.reject ⟨25, of_decide_eq_true rfl⟩))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩)))
(.reject ⟨196, of_decide_eq_true rfl⟩))
(.reject ⟨691, of_decide_eq_true rfl⟩))
(.reject ⟨532, of_decide_eq_true rfl⟩))
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨201, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨696, of_decide_eq_true rfl⟩)
(.split ⟨177, of_decide_eq_true rfl⟩
(.reject ⟨697, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1489, of_decide_eq_true rfl⟩)
(.accept ⟨1499, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1529, of_decide_eq_true rfl⟩)
(.accept ⟨1539, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1490, of_decide_eq_true rfl⟩)
(.accept ⟨1500, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1530, of_decide_eq_true rfl⟩)
(.accept ⟨1540, of_decide_eq_true rfl⟩)))
(.reject ⟨868, of_decide_eq_true rfl⟩))
(.reject ⟨772, of_decide_eq_true rfl⟩))
(.reject ⟨765, of_decide_eq_true rfl⟩))
(.reject ⟨642, of_decide_eq_true rfl⟩))
(.reject ⟨449, of_decide_eq_true rfl⟩))
(.reject ⟨58, of_decide_eq_true rfl⟩))
(.reject ⟨441, of_decide_eq_true rfl⟩))
(.reject ⟨413, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨401, of_decide_eq_true rfl⟩))
(.reject ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨305, of_decide_eq_true rfl⟩))
(.reject ⟨44, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩)))))
(.reject ⟨533, of_decide_eq_true rfl⟩))
(.reject ⟨530, of_decide_eq_true rfl⟩))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.reject ⟨387, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨757, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1669, of_decide_eq_true rfl⟩)
(.accept ⟨1679, of_decide_eq_true rfl⟩))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1670, of_decide_eq_true rfl⟩)
(.accept ⟨1680, of_decide_eq_true rfl⟩))
(.reject ⟨868, of_decide_eq_true rfl⟩))
(.reject ⟨772, of_decide_eq_true rfl⟩))
(.reject ⟨765, of_decide_eq_true rfl⟩))
(.reject ⟨642, of_decide_eq_true rfl⟩))
(.reject ⟨58, of_decide_eq_true rfl⟩))
(.reject ⟨441, of_decide_eq_true rfl⟩))
(.reject ⟨413, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨401, of_decide_eq_true rfl⟩))
(.reject ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨305, of_decide_eq_true rfl⟩))
(.reject ⟨44, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩))))))
(.reject ⟨637, of_decide_eq_true rfl⟩)))
(.reject ⟨754, of_decide_eq_true rfl⟩)))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.reject ⟨513, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨737, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1549, of_decide_eq_true rfl⟩)
(.accept ⟨1559, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1569, of_decide_eq_true rfl⟩)
(.accept ⟨1579, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1550, of_decide_eq_true rfl⟩)
(.accept ⟨1560, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1570, of_decide_eq_true rfl⟩)
(.accept ⟨1580, of_decide_eq_true rfl⟩)))
(.reject ⟨868, of_decide_eq_true rfl⟩))
(.reject ⟨772, of_decide_eq_true rfl⟩))
(.reject ⟨765, of_decide_eq_true rfl⟩))
(.reject ⟨642, of_decide_eq_true rfl⟩))
(.reject ⟨449, of_decide_eq_true rfl⟩))
(.reject ⟨58, of_decide_eq_true rfl⟩))
(.reject ⟨441, of_decide_eq_true rfl⟩))
(.reject ⟨413, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨401, of_decide_eq_true rfl⟩))
(.reject ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨305, of_decide_eq_true rfl⟩))
(.reject ⟨44, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩)))))
(.reject ⟨533, of_decide_eq_true rfl⟩))
(.reject ⟨530, of_decide_eq_true rfl⟩))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.reject ⟨757, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨149, of_decide_eq_true rfl⟩
(.reject ⟨387, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨516, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1707, of_decide_eq_true rfl⟩)
(.reject ⟨830, of_decide_eq_true rfl⟩))
(.reject ⟨772, of_decide_eq_true rfl⟩))
(.reject ⟨765, of_decide_eq_true rfl⟩)))
(.reject ⟨642, of_decide_eq_true rfl⟩))
(.reject ⟨449, of_decide_eq_true rfl⟩))
(.reject ⟨58, of_decide_eq_true rfl⟩))
(.reject ⟨441, of_decide_eq_true rfl⟩))
(.reject ⟨413, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨401, of_decide_eq_true rfl⟩))
(.reject ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨305, of_decide_eq_true rfl⟩))
(.reject ⟨44, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩)))))))))))))
(.reject ⟨718, of_decide_eq_true rfl⟩))))
(.reject ⟨25, of_decide_eq_true rfl⟩))
(.reject ⟨484, of_decide_eq_true rfl⟩))))
(.reject ⟨386, of_decide_eq_true rfl⟩)))))
(.reject ⟨568, of_decide_eq_true rfl⟩))
(.reject ⟨746, of_decide_eq_true rfl⟩))
(.reject ⟨180, of_decide_eq_true rfl⟩))
(.reject ⟨846, of_decide_eq_true rfl⟩))
(.reject ⟨845, of_decide_eq_true rfl⟩))
(.reject ⟨827, of_decide_eq_true rfl⟩))
(.reject ⟨719, of_decide_eq_true rfl⟩))
(.reject ⟨597, of_decide_eq_true rfl⟩))
(.reject ⟨591, of_decide_eq_true rfl⟩)))
(.reject ⟨510, of_decide_eq_true rfl⟩))
(.reject ⟨490, of_decide_eq_true rfl⟩)))
(.reject ⟨73, of_decide_eq_true rfl⟩))))))))
(.reject ⟨215, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨171, of_decide_eq_true rfl⟩)))))
(.reject ⟨69, of_decide_eq_true rfl⟩)))
(.reject ⟨191, of_decide_eq_true rfl⟩))
(.reject ⟨64, of_decide_eq_true rfl⟩)))
(.reject ⟨857, of_decide_eq_true rfl⟩)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked106 : Certificate.checkMask projection candidates clauses 9194974524009266154972502512064547191906741957848729088 778689675170563985581609363797104583542506595570223160 cert106 = true := by
  decide +kernel
/-- The coverage subtree at node 107; `checked107` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert107 : Certificate 183 1768 1145 := (.reject ⟨812, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked107 : Certificate.checkMask projection candidates clauses 9194974524009353267258434272311193815806244490510861824 778689675170476873295677603550457959643004062908090424 cert107 = true := by
  decide +kernel
/-- The coverage subtree at node 105; `checked105` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert105 : Certificate 183 1768 1145 := .split ⟨136, of_decide_eq_true rfl⟩ cert106 cert107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked105 : Certificate.checkMask projection candidates clauses 9194974524009266154972502512064547191906741957848729088 778689675170476873295677603550457959643004062908090424 cert105 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194974524009266154972502512064547191906741957848729088 778689675170476873295677603550457959643004062908090424 9194974524009353267258434272311193815806244490510861824 778689675170563985581609363797104583542506595570223160 ⟨136, of_decide_eq_true rfl⟩ cert106 cert107 (by decide +kernel) checked106 checked107
/-- The coverage subtree at node 108; `checked108` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert108 : Certificate 183 1768 1145 := (.reject ⟨35, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked108 : Certificate.checkMask projection candidates clauses 9194974524009266154972502512064547191906741957848731136 778689675170476873295677603550457959643004062908088376 cert108 = true := by
  decide +kernel
/-- The coverage subtree at node 104; `checked104` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert104 : Certificate 183 1768 1145 := .split ⟨11, of_decide_eq_true rfl⟩ cert105 cert108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked104 : Certificate.checkMask projection candidates clauses 9194974524009266154972502512064547191906741957848729088 778689675170476873295677603550457959643004062908088376 cert104 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194974524009266154972502512064547191906741957848729088 778689675170476873295677603550457959643004062908088376 9194974524009266154972502512064547191906741957848731136 778689675170476873295677603550457959643004062908090424 ⟨11, of_decide_eq_true rfl⟩ cert105 cert108 (by decide +kernel) checked105 checked108
/-- The coverage subtree at node 109; `checked109` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert109 : Certificate 183 1768 1145 := (.reject ⟨810, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked109 : Certificate.checkMask projection candidates clauses 9194974524009266154972502512064547191906741957848794624 778689675170476873295677603550457959643004062908022840 cert109 = true := by
  decide +kernel
/-- The coverage subtree at node 103; `checked103` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert103 : Certificate 183 1768 1145 := .split ⟨16, of_decide_eq_true rfl⟩ cert104 cert109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked103 : Certificate.checkMask projection candidates clauses 9194974524009266154972502512064547191906741957848729088 778689675170476873295677603550457959643004062908022840 cert103 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194974524009266154972502512064547191906741957848729088 778689675170476873295677603550457959643004062908022840 9194974524009266154972502512064547191906741957848794624 778689675170476873295677603550457959643004062908088376 ⟨16, of_decide_eq_true rfl⟩ cert104 cert109 (by decide +kernel) checked104 checked109
/-- The coverage subtree at node 101; `checked101` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert101 : Certificate 183 1768 1145 := .split ⟨157, of_decide_eq_true rfl⟩ cert102 cert103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked101 : Certificate.checkMask projection candidates clauses 9194974341321561488609637736603943102371364500857161216 778689675170476873295677603550457959643004062908022840 cert101 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194974341321561488609637736603943102371364500857161216 778689675170476873295677603550457959643004062908022840 9194974524009266154972502512064547191906741957848729088 778689857858181539658542379011062049178381519899590712 ⟨157, of_decide_eq_true rfl⟩ cert102 cert103 (by decide +kernel) checked102 checked103
/-- The coverage subtree at node 110; `checked110` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert110 : Certificate 183 1768 1145 := (.reject ⟨626, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked110 : Certificate.checkMask projection candidates clauses 9194974341321561493926549719743606593986592741978539520 778689675170476867978765620410794468027775821786644536 cert110 = true := by
  decide +kernel
/-- The coverage subtree at node 100; `checked100` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert100 : Certificate 183 1768 1145 := .split ⟨122, of_decide_eq_true rfl⟩ cert101 cert110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked100 : Certificate.checkMask projection candidates clauses 9194974341321561488609637736603943102371364500857161216 778689675170476867978765620410794468027775821786644536 cert100 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194974341321561488609637736603943102371364500857161216 778689675170476867978765620410794468027775821786644536 9194974341321561493926549719743606593986592741978539520 778689675170476873295677603550457959643004062908022840 ⟨122, of_decide_eq_true rfl⟩ cert101 cert110 (by decide +kernel) checked101 checked110
/-- The coverage subtree at node 111; `checked111` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert111 : Certificate 183 1768 1145 := (.reject ⟨622, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked111 : Certificate.checkMask projection candidates clauses 9194974341321561499243461702883270085601820983099917824 778689675170476857344941654131467484797319339543887928 cert111 = true := by
  decide +kernel
/-- The coverage subtree at node 99; `checked99` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert99 : Certificate 183 1768 1145 := .split ⟨123, of_decide_eq_true rfl⟩ cert100 cert111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked99 : Certificate.checkMask projection candidates clauses 9194974341321561488609637736603943102371364500857161216 778689675170476857344941654131467484797319339543887928 cert99 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194974341321561488609637736603943102371364500857161216 778689675170476857344941654131467484797319339543887928 9194974341321561499243461702883270085601820983099917824 778689675170476867978765620410794468027775821786644536 ⟨123, of_decide_eq_true rfl⟩ cert100 cert111 (by decide +kernel) checked100 checked111
/-- The coverage subtree at node 112; `checked112` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert112 : Certificate 183 1768 1145 := (.reject ⟨418, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked112 : Certificate.checkMask projection candidates clauses 9194974341321561488609637737841883141656744775756285440 778689675170476857344941652893527445511939064644763704 cert112 = true := by
  decide +kernel
/-- The coverage subtree at node 98; `checked98` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert98 : Certificate 183 1768 1145 := .split ⟨90, of_decide_eq_true rfl⟩ cert99 cert112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked98 : Certificate.checkMask projection candidates clauses 9194974341321561488609637736603943102371364500857161216 778689675170476857344941652893527445511939064644763704 cert98 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194974341321561488609637736603943102371364500857161216 778689675170476857344941652893527445511939064644763704 9194974341321561488609637737841883141656744775756285440 778689675170476857344941654131467484797319339543887928 ⟨90, of_decide_eq_true rfl⟩ cert99 cert112 (by decide +kernel) checked99 checked112
/-- The coverage subtree at node 113; `checked113` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert113 : Certificate 183 1768 1145 := (.reject ⟨393, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked113 : Certificate.checkMask projection candidates clauses 9194974341321561488609637736604245333826268158150837760 778689675170476857344941652893225214057035407351087160 cert113 = true := by
  decide +kernel
/-- The coverage subtree at node 97; `checked97` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert97 : Certificate 183 1768 1145 := .split ⟨78, of_decide_eq_true rfl⟩ cert98 cert113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked97 : Certificate.checkMask projection candidates clauses 9194974341321561488609637736603943102371364500857161216 778689675170476857344941652893225214057035407351087160 cert97 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194974341321561488609637736603943102371364500857161216 778689675170476857344941652893225214057035407351087160 9194974341321561488609637736604245333826268158150837760 778689675170476857344941652893527445511939064644763704 ⟨78, of_decide_eq_true rfl⟩ cert98 cert113 (by decide +kernel) checked98 checked113
/-- The coverage subtree at node 114; `checked114` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert114 : Certificate 183 1768 1145 := (.reject ⟨396, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked114 : Certificate.checkMask projection candidates clauses 9194974341321561488609637736604547565281171815444514304 778689675170476857344941652892620751147228092763734072 cert114 = true := by
  decide +kernel
/-- The coverage subtree at node 96; `checked96` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert96 : Certificate 183 1768 1145 := .split ⟨79, of_decide_eq_true rfl⟩ cert97 cert114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked96 : Certificate.checkMask projection candidates clauses 9194974341321561488609637736603943102371364500857161216 778689675170476857344941652892620751147228092763734072 cert96 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194974341321561488609637736603943102371364500857161216 778689675170476857344941652892620751147228092763734072 9194974341321561488609637736604547565281171815444514304 778689675170476857344941652893225214057035407351087160 ⟨79, of_decide_eq_true rfl⟩ cert97 cert114 (by decide +kernel) checked97 checked114
/-- The coverage subtree at node 115; `checked115` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert115 : Certificate 183 1768 1145 := (.reject ⟨17, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked115 : Certificate.checkMask projection candidates clauses 9194974341321561488609637736603943102371364500857161248 778689675170476857344941652892620751147228092763734040 cert115 = true := by
  decide +kernel
/-- The coverage subtree at node 95; `checked95` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert95 : Certificate 183 1768 1145 := .split ⟨5, of_decide_eq_true rfl⟩ cert96 cert115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked95 : Certificate.checkMask projection candidates clauses 9194974341321561488609637736603943102371364500857161216 778689675170476857344941652892620751147228092763734040 cert95 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194974341321561488609637736603943102371364500857161216 778689675170476857344941652892620751147228092763734040 9194974341321561488609637736603943102371364500857161248 778689675170476857344941652892620751147228092763734072 ⟨5, of_decide_eq_true rfl⟩ cert96 cert115 (by decide +kernel) checked96 checked115
/-- The coverage subtree at node 116; `checked116` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert116 : Certificate 183 1768 1145 := (.reject ⟨128, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked116 : Certificate.checkMask projection candidates clauses 9194974341321561488609637736603943102371364505152128512 778689675170476857344941652892620751147228088468766744 cert116 = true := by
  decide +kernel
/-- The coverage subtree at node 94; `checked94` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert94 : Certificate 183 1768 1145 := .split ⟨32, of_decide_eq_true rfl⟩ cert95 cert116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked94 : Certificate.checkMask projection candidates clauses 9194974341321561488609637736603943102371364500857161216 778689675170476857344941652892620751147228088468766744 cert94 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194974341321561488609637736603943102371364500857161216 778689675170476857344941652892620751147228088468766744 9194974341321561488609637736603943102371364505152128512 778689675170476857344941652892620751147228092763734040 ⟨32, of_decide_eq_true rfl⟩ cert95 cert116 (by decide +kernel) checked95 checked116
/-- The coverage subtree at node 117; `checked117` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert117 : Certificate 183 1768 1145 := (.reject ⟨579, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked117 : Certificate.checkMask projection candidates clauses 9194974341321561488651176111472221723399608471490921984 778689675170476857303403278024342130118984117835005976 cert117 = true := by
  decide +kernel
/-- The coverage subtree at node 93; `checked93` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert93 : Certificate 183 1768 1145 := .split ⟨115, of_decide_eq_true rfl⟩ cert94 cert117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked93 : Certificate.checkMask projection candidates clauses 9194974341321561488609637736603943102371364500857161216 778689675170476857303403278024342130118984117835005976 cert93 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194974341321561488609637736603943102371364500857161216 778689675170476857303403278024342130118984117835005976 9194974341321561488651176111472221723399608471490921984 778689675170476857344941652892620751147228088468766744 ⟨115, of_decide_eq_true rfl⟩ cert94 cert117 (by decide +kernel) checked94 checked117
/-- The coverage subtree at node 118; `checked118` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert118 : Certificate 183 1768 1145 := (.reject ⟨412, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked118 : Certificate.checkMask projection candidates clauses 9194974341321561488609637736758685607282037035219551744 778689675170476857303403277869599625208311583472615448 cert118 = true := by
  decide +kernel
/-- The coverage subtree at node 92; `checked92` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert92 : Certificate 183 1768 1145 := .split ⟨87, of_decide_eq_true rfl⟩ cert93 cert118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked92 : Certificate.checkMask projection candidates clauses 9194974341321561488609637736603943102371364500857161216 778689675170476857303403277869599625208311583472615448 cert92 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194974341321561488609637736603943102371364500857161216 778689675170476857303403277869599625208311583472615448 9194974341321561488609637736758685607282037035219551744 778689675170476857303403278024342130118984117835005976 ⟨87, of_decide_eq_true rfl⟩ cert93 cert118 (by decide +kernel) checked93 checked118
/-- The coverage subtree at node 90; `checked90` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert90 : Certificate 183 1768 1145 := .split ⟨128, of_decide_eq_true rfl⟩ cert91 cert92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked90 : Certificate.checkMask projection candidates clauses 9194974341321561148327270815665479638996757069088949760 778689675170476857303403277869599625208311583472615448 cert90 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194974341321561148327270815665479638996757069088949760 778689675170476857303403277869599625208311583472615448 9194974341321561488609637736603943102371364500857161216 778689675170477197585770198808063088582919015240826904 ⟨128, of_decide_eq_true rfl⟩ cert91 cert92 (by decide +kernel) checked91 checked92
/-- The coverage subtree at node 88; `checked88` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert88 : Certificate 183 1768 1145 := .split ⟨56, of_decide_eq_true rfl⟩ cert89 cert90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked88 : Certificate.checkMask projection candidates clauses 9194974341321561148327270815665479638924699475051021824 778689675170476857303403277869599625208311583472615448 cert88 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194974341321561148327270815665479638924699475051021824 778689675170476857303403277869599625208311583472615448 9194974341321561148327270815665479638996757069088949760 778689675170476857303403277869599625280369177510543384 ⟨56, of_decide_eq_true rfl⟩ cert89 cert90 (by decide +kernel) checked89 checked90
/-- The coverage subtree at node 119; `checked119` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert119 : Certificate 183 1768 1145 := (.reject ⟨527, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked119 : Certificate.checkMask projection candidates clauses 9194974341321561148327351945303894245606395264056165888 778689675170476857303322148231185018526615794467471384 cert119 = true := by
  decide +kernel
/-- The coverage subtree at node 87; `checked87` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert87 : Certificate 183 1768 1145 := .split ⟨106, of_decide_eq_true rfl⟩ cert88 cert119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked87 : Certificate.checkMask projection candidates clauses 9194974341321561148327270815665479638924699475051021824 778689675170476857303322148231185018526615794467471384 cert87 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194974341321561148327270815665479638924699475051021824 778689675170476857303322148231185018526615794467471384 9194974341321561148327351945303894245606395264056165888 778689675170476857303403277869599625208311583472615448 ⟨106, of_decide_eq_true rfl⟩ cert88 cert119 (by decide +kernel) checked88 checked119
/-- The coverage subtree at node 120; `checked120` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert120 : Certificate 183 1768 1145 := (.reject ⟨15, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked120 : Certificate.checkMask projection candidates clauses 9194974341321561148327270815665479638924699475051021840 778689675170476857303322148231185018526615794467471368 cert120 = true := by
  decide +kernel
/-- The coverage subtree at node 86; `checked86` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert86 : Certificate 183 1768 1145 := .split ⟨4, of_decide_eq_true rfl⟩ cert87 cert120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked86 : Certificate.checkMask projection candidates clauses 9194974341321561148327270815665479638924699475051021824 778689675170476857303322148231185018526615794467471368 cert86 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194974341321561148327270815665479638924699475051021824 778689675170476857303322148231185018526615794467471368 9194974341321561148327270815665479638924699475051021840 778689675170476857303322148231185018526615794467471384 ⟨4, of_decide_eq_true rfl⟩ cert87 cert120 (by decide +kernel) checked87 checked120
/-- The coverage subtree at node 48; `checked48` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert48 : Certificate 183 1768 1145 := .split ⟨159, of_decide_eq_true rfl⟩ cert49 cert86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked48 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778689675170476857303322148231185018526615794467471368 cert48 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 778689675170476857303322148231185018526615794467471368 9194974341321561148327270815665479638924699475051021824 778690405921295522754781250073601376668125622433742856 ⟨159, of_decide_eq_true rfl⟩ cert49 cert86 (by decide +kernel) checked49 checked86
/-- The coverage subtree at node 121; `checked121` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert121 : Certificate 183 1768 1145 := (.reject ⟨880, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked121 : Certificate.checkMask projection candidates clauses 9961221381003686912054985227398217872592559208176551424 12441904737532428124148634656030426717246233375670280 cert121 = true := by
  decide +kernel
/-- The coverage subtree at node 47; `checked47` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert47 : Certificate 183 1768 1145 := .split ⟨179, of_decide_eq_true rfl⟩ cert48 cert121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked47 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 12441904737532428124148634656030426717246233375670280 cert47 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 12441904737532428124148634656030426717246233375670280 9961221381003686912054985227398217872592559208176551424 778689675170476857303322148231185018526615794467471368 ⟨179, of_decide_eq_true rfl⟩ cert48 cert121 (by decide +kernel) checked48 checked121
/-- The coverage subtree at node 122; `checked122` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert122 : Certificate 183 1768 1145 := (.reject ⟨819, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked122 : Certificate.checkMask projection candidates clauses 9194973610570753371911553183853894108770627463667516928 12441904737521539088407164625199598729808416792903688 cert122 = true := by
  decide +kernel
/-- The coverage subtree at node 46; `checked46` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert46 : Certificate 183 1768 1145 := .split ⟨133, of_decide_eq_true rfl⟩ cert47 cert122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked46 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 12441904737521539088407164625199598729808416792903688 cert46 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 12441904737521539088407164625199598729808416792903688 9194973610570753371911553183853894108770627463667516928 12441904737532428124148634656030426717246233375670280 ⟨133, of_decide_eq_true rfl⟩ cert47 cert122 (by decide +kernel) checked47 checked122
/-- The coverage subtree at node 123; `checked123` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert123 : Certificate 183 1768 1145 := (.reject ⟨707, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked123 : Certificate.checkMask projection candidates clauses 9194973610572136279450719877769409263175230169678874112 12441904736127742513499000678853616337767894198779912 cert123 = true := by
  decide +kernel
/-- The coverage subtree at node 45; `checked45` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert45 : Certificate 183 1768 1145 := .split ⟨140, of_decide_eq_true rfl⟩ cert46 cert123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked45 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 12441904736127742513499000678853616337767894198779912 cert45 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 12441904736127742513499000678853616337767894198779912 9194973610572136279450719877769409263175230169678874112 12441904737521539088407164625199598729808416792903688 ⟨140, of_decide_eq_true rfl⟩ cert46 cert123 (by decide +kernel) checked46 checked123
/-- The coverage subtree at node 124; `checked124` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert124 : Certificate 183 1768 1145 := (.reject ⟨777, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked124 : Certificate.checkMask projection candidates clauses 9194973656242668649466527907688214303167034011332642304 12441859064201575922782806813702593953923529950887944 cert124 = true := by
  decide +kernel
/-- The coverage subtree at node 44; `checked44` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert44 : Certificate 183 1768 1145 := .split ⟨155, of_decide_eq_true rfl⟩ cert45 cert124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked44 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 12441859064201575922782806813702593953923529950887944 cert44 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 12441859064201575922782806813702593953923529950887944 9194973656242668649466527907688214303167034011332642304 12441904736127742513499000678853616337767894198779912 ⟨155, of_decide_eq_true rfl⟩ cert45 cert124 (by decide +kernel) checked45 checked124
/-- The coverage subtree at node 125; `checked125` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert125 : Certificate 183 1768 1145 := (.reject ⟨133, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked125 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189655674684928 12441859064201575922782806813702593953923521360953352 cert125 = true := by
  decide +kernel
/-- The coverage subtree at node 43; `checked43` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert43 : Certificate 183 1768 1145 := .split ⟨33, of_decide_eq_true rfl⟩ cert44 cert125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked43 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 12441859064201575922782806813702593953923521360953352 cert43 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 12441859064201575922782806813702593953923521360953352 9194973610570742482875811713823063280783189655674684928 12441859064201575922782806813702593953923529950887944 ⟨33, of_decide_eq_true rfl⟩ cert44 cert125 (by decide +kernel) checked44 checked125
/-- The coverage subtree at node 126; `checked126` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert126 : Certificate 183 1768 1145 := (.reject ⟨398, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked126 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713824272206602804276259456512 12441859064201575922782806812493668134308892186247176 cert126 = true := by
  decide +kernel
/-- The coverage subtree at node 42; `checked42` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert42 : Certificate 183 1768 1145 := .split ⟨80, of_decide_eq_true rfl⟩ cert43 cert126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked42 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 12441859064201575922782806812493668134308892186247176 cert42 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 12441859064201575922782806812493668134308892186247176 9194973610570742482875811713824272206602804276259456512 12441859064201575922782806813702593953923521360953352 ⟨80, of_decide_eq_true rfl⟩ cert43 cert126 (by decide +kernel) checked43 checked126
/-- The coverage subtree at node 127; `checked127` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert127 : Certificate 183 1768 1145 := (.reject ⟨869, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked127 : Certificate.checkMask projection candidates clauses 9206946231983757239581736299972675071280211046476809728 469237651186819216858220662881877637287492794187784 cert127 = true := by
  decide +kernel
/-- The coverage subtree at node 41; `checked41` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert41 : Certificate 183 1768 1145 := .split ⟨173, of_decide_eq_true rfl⟩ cert42 cert127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked41 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 469237651186819216858220662881877637287492794187784 cert41 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 469237651186819216858220662881877637287492794187784 9206946231983757239581736299972675071280211046476809728 12441859064201575922782806812493668134308892186247176 ⟨173, of_decide_eq_true rfl⟩ cert42 cert127 (by decide +kernel) checked42 checked127
/-- The coverage subtree at node 128; `checked128` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert128 : Certificate 183 1768 1145 := (.reject ⟨852, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked128 : Certificate.checkMask projection candidates clauses 9195347754989899194022871857140238649236221565815752192 95093232030108069798077345706509184255574063185928 cert128 = true := by
  decide +kernel
/-- The coverage subtree at node 40; `checked40` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert40 : Certificate 183 1768 1145 := .split ⟨168, of_decide_eq_true rfl⟩ cert41 cert128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked40 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 95093232030108069798077345706509184255574063185928 cert40 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 95093232030108069798077345706509184255574063185928 9195347754989899194022871857140238649236221565815752192 469237651186819216858220662881877637287492794187784 ⟨168, of_decide_eq_true rfl⟩ cert41 cert128 (by decide +kernel) checked41 checked128
/-- The coverage subtree at node 129; `checked129` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert129 : Certificate 183 1768 1145 := (.reject ⟨848, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked129 : Certificate.checkMask projection candidates clauses 9195067146675531660662576749652357122896447626767500800 1557127240930283033041516412667070997594380435464 cert129 = true := by
  decide +kernel
/-- The coverage subtree at node 39; `checked39` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert39 : Certificate 183 1768 1145 := .split ⟨166, of_decide_eq_true rfl⟩ cert40 cert129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked39 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127240930283033041516412667070997594380435464 cert39 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127240930283033041516412667070997594380435464 9195067146675531660662576749652357122896447626767500800 95093232030108069798077345706509184255574063185928 ⟨166, of_decide_eq_true rfl⟩ cert40 cert129 (by decide +kernel) checked40 checked129
/-- The coverage subtree at node 130; `checked130` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert130 : Certificate 183 1768 1145 := (.reject ⟨813, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked130 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750344 1557127240930283033041516412667070997594380435456 cert130 = true := by
  decide +kernel
/-- The coverage subtree at node 38; `checked38` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert38 : Certificate 183 1768 1145 := .split ⟨3, of_decide_eq_true rfl⟩ cert39 cert130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked38 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127240930283033041516412667070997594380435456 cert38 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127240930283033041516412667070997594380435456 9194973610570742482875811713823063280783189647084750344 1557127240930283033041516412667070997594380435464 ⟨3, of_decide_eq_true rfl⟩ cert39 cert130 (by decide +kernel) checked39 checked130
/-- The coverage subtree at node 131; `checked131` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert131 : Certificate 183 1768 1145 := (.reject ⟨649, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked131 : Certificate.checkMask projection candidates clauses 9194973610570747927393682448838478694776908555376133632 1557127235485765162306500997253077278686089052160 cert131 = true := by
  decide +kernel
/-- The coverage subtree at node 37; `checked37` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert37 : Certificate 183 1768 1145 := .split ⟨132, of_decide_eq_true rfl⟩ cert38 cert131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked37 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127235485765162306500997253077278686089052160 cert37 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127235485765162306500997253077278686089052160 9194973610570747927393682448838478694776908555376133632 1557127240930283033041516412667070997594380435456 ⟨132, of_decide_eq_true rfl⟩ cert38 cert131 (by decide +kernel) checked38 checked131
/-- The coverage subtree at node 132; `checked132` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert132 : Certificate 183 1768 1145 := (.reject ⟨646, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked132 : Certificate.checkMask projection candidates clauses 9194973610570745205134747081330770987780049101230441984 1557127232763506226938993289546080419231943360512 cert132 = true := by
  decide +kernel
/-- The coverage subtree at node 36; `checked36` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert36 : Certificate 183 1768 1145 := .split ⟨131, of_decide_eq_true rfl⟩ cert37 cert132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked36 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127232763506226938993289546080419231943360512 cert36 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127232763506226938993289546080419231943360512 9194973610570745205134747081330770987780049101230441984 1557127235485765162306500997253077278686089052160 ⟨131, of_decide_eq_true rfl⟩ cert37 cert132 (by decide +kernel) checked37 checked132
/-- The coverage subtree at node 133; `checked133` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert133 : Certificate 183 1768 1145 := (.reject ⟨632, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked133 : Certificate.checkMask projection candidates clauses 9194973610570742504143459646381717247244102611570263552 1557127232742238579006434635579619506267457847296 cert133 = true := by
  decide +kernel
/-- The coverage subtree at node 35; `checked35` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert35 : Certificate 183 1768 1145 := .split ⟨124, of_decide_eq_true rfl⟩ cert36 cert133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked35 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127232742238579006434635579619506267457847296 cert35 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127232742238579006434635579619506267457847296 9194973610570742504143459646381717247244102611570263552 1557127232763506226938993289546080419231943360512 ⟨124, of_decide_eq_true rfl⟩ cert36 cert133 (by decide +kernel) checked36 checked133
/-- The coverage subtree at node 134; `checked134` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert134 : Certificate 183 1768 1145 := (.reject ⟨574, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked134 : Certificate.checkMask projection candidates clauses 9194973610570742482896580901257202591297311632401630720 1557127232742217809819000496269105384282140966912 cert134 = true := by
  decide +kernel
/-- The coverage subtree at node 34; `checked34` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert34 : Certificate 183 1768 1145 := .split ⟨114, of_decide_eq_true rfl⟩ cert35 cert134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked34 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127232742217809819000496269105384282140966912 cert34 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127232742217809819000496269105384282140966912 9194973610570742482896580901257202591297311632401630720 1557127232742238579006434635579619506267457847296 ⟨114, of_decide_eq_true rfl⟩ cert35 cert134 (by decide +kernel) checked35 checked134
/-- The coverage subtree at node 135; `checked135` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert135 : Certificate 183 1768 1145 := (.reject ⟨334, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked135 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063285394875665512138240 1557127232742217809819000496264493698263713579008 cert135 = true := by
  decide +kernel
/-- The coverage subtree at node 33; `checked33` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert33 : Certificate 183 1768 1145 := .split ⟨62, of_decide_eq_true rfl⟩ cert34 cert135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked33 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127232742217809819000496264493698263713579008 cert33 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127232742217809819000496264493698263713579008 9194973610570742482875811713823063285394875665512138240 1557127232742217809819000496269105384282140966912 ⟨62, of_decide_eq_true rfl⟩ cert34 cert135 (by decide +kernel) checked34 checked135
/-- The coverage subtree at node 136; `checked136` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert136 : Certificate 183 1768 1145 := (.reject ⟨324, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked136 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063283089032656298444288 1557127232742217809819000496262187855254499885056 cert136 = true := by
  decide +kernel
/-- The coverage subtree at node 32; `checked32` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert32 : Certificate 183 1768 1145 := .split ⟨61, of_decide_eq_true rfl⟩ cert33 cert136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked32 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127232742217809819000496262187855254499885056 cert32 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127232742217809819000496262187855254499885056 9194973610570742482875811713823063283089032656298444288 1557127232742217809819000496264493698263713579008 ⟨61, of_decide_eq_true rfl⟩ cert33 cert136 (by decide +kernel) checked33 checked136
/-- The coverage subtree at node 137; `checked137` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert137 : Certificate 183 1768 1145 := (.reject ⟨123, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked137 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189648158492160 1557127232742217809819000496262187855253426143232 cert137 = true := by
  decide +kernel
/-- The coverage subtree at node 31; `checked31` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert31 : Certificate 183 1768 1145 := .split ⟨30, of_decide_eq_true rfl⟩ cert32 cert137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked31 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127232742217809819000496262187855253426143232 cert31 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127232742217809819000496262187855253426143232 9194973610570742482875811713823063280783189648158492160 1557127232742217809819000496262187855254499885056 ⟨30, of_decide_eq_true rfl⟩ cert32 cert137 (by decide +kernel) checked32 checked137
/-- The coverage subtree at node 138; `checked138` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert138 : Certificate 183 1768 1145 := (.reject ⟨547, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked138 : Certificate.checkMask projection candidates clauses 9194973610570742482881004010681598108411720143413970432 1557127232742212617522141961434559324757096923136 cert138 = true := by
  decide +kernel
/-- The coverage subtree at node 30; `checked30` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert30 : Certificate 183 1768 1145 := .split ⟨112, of_decide_eq_true rfl⟩ cert31 cert138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked30 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127232742212617522141961434559324757096923136 cert30 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127232742212617522141961434559324757096923136 9194973610570742482881004010681598108411720143413970432 1557127232742217809819000496262187855253426143232 ⟨112, of_decide_eq_true rfl⟩ cert31 cert138 (by decide +kernel) checked31 checked138
/-- The coverage subtree at node 139; `checked139` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert139 : Certificate 183 1768 1145 := (.reject ⟨288, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked139 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063281071420023236462080 1557127232742212617522141961434271094380945211392 cert139 = true := by
  decide +kernel
/-- The coverage subtree at node 29; `checked29` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert29 : Certificate 183 1768 1145 := .split ⟨58, of_decide_eq_true rfl⟩ cert30 cert139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked29 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127232742212617522141961434271094380945211392 cert29 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127232742212617522141961434271094380945211392 9194973610570742482875811713823063281071420023236462080 1557127232742212617522141961434559324757096923136 ⟨58, of_decide_eq_true rfl⟩ cert30 cert139 (by decide +kernel) checked30 checked139
/-- The coverage subtree at node 140; `checked140` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert140 : Certificate 183 1768 1145 := (.reject ⟨506, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked140 : Certificate.checkMask projection candidates clauses 9194973610570742482875814249124263737241992640491161088 1557127232742212614986840760977812291387538800640 cert140 = true := by
  decide +kernel
/-- The coverage subtree at node 28; `checked28` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert28 : Certificate 183 1768 1145 := .split ⟨101, of_decide_eq_true rfl⟩ cert29 cert140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked28 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127232742212614986840760977812291387538800640 cert28 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127232742212614986840760977812291387538800640 9194973610570742482875814249124263737241992640491161088 1557127232742212617522141961434271094380945211392 ⟨101, of_decide_eq_true rfl⟩ cert29 cert140 (by decide +kernel) checked29 checked140
/-- The coverage subtree at node 141; `checked141` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert141 : Certificate 183 1768 1145 := (.reject ⟨265, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked141 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280819218444103714304 1557127232742212614986840760977776262590519836672 cert141 = true := by
  decide +kernel
/-- The coverage subtree at node 27; `checked27` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert27 : Certificate 183 1768 1145 := .split ⟨55, of_decide_eq_true rfl⟩ cert28 cert141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked27 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127232742212614986840760977776262590519836672 cert27 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127232742212614986840760977776262590519836672 9194973610570742482875811713823063280819218444103714304 1557127232742212614986840760977812291387538800640 ⟨55, of_decide_eq_true rfl⟩ cert28 cert141 (by decide +kernel) checked28 checked141
/-- The coverage subtree at node 142; `checked142` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert142 : Certificate 183 1768 1145 := (.reject ⟨127, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked142 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189649232233984 1557127232742212614986840760977776262588372353024 cert142 = true := by
  decide +kernel
/-- The coverage subtree at node 26; `checked26` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert26 : Certificate 183 1768 1145 := .split ⟨31, of_decide_eq_true rfl⟩ cert27 cert142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked26 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127232742212614986840760977776262588372353024 cert26 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 1557127232742212614986840760977776262588372353024 9194973610570742482875811713823063280783189649232233984 1557127232742212614986840760977776262590519836672 ⟨31, of_decide_eq_true rfl⟩ cert27 cert142 (by decide +kernel) checked27 checked142
/-- The coverage subtree at node 147; `checked147` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert147 : Certificate 183 1768 1145 := (.reject ⟨831, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked147 : Certificate.checkMask projection candidates clauses 9194975072072379813778729917507895997066209303017293312 95625595411309697180689423377010983709421076480 cert147 = true := by
  decide +kernel
/-- The coverage subtree at node 149; `checked149` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert149 : Certificate 183 1768 1145 := (.reject ⟨483, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked149 : Certificate.checkMask projection candidates clauses 9194975072072379813778730234420546054123559677193094656 95625595411309696863776773319953633335278829568 cert149 = true := by
  decide +kernel
/-- The coverage subtree at node 151; `checked151` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert151 : Certificate 183 1768 1145 := (.reject ⟨484, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked151 : Certificate.checkMask projection candidates clauses 9194975072072379813778730234420546054123559677226649088 2993250978849100486178010314176267577888685093289984 cert151 = true := by
  decide +kernel
/-- The coverage subtree at node 153; `checked153` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert153 : Certificate 183 1768 1145 := (.reject ⟨485, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked153 : Certificate.checkMask projection candidates clauses 9197968227425633502955211380957949001747815027074663936 383123980842067625899283620564350615858318115791175680 cert153 = true := by
  decide +kernel
/-- The coverage subtree at node 155; `checked155` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert155 : Certificate 183 1768 1145 := (.reject ⟨832, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked155 : Certificate.checkMask projection candidates clauses 9581092112642105717544798137745526297652499807620564480 95625595411309859123053602533317024913255563264 cert155 = true := by
  decide +kernel
/-- The coverage subtree at node 157; `checked157` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert157 : Certificate 183 1768 1145 := (.reject ⟨530, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked157 : Certificate.checkMask projection candidates clauses 9581092112642105717544960397022355511015891385630852608 95625595581450880324246005051640937051129380864 cert157 = true := by
  decide +kernel
/-- The coverage subtree at node 159; `checked159` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert159 : Certificate 183 1768 1145 := (.reject ⟨531, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked159 : Certificate.checkMask projection candidates clauses 9581092112642105887686143857491587242703195101514958336 826376414076761155965619189678095143163211546624 cert159 = true := by
  decide +kernel
/-- The coverage subtree at node 161; `checked161` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert161 : Certificate 183 1768 1145 := (.reject ⟨638, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked161 : Certificate.checkMask projection candidates clauses 9581092843392924553137602959334003600844704929481229824 96339219257662676804305916304678380903436648448 cert161 = true := by
  decide +kernel
/-- The coverage subtree at node 163; `checked163` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert163 : Certificate 183 1768 1145 := (.reject ⟨823, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked163 : Certificate.checkMask projection candidates clauses 9581092844106548399490582899863146585569452497672603136 95625595411309696863776773320025690929283203072 cert163 = true := by
  decide +kernel
/-- The coverage subtree at node 165; `checked165` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert165 : Certificate 183 1768 1145 := (.reject ⟨824, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked165 : Certificate.checkMask projection candidates clauses 9581092844106548399490582899863146585641510091710531072 95625595751592063784715236783328240767013486592 cert165 = true := by
  decide +kernel
/-- The coverage subtree at node 167; `checked167` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert167 : Certificate 183 1768 1145 := (.reject ⟨825, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked167 : Certificate.checkMask projection candidates clauses 9581092844106548739772949820801610049016117523478742528 278313300077672561639237377409489010792236843008 cert167 = true := by
  decide +kernel
/-- The coverage subtree at node 169; `checked169` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert169 : Certificate 183 1768 1145 := (.reject ⟨829, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked169 : Certificate.checkMask projection candidates clauses 9581093026794253406135814596262214138551494980470310400 95625595411309696863781609023232091851944099840 cert169 = true := by
  decide +kernel
/-- The coverage subtree at node 172; `checked172` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert172 : Certificate 183 1768 1145 := (.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.accept ⟨1731, of_decide_eq_true rfl⟩)
(.accept ⟨1732, of_decide_eq_true rfl⟩))
(.reject ⟨740, of_decide_eq_true rfl⟩))
(.reject ⟨632, of_decide_eq_true rfl⟩))
(.reject ⟨123, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩))
(.reject ⟨532, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.accept ⟨1733, of_decide_eq_true rfl⟩)
(.accept ⟨1734, of_decide_eq_true rfl⟩)))
(.reject ⟨348, of_decide_eq_true rfl⟩))
(.reject ⟨26, of_decide_eq_true rfl⟩))
(.reject ⟨718, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩)))
(.reject ⟨599, of_decide_eq_true rfl⟩))))))
(.reject ⟨754, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.reject ⟨513, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨516, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨164, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨838, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨140, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨652, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨663, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨133, of_decide_eq_true rfl⟩)
(.split ⟨168, of_decide_eq_true rfl⟩
(.reject ⟨143, of_decide_eq_true rfl⟩)
(.split ⟨173, of_decide_eq_true rfl⟩
(.reject ⟨398, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨665, of_decide_eq_true rfl⟩)
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨166, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨1751, of_decide_eq_true rfl⟩)
(.accept ⟨1752, of_decide_eq_true rfl⟩))
(.reject ⟨849, of_decide_eq_true rfl⟩))
(.reject ⟨769, of_decide_eq_true rfl⟩)))))))
(.reject ⟨347, of_decide_eq_true rfl⟩)))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨686, of_decide_eq_true rfl⟩))
(.reject ⟨305, of_decide_eq_true rfl⟩))
(.reject ⟨53, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.reject ⟨837, of_decide_eq_true rfl⟩))
(.reject ⟨606, of_decide_eq_true rfl⟩))))
(.reject ⟨27, of_decide_eq_true rfl⟩)))))
(.reject ⟨812, of_decide_eq_true rfl⟩))
(.reject ⟨810, of_decide_eq_true rfl⟩))
(.reject ⟨527, of_decide_eq_true rfl⟩))
(.reject ⟨36, of_decide_eq_true rfl⟩))
(.reject ⟨482, of_decide_eq_true rfl⟩))
(.reject ⟨15, of_decide_eq_true rfl⟩))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨880, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨132, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨133, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨140, of_decide_eq_true rfl⟩)
(.split ⟨168, of_decide_eq_true rfl⟩
(.reject ⟨143, of_decide_eq_true rfl⟩)
(.split ⟨173, of_decide_eq_true rfl⟩
(.reject ⟨398, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨652, of_decide_eq_true rfl⟩)
(.split ⟨42, of_decide_eq_true rfl⟩
(.reject ⟨881, of_decide_eq_true rfl⟩)
(.split ⟨166, of_decide_eq_true rfl⟩
(.reject ⟨886, of_decide_eq_true rfl⟩)
(.split ⟨164, of_decide_eq_true rfl⟩
(.reject ⟨849, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨839, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨841, of_decide_eq_true rfl⟩)
(.split ⟨165, of_decide_eq_true rfl⟩
(.reject ⟨636, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨176, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.accept ⟨1741, of_decide_eq_true rfl⟩)
(.accept ⟨1742, of_decide_eq_true rfl⟩))
(.reject ⟨660, of_decide_eq_true rfl⟩))
(.reject ⟨632, of_decide_eq_true rfl⟩))
(.reject ⟨123, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩))
(.reject ⟨532, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.accept ⟨1743, of_decide_eq_true rfl⟩)
(.accept ⟨1744, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨887, of_decide_eq_true rfl⟩))
(.reject ⟨351, of_decide_eq_true rfl⟩)))
(.reject ⟨348, of_decide_eq_true rfl⟩))
(.reject ⟨26, of_decide_eq_true rfl⟩))
(.reject ⟨718, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩)))
(.reject ⟨599, of_decide_eq_true rfl⟩))))))
(.reject ⟨812, of_decide_eq_true rfl⟩))
(.reject ⟨754, of_decide_eq_true rfl⟩))
(.reject ⟨739, of_decide_eq_true rfl⟩))
(.reject ⟨535, of_decide_eq_true rfl⟩))
(.reject ⟨664, of_decide_eq_true rfl⟩))
(.reject ⟨509, of_decide_eq_true rfl⟩))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨527, of_decide_eq_true rfl⟩))
(.reject ⟨290, of_decide_eq_true rfl⟩))
(.reject ⟨263, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.reject ⟨62, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.reject ⟨513, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨516, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨665, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨883, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨1754, of_decide_eq_true rfl⟩)
(.reject ⟨812, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.reject ⟨810, of_decide_eq_true rfl⟩))
(.reject ⟨660, of_decide_eq_true rfl⟩))
(.reject ⟨632, of_decide_eq_true rfl⟩))
(.reject ⟨606, of_decide_eq_true rfl⟩))
(.reject ⟨123, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩))
(.reject ⟨509, of_decide_eq_true rfl⟩))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨532, of_decide_eq_true rfl⟩))
(.reject ⟨527, of_decide_eq_true rfl⟩))
(.reject ⟨27, of_decide_eq_true rfl⟩))
(.reject ⟨290, of_decide_eq_true rfl⟩))
(.reject ⟨263, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨10, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨1755, of_decide_eq_true rfl⟩)
(.reject ⟨812, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.reject ⟨810, of_decide_eq_true rfl⟩))
(.reject ⟨351, of_decide_eq_true rfl⟩)))
(.reject ⟨348, of_decide_eq_true rfl⟩))
(.reject ⟨718, of_decide_eq_true rfl⟩))
(.reject ⟨599, of_decide_eq_true rfl⟩))
(.reject ⟨509, of_decide_eq_true rfl⟩))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨527, of_decide_eq_true rfl⟩))
(.reject ⟨27, of_decide_eq_true rfl⟩))
(.reject ⟨290, of_decide_eq_true rfl⟩))
(.reject ⟨263, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨9, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨12, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨15, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.accept ⟨1765, of_decide_eq_true rfl⟩)))
(.reject ⟨19, of_decide_eq_true rfl⟩)))))))
(.reject ⟨173, of_decide_eq_true rfl⟩)))))))))))))))))))))))))))
(.reject ⟨772, of_decide_eq_true rfl⟩))
(.reject ⟨568, of_decide_eq_true rfl⟩))
(.reject ⟨742, of_decide_eq_true rfl⟩))
(.reject ⟨642, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.reject ⟨618, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨401, of_decide_eq_true rfl⟩))
(.reject ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨305, of_decide_eq_true rfl⟩))
(.reject ⟨178, of_decide_eq_true rfl⟩))
(.reject ⟨44, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨170, of_decide_eq_true rfl⟩)))
(.reject ⟨334, of_decide_eq_true rfl⟩))
(.reject ⟨325, of_decide_eq_true rfl⟩))
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨691, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨692, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨424, of_decide_eq_true rfl⟩)
(.split ⟨175, of_decide_eq_true rfl⟩
(.reject ⟨195, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨218, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.reject ⟨426, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨693, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨433, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨696, of_decide_eq_true rfl⟩)
(.split ⟨177, of_decide_eq_true rfl⟩
(.reject ⟨697, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨699, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨700, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.accept ⟨1735, of_decide_eq_true rfl⟩)
(.accept ⟨1736, of_decide_eq_true rfl⟩))
(.reject ⟨754, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.reject ⟨513, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨497, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨516, of_decide_eq_true rfl⟩)
(.accept ⟨1753, of_decide_eq_true rfl⟩))))))
(.reject ⟨482, of_decide_eq_true rfl⟩))
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨880, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨130, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨132, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨133, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨134, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨140, of_decide_eq_true rfl⟩)
(.split ⟨168, of_decide_eq_true rfl⟩
(.reject ⟨143, of_decide_eq_true rfl⟩)
(.split ⟨173, of_decide_eq_true rfl⟩
(.reject ⟨398, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨427, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨430, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨431, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨128, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨135, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨137, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨138, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨577, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨395, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨397, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨491, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨652, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨660, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨541, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.reject ⟨546, of_decide_eq_true rfl⟩)
(.split ⟨140, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨42, of_decide_eq_true rfl⟩
(.reject ⟨881, of_decide_eq_true rfl⟩)
(.split ⟨174, of_decide_eq_true rfl⟩
(.reject ⟨198, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨882, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨274, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨884, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨334, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨335, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨885, of_decide_eq_true rfl⟩)
(.split ⟨166, of_decide_eq_true rfl⟩
(.reject ⟨886, of_decide_eq_true rfl⟩)
(.split ⟨164, of_decide_eq_true rfl⟩
(.reject ⟨849, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨841, of_decide_eq_true rfl⟩)
(.split ⟨165, of_decide_eq_true rfl⟩
(.reject ⟨636, of_decide_eq_true rfl⟩)
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨176, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.accept ⟨1745, of_decide_eq_true rfl⟩)
(.accept ⟨1746, of_decide_eq_true rfl⟩))
(.reject ⟨754, of_decide_eq_true rfl⟩))
(.reject ⟨739, of_decide_eq_true rfl⟩))
(.reject ⟨535, of_decide_eq_true rfl⟩))
(.reject ⟨664, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.reject ⟨513, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨497, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨516, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨139, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨665, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨737, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨883, of_decide_eq_true rfl⟩)
(.accept ⟨1756, of_decide_eq_true rfl⟩))
(.reject ⟨879, of_decide_eq_true rfl⟩)))
(.reject ⟨734, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨887, of_decide_eq_true rfl⟩)))))))))))))))))))
(.reject ⟨578, of_decide_eq_true rfl⟩)))))))))))))))))))))
(.reject ⟨131, of_decide_eq_true rfl⟩))))
(.reject ⟨772, of_decide_eq_true rfl⟩))
(.reject ⟨568, of_decide_eq_true rfl⟩))
(.reject ⟨742, of_decide_eq_true rfl⟩))
(.reject ⟨642, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.reject ⟨618, of_decide_eq_true rfl⟩))
(.reject ⟨509, of_decide_eq_true rfl⟩))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨263, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨401, of_decide_eq_true rfl⟩))
(.reject ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨305, of_decide_eq_true rfl⟩))
(.reject ⟨178, of_decide_eq_true rfl⟩))
(.reject ⟨44, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨170, of_decide_eq_true rfl⟩)))
(.reject ⟨827, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.reject ⟨810, of_decide_eq_true rfl⟩))
(.reject ⟨719, of_decide_eq_true rfl⟩)))
(.reject ⟨348, of_decide_eq_true rfl⟩))
(.reject ⟨26, of_decide_eq_true rfl⟩))
(.reject ⟨718, of_decide_eq_true rfl⟩))))))))
(.reject ⟨173, of_decide_eq_true rfl⟩))))
(.reject ⟨591, of_decide_eq_true rfl⟩))
(.reject ⟨526, of_decide_eq_true rfl⟩))
(.reject ⟨490, of_decide_eq_true rfl⟩)))
(.reject ⟨73, of_decide_eq_true rfl⟩)))))))
(.reject ⟨599, of_decide_eq_true rfl⟩))))))
(.reject ⟨527, of_decide_eq_true rfl⟩))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨15, of_decide_eq_true rfl⟩))
(.reject ⟨294, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨684, of_decide_eq_true rfl⟩)))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨200, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked172 : Certificate.checkMask projection candidates clauses 9581093026794253406135814596267049841829953497169135104 748384463908833603817150411124056859978647683989504 cert172 = true := by
  decide +kernel
/-- The coverage subtree at node 173; `checked173` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert173 : Certificate 183 1768 1145 := (.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨204, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨205, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨206, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨207, of_decide_eq_true rfl⟩)
(.split ⟨100, of_decide_eq_true rfl⟩
(.reject ⟨208, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨209, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨210, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨211, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.reject ⟨212, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨219, of_decide_eq_true rfl⟩)
(.split ⟨165, of_decide_eq_true rfl⟩
(.reject ⟨220, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨424, of_decide_eq_true rfl⟩)
(.split ⟨175, of_decide_eq_true rfl⟩
(.reject ⟨195, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨218, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨433, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨538, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨176, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨168, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.accept ⟨1737, of_decide_eq_true rfl⟩)
(.reject ⟨691, of_decide_eq_true rfl⟩))
(.reject ⟨532, of_decide_eq_true rfl⟩))
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨201, of_decide_eq_true rfl⟩)
(.accept ⟨1739, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨1738, of_decide_eq_true rfl⟩)
(.reject ⟨201, of_decide_eq_true rfl⟩))
(.reject ⟨196, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨691, of_decide_eq_true rfl⟩)
(.accept ⟨1740, of_decide_eq_true rfl⟩)))
(.reject ⟨868, of_decide_eq_true rfl⟩))
(.reject ⟨772, of_decide_eq_true rfl⟩))
(.reject ⟨765, of_decide_eq_true rfl⟩))
(.reject ⟨642, of_decide_eq_true rfl⟩))
(.reject ⟨8, of_decide_eq_true rfl⟩))
(.reject ⟨58, of_decide_eq_true rfl⟩))
(.reject ⟨441, of_decide_eq_true rfl⟩))
(.reject ⟨413, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨401, of_decide_eq_true rfl⟩))
(.reject ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨305, of_decide_eq_true rfl⟩))
(.reject ⟨44, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩)))))
(.reject ⟨851, of_decide_eq_true rfl⟩))
(.reject ⟨739, of_decide_eq_true rfl⟩))
(.reject ⟨535, of_decide_eq_true rfl⟩))
(.reject ⟨838, of_decide_eq_true rfl⟩))
(.reject ⟨648, of_decide_eq_true rfl⟩))
(.reject ⟨645, of_decide_eq_true rfl⟩))
(.reject ⟨632, of_decide_eq_true rfl⟩))
(.reject ⟨626, of_decide_eq_true rfl⟩))
(.reject ⟨622, of_decide_eq_true rfl⟩))
(.reject ⟨492, of_decide_eq_true rfl⟩))
(.reject ⟨614, of_decide_eq_true rfl⟩))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.reject ⟨324, of_decide_eq_true rfl⟩))
(.reject ⟨123, of_decide_eq_true rfl⟩))
(.reject ⟨540, of_decide_eq_true rfl⟩))
(.reject ⟨504, of_decide_eq_true rfl⟩))
(.reject ⟨427, of_decide_eq_true rfl⟩))
(.reject ⟨431, of_decide_eq_true rfl⟩))
(.reject ⟨393, of_decide_eq_true rfl⟩))
(.reject ⟨396, of_decide_eq_true rfl⟩))
(.reject ⟨126, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))
(.reject ⟨128, of_decide_eq_true rfl⟩))
(.reject ⟨579, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨197, of_decide_eq_true rfl⟩))
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨880, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨130, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨132, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨133, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨134, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨140, of_decide_eq_true rfl⟩)
(.split ⟨168, of_decide_eq_true rfl⟩
(.reject ⟨143, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.reject ⟨202, of_decide_eq_true rfl⟩)
(.split ⟨173, of_decide_eq_true rfl⟩
(.reject ⟨398, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨427, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨430, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨431, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨128, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨135, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨137, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.reject ⟨222, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨138, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨571, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨577, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨397, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨652, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨177, of_decide_eq_true rfl⟩
(.reject ⟨713, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨726, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨274, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨42, of_decide_eq_true rfl⟩
(.reject ⟨881, of_decide_eq_true rfl⟩)
(.split ⟨166, of_decide_eq_true rfl⟩
(.reject ⟨886, of_decide_eq_true rfl⟩)
(.split ⟨164, of_decide_eq_true rfl⟩
(.reject ⟨849, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨841, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.accept ⟨1747, of_decide_eq_true rfl⟩)
(.accept ⟨1748, of_decide_eq_true rfl⟩))
(.reject ⟨632, of_decide_eq_true rfl⟩))
(.reject ⟨123, of_decide_eq_true rfl⟩))
(.reject ⟨539, of_decide_eq_true rfl⟩))
(.reject ⟨532, of_decide_eq_true rfl⟩))
(.reject ⟨498, of_decide_eq_true rfl⟩))
(.reject ⟨334, of_decide_eq_true rfl⟩))
(.reject ⟨325, of_decide_eq_true rfl⟩))
(.reject ⟨201, of_decide_eq_true rfl⟩))
(.reject ⟨196, of_decide_eq_true rfl⟩))
(.split ⟨174, of_decide_eq_true rfl⟩
(.reject ⟨198, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨661, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨539, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨525, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨545, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨884, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨334, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨885, of_decide_eq_true rfl⟩)
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.accept ⟨1749, of_decide_eq_true rfl⟩)
(.accept ⟨1750, of_decide_eq_true rfl⟩))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨887, of_decide_eq_true rfl⟩))))))
(.reject ⟨131, of_decide_eq_true rfl⟩))
(.reject ⟨348, of_decide_eq_true rfl⟩))
(.reject ⟨26, of_decide_eq_true rfl⟩))
(.reject ⟨718, of_decide_eq_true rfl⟩))))))))))))))))
(.reject ⟨739, of_decide_eq_true rfl⟩)))))
(.reject ⟨535, of_decide_eq_true rfl⟩))
(.reject ⟨664, of_decide_eq_true rfl⟩)))
(.reject ⟨578, of_decide_eq_true rfl⟩))))))))))))))))))))))
(.reject ⟨772, of_decide_eq_true rfl⟩))
(.reject ⟨642, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨401, of_decide_eq_true rfl⟩))
(.reject ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨305, of_decide_eq_true rfl⟩))
(.reject ⟨44, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨170, of_decide_eq_true rfl⟩)))
(.reject ⟨812, of_decide_eq_true rfl⟩))
(.reject ⟨754, of_decide_eq_true rfl⟩))
(.reject ⟨597, of_decide_eq_true rfl⟩))
(.reject ⟨264, of_decide_eq_true rfl⟩))
(.reject ⟨414, of_decide_eq_true rfl⟩))
(.reject ⟨510, of_decide_eq_true rfl⟩))
(.reject ⟨215, of_decide_eq_true rfl⟩))
(.reject ⟨291, of_decide_eq_true rfl⟩))
(.reject ⟨527, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.reject ⟨62, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨213, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.reject ⟨214, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨225, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.reject ⟨513, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨516, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨696, of_decide_eq_true rfl⟩)
(.split ⟨177, of_decide_eq_true rfl⟩
(.reject ⟨697, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨737, of_decide_eq_true rfl⟩)
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨838, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨140, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨427, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨430, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨431, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨128, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨135, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨137, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.reject ⟨222, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨138, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨525, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨571, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨577, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨397, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨579, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨130, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨133, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨134, of_decide_eq_true rfl⟩)
(.split ⟨168, of_decide_eq_true rfl⟩
(.reject ⟨143, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.reject ⟨202, of_decide_eq_true rfl⟩)
(.split ⟨173, of_decide_eq_true rfl⟩
(.reject ⟨398, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨652, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨660, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨121, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨139, of_decide_eq_true rfl⟩)
(.split ⟨110, of_decide_eq_true rfl⟩
(.reject ⟨665, of_decide_eq_true rfl⟩)
(.split ⟨164, of_decide_eq_true rfl⟩
(.reject ⟨686, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨726, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨274, of_decide_eq_true rfl⟩)
(.split ⟨42, of_decide_eq_true rfl⟩
(.reject ⟨354, of_decide_eq_true rfl⟩)
(.split ⟨174, of_decide_eq_true rfl⟩
(.reject ⟨198, of_decide_eq_true rfl⟩)
(.split ⟨140, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨841, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨884, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨334, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨885, of_decide_eq_true rfl⟩)
(.split ⟨166, of_decide_eq_true rfl⟩
(.reject ⟨886, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨1757, of_decide_eq_true rfl⟩)
(.reject ⟨812, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.reject ⟨810, of_decide_eq_true rfl⟩))
(.reject ⟨765, of_decide_eq_true rfl⟩)))
(.reject ⟨131, of_decide_eq_true rfl⟩))
(.reject ⟨348, of_decide_eq_true rfl⟩))
(.reject ⟨718, of_decide_eq_true rfl⟩))
(.reject ⟨597, of_decide_eq_true rfl⟩))
(.reject ⟨527, of_decide_eq_true rfl⟩))
(.reject ⟨414, of_decide_eq_true rfl⟩))
(.reject ⟨510, of_decide_eq_true rfl⟩))
(.reject ⟨8, of_decide_eq_true rfl⟩))
(.reject ⟨58, of_decide_eq_true rfl⟩))
(.reject ⟨441, of_decide_eq_true rfl⟩))
(.reject ⟨215, of_decide_eq_true rfl⟩))
(.reject ⟨27, of_decide_eq_true rfl⟩))
(.reject ⟨290, of_decide_eq_true rfl⟩))
(.reject ⟨263, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨9, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨12, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨15, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.accept ⟨1766, of_decide_eq_true rfl⟩)))
(.reject ⟨19, of_decide_eq_true rfl⟩)))))))))))))))))
(.reject ⟨688, of_decide_eq_true rfl⟩))))))))))))))))
(.reject ⟨578, of_decide_eq_true rfl⟩))))))))))))))))
(.reject ⟨772, of_decide_eq_true rfl⟩)))))
(.reject ⟨642, of_decide_eq_true rfl⟩))
(.reject ⟨413, of_decide_eq_true rfl⟩)))))))
(.reject ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨401, of_decide_eq_true rfl⟩))))
(.reject ⟨389, of_decide_eq_true rfl⟩)))
(.reject ⟨305, of_decide_eq_true rfl⟩))))
(.reject ⟨44, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨170, of_decide_eq_true rfl⟩)))))
(.reject ⟨827, of_decide_eq_true rfl⟩))
(.reject ⟨568, of_decide_eq_true rfl⟩))
(.reject ⟨746, of_decide_eq_true rfl⟩))
(.reject ⟨719, of_decide_eq_true rfl⟩))
(.reject ⟨591, of_decide_eq_true rfl⟩)))
(.reject ⟨490, of_decide_eq_true rfl⟩)))
(.reject ⟨73, of_decide_eq_true rfl⟩))))))
(.reject ⟨180, of_decide_eq_true rfl⟩))
(.reject ⟨415, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨171, of_decide_eq_true rfl⟩)))))
(.reject ⟨69, of_decide_eq_true rfl⟩)))
(.reject ⟨191, of_decide_eq_true rfl⟩))
(.reject ⟨64, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked173 : Certificate.checkMask projection candidates clauses 9581093026794253406135814596267049841830234972145845760 748384463908833603817150411124056859697172707278848 cert173 = true := by
  decide +kernel
/-- The coverage subtree at node 171; `checked171` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert171 : Certificate 183 1768 1145 := .split ⟨48, of_decide_eq_true rfl⟩ cert172 cert173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked171 : Certificate.checkMask projection candidates clauses 9581093026794253406135814596267049841829953497169135104 748384463908833603817150411124056859697172707278848 cert171 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9581093026794253406135814596267049841829953497169135104 748384463908833603817150411124056859697172707278848 9581093026794253406135814596267049841830234972145845760 748384463908833603817150411124056859978647683989504 ⟨48, of_decide_eq_true rfl⟩ cert172 cert173 (by decide +kernel) checked172 checked173
/-- The coverage subtree at node 174; `checked174` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert174 : Certificate 183 1768 1145 := (.reject ⟨857, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked174 : Certificate.checkMask projection candidates clauses 9581841315632566828429934882901400578736017334631138816 95625595411309696863776773319953633335245275136 cert174 = true := by
  decide +kernel
/-- The coverage subtree at node 170; `checked170` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert170 : Certificate 183 1768 1145 := .split ⟨169, of_decide_eq_true rfl⟩ cert171 cert174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked170 : Certificate.checkMask projection candidates clauses 9581093026794253406135814596267049841829953497169135104 95625595411309696863776773319953633335245275136 cert170 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9581093026794253406135814596267049841829953497169135104 95625595411309696863776773319953633335245275136 9581841315632566828429934882901400578736017334631138816 748384463908833603817150411124056859697172707278848 ⟨169, of_decide_eq_true rfl⟩ cert171 cert174 (by decide +kernel) checked171 checked174
/-- The coverage subtree at node 168; `checked168` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert168 : Certificate 183 1768 1145 := .split ⟨82, of_decide_eq_true rfl⟩ cert169 cert170
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked168 : Certificate.checkMask projection candidates clauses 9581093026794253406135814596262214138551494980470310400 95625595411309696863776773319953633335245275136 cert168 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9581093026794253406135814596262214138551494980470310400 95625595411309696863776773319953633335245275136 9581093026794253406135814596267049841829953497169135104 95625595411309696863781609023232091851944099840 ⟨82, of_decide_eq_true rfl⟩ cert169 cert170 (by decide +kernel) checked169 checked170
/-- The coverage subtree at node 166; `checked166` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert166 : Certificate 183 1768 1145 := .split ⟨157, of_decide_eq_true rfl⟩ cert167 cert168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked166 : Certificate.checkMask projection candidates clauses 9581092844106548739772949820801610049016117523478742528 95625595411309696863776773319953633335245275136 cert166 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9581092844106548739772949820801610049016117523478742528 95625595411309696863776773319953633335245275136 9581093026794253406135814596262214138551494980470310400 278313300077672561639237377409489010792236843008 ⟨157, of_decide_eq_true rfl⟩ cert167 cert168 (by decide +kernel) checked167 checked168
/-- The coverage subtree at node 164; `checked164` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert164 : Certificate 183 1768 1145 := .split ⟨128, of_decide_eq_true rfl⟩ cert165 cert166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked164 : Certificate.checkMask projection candidates clauses 9581092844106548399490582899863146585641510091710531072 95625595411309696863776773319953633335245275136 cert164 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9581092844106548399490582899863146585641510091710531072 95625595411309696863776773319953633335245275136 9581092844106548739772949820801610049016117523478742528 95625595751592063784715236783328240767013486592 ⟨128, of_decide_eq_true rfl⟩ cert165 cert166 (by decide +kernel) checked165 checked166
/-- The coverage subtree at node 162; `checked162` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert162 : Certificate 183 1768 1145 := .split ⟨56, of_decide_eq_true rfl⟩ cert163 cert164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked162 : Certificate.checkMask projection candidates clauses 9581092844106548399490582899863146585569452497672603136 95625595411309696863776773319953633335245275136 cert162 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9581092844106548399490582899863146585569452497672603136 95625595411309696863776773319953633335245275136 9581092844106548399490582899863146585641510091710531072 95625595411309696863776773320025690929283203072 ⟨56, of_decide_eq_true rfl⟩ cert163 cert164 (by decide +kernel) checked163 checked164
/-- The coverage subtree at node 160; `checked160` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert160 : Certificate 183 1768 1145 := .split ⟨149, of_decide_eq_true rfl⟩ cert161 cert162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked160 : Certificate.checkMask projection candidates clauses 9581092843392924553137602959334003600844704929481229824 95625595411309696863776773319953633335245275136 cert160 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9581092843392924553137602959334003600844704929481229824 95625595411309696863776773319953633335245275136 9581092844106548399490582899863146585569452497672603136 96339219257662676804305916304678380903436648448 ⟨149, of_decide_eq_true rfl⟩ cert161 cert162 (by decide +kernel) checked161 checked162
/-- The coverage subtree at node 158; `checked158` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert158 : Certificate 183 1768 1145 := .split ⟨159, of_decide_eq_true rfl⟩ cert159 cert160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked158 : Certificate.checkMask projection candidates clauses 9581092112642105887686143857491587242703195101514958336 95625595411309696863776773319953633335245275136 cert158 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9581092112642105887686143857491587242703195101514958336 95625595411309696863776773319953633335245275136 9581092843392924553137602959334003600844704929481229824 826376414076761155965619189678095143163211546624 ⟨159, of_decide_eq_true rfl⟩ cert159 cert160 (by decide +kernel) checked159 checked160
/-- The coverage subtree at node 156; `checked156` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert156 : Certificate 183 1768 1145 := .split ⟨127, of_decide_eq_true rfl⟩ cert157 cert158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked156 : Certificate.checkMask projection candidates clauses 9581092112642105717544960397022355511015891385630852608 95625595411309696863776773319953633335245275136 cert156 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9581092112642105717544960397022355511015891385630852608 95625595411309696863776773319953633335245275136 9581092112642105887686143857491587242703195101514958336 95625595581450880324246005051640937051129380864 ⟨127, of_decide_eq_true rfl⟩ cert157 cert158 (by decide +kernel) checked157 checked158
/-- The coverage subtree at node 154; `checked154` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert154 : Certificate 183 1768 1145 := .split ⟨107, of_decide_eq_true rfl⟩ cert155 cert156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked154 : Certificate.checkMask projection candidates clauses 9581092112642105717544798137745526297652499807620564480 95625595411309696863776773319953633335245275136 cert154 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9581092112642105717544798137745526297652499807620564480 95625595411309696863776773319953633335245275136 9581092112642105717544960397022355511015891385630852608 95625595411309859123053602533317024913255563264 ⟨107, of_decide_eq_true rfl⟩ cert155 cert156 (by decide +kernel) checked155 checked156
/-- The coverage subtree at node 152; `checked152` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert152 : Certificate 183 1768 1145 := .split ⟨178, of_decide_eq_true rfl⟩ cert153 cert154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked152 : Certificate.checkMask projection candidates clauses 9197968227425633502955211380957949001747815027074663936 95625595411309696863776773319953633335245275136 cert152 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9197968227425633502955211380957949001747815027074663936 95625595411309696863776773319953633335245275136 9581092112642105717544798137745526297652499807620564480 383123980842067625899283620564350615858318115791175680 ⟨178, of_decide_eq_true rfl⟩ cert153 cert154 (by decide +kernel) checked153 checked154
/-- The coverage subtree at node 150; `checked150` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert150 : Certificate 183 1768 1145 := .split ⟨171, of_decide_eq_true rfl⟩ cert151 cert152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked150 : Certificate.checkMask projection candidates clauses 9194975072072379813778730234420546054123559677226649088 95625595411309696863776773319953633335245275136 cert150 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194975072072379813778730234420546054123559677226649088 95625595411309696863776773319953633335245275136 9197968227425633502955211380957949001747815027074663936 2993250978849100486178010314176267577888685093289984 ⟨171, of_decide_eq_true rfl⟩ cert151 cert152 (by decide +kernel) checked151 checked152
/-- The coverage subtree at node 148; `checked148` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert148 : Certificate 183 1768 1145 := .split ⟨25, of_decide_eq_true rfl⟩ cert149 cert150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked148 : Certificate.checkMask projection candidates clauses 9194975072072379813778730234420546054123559677193094656 95625595411309696863776773319953633335245275136 cert148 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194975072072379813778730234420546054123559677193094656 95625595411309696863776773319953633335245275136 9194975072072379813778730234420546054123559677226649088 95625595411309696863776773319953633335278829568 ⟨25, of_decide_eq_true rfl⟩ cert149 cert150 (by decide +kernel) checked149 checked150
/-- The coverage subtree at node 146; `checked146` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert146 : Certificate 183 1768 1145 := .split ⟨98, of_decide_eq_true rfl⟩ cert147 cert148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked146 : Certificate.checkMask projection candidates clauses 9194975072072379813778729917507895997066209303017293312 95625595411309696863776773319953633335245275136 cert146 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194975072072379813778729917507895997066209303017293312 95625595411309696863776773319953633335245275136 9194975072072379813778730234420546054123559677193094656 95625595411309697180689423377010983709421076480 ⟨98, of_decide_eq_true rfl⟩ cert147 cert148 (by decide +kernel) checked147 checked148
/-- The coverage subtree at node 175; `checked175` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert175 : Certificate 183 1768 1145 := (.reject ⟨420, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked175 : Certificate.checkMask projection candidates clauses 9194975072072379813778729918745836036351589577916417536 95625595411309696862538833280668253060346150912 cert175 = true := by
  decide +kernel
/-- The coverage subtree at node 145; `checked145` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert145 : Certificate 183 1768 1145 := .split ⟨90, of_decide_eq_true rfl⟩ cert146 cert175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked145 : Certificate.checkMask projection candidates clauses 9194975072072379813778729917507895997066209303017293312 95625595411309696862538833280668253060346150912 cert145 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194975072072379813778729917507895997066209303017293312 95625595411309696862538833280668253060346150912 9194975072072379813778729918745836036351589577916417536 95625595411309696863776773319953633335245275136 ⟨90, of_decide_eq_true rfl⟩ cert146 cert175 (by decide +kernel) checked146 checked175
/-- The coverage subtree at node 176; `checked176` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert176 : Certificate 183 1768 1145 := (.reject ⟨409, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked176 : Certificate.checkMask projection candidates clauses 9194975072072379813778729917662638501976881837379683840 95625595411309696862384090775757580525983760384 cert176 = true := by
  decide +kernel
/-- The coverage subtree at node 144; `checked144` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert144 : Certificate 183 1768 1145 := .split ⟨87, of_decide_eq_true rfl⟩ cert145 cert176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked144 : Certificate.checkMask projection candidates clauses 9194975072072379813778729917507895997066209303017293312 95625595411309696862384090775757580525983760384 cert144 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194975072072379813778729917507895997066209303017293312 95625595411309696862384090775757580525983760384 9194975072072379813778729917662638501976881837379683840 95625595411309696862538833280668253060346150912 ⟨87, of_decide_eq_true rfl⟩ cert145 cert176 (by decide +kernel) checked145 checked176
/-- The coverage subtree at node 177; `checked177` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert177 : Certificate 183 1768 1145 := (.reject ⟨459, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked177 : Certificate.checkMask projection candidates clauses 9194975072072379813778729996736058511330546896561243648 95625595411309696783155928261493242932439810048 cert177 = true := by
  decide +kernel
/-- The coverage subtree at node 143; `checked143` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert143 : Certificate 183 1768 1145 := .split ⟨96, of_decide_eq_true rfl⟩ cert144 cert177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked143 : Certificate.checkMask projection candidates clauses 9194975072072379813778729917507895997066209303017293312 95625595411309696783155928261493242932439810048 cert143 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194975072072379813778729917507895997066209303017293312 95625595411309696783155928261493242932439810048 9194975072072379813778729996736058511330546896561243648 95625595411309696862384090775757580525983760384 ⟨96, of_decide_eq_true rfl⟩ cert144 cert177 (by decide +kernel) checked144 checked177
/-- The coverage subtree at node 25; `checked25` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert25 : Certificate 183 1768 1145 := .split ⟨160, of_decide_eq_true rfl⟩ cert26 cert143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked25 : Certificate.checkMask projection candidates clauses 9194973610570742482875811713823063280783189647084750336 95625595411309696783155928261493242932439810048 cert25 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9194973610570742482875811713823063280783189647084750336 95625595411309696783155928261493242932439810048 9194975072072379813778729917507895997066209303017293312 1557127232742212614986840760977776262588372353024 ⟨160, of_decide_eq_true rfl⟩ cert26 cert143 (by decide +kernel) checked26 checked143
/-- The coverage subtree at node 23; `checked23` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert23 : Certificate 183 1768 1145 := .split ⟨182, of_decide_eq_true rfl⟩ cert24 cert25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked23 : Certificate.checkMask projection candidates clauses 3064991447107187049442423605221826546308233158350341632 95625595411309696783155928261493242932439810048 cert23 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3064991447107187049442423605221826546308233158350341632 95625595411309696783155928261493242932439810048 9194973610570742482875811713823063280783189647084750336 6129982259089150844743084891757164995968199421174218752 ⟨182, of_decide_eq_true rfl⟩ cert24 cert25 (by decide +kernel) checked24 checked25
/-- The coverage subtree at node 21; `checked21` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert21 : Certificate 183 1768 1145 := .split ⟨181, of_decide_eq_true rfl⟩ cert22 cert23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked21 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179070754913983137280 95625595411309696783155928261493242932439810048 cert21 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365375409332725729550921208179070754913983137280 95625595411309696783155928261493242932439810048 3064991447107187049442423605221826546308233158350341632 3064991177357373128026390837456546628730721176807014400 ⟨181, of_decide_eq_true rfl⟩ cert22 cert23 (by decide +kernel) checked22 checked23
/-- The coverage subtree at node 178; `checked178` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert178 : Certificate 183 1768 1145 := (.reject ⟨761, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked178 : Certificate.checkMask projection candidates clauses 368229904718137649313037780117969745186748630528 92771100025897777021039356322594252659674316800 cert178 = true := by
  decide +kernel
/-- The coverage subtree at node 20; `checked20` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert20 : Certificate 183 1768 1145 := .split ⟨151, of_decide_eq_true rfl⟩ cert21 cert178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked20 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179070754913983137280 92771100025897777021039356322594252659674316800 cert20 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365375409332725729550921208179070754913983137280 92771100025897777021039356322594252659674316800 368229904718137649313037780117969745186748630528 95625595411309696783155928261493242932439810048 ⟨151, of_decide_eq_true rfl⟩ cert21 cert178 (by decide +kernel) checked21 checked178
/-- The coverage subtree at node 179; `checked179` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert179 : Certificate 183 1768 1145 := (.reject ⟨758, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked179 : Certificate.checkMask projection candidates clauses 366802657025431689431979494148520250050365883904 91343852333191817139981070353144757523291570176 cert179 = true := by
  decide +kernel
/-- The coverage subtree at node 19; `checked19` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert19 : Certificate 183 1768 1145 := .split ⟨150, of_decide_eq_true rfl⟩ cert20 cert179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked19 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179070754913983137280 91343852333191817139981070353144757523291570176 cert19 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365375409332725729550921208179070754913983137280 91343852333191817139981070353144757523291570176 366802657025431689431979494148520250050365883904 92771100025897777021039356322594252659674316800 ⟨150, of_decide_eq_true rfl⟩ cert20 cert179 (by decide +kernel) checked20 checked179
/-- The coverage subtree at node 180; `checked180` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert180 : Certificate 183 1768 1145 := (.reject ⟨557, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked180 : Certificate.checkMask projection candidates clauses 365375409332736114144638277834327815906641577472 91343852333181432546264000697887696530633129984 cert180 = true := by
  decide +kernel
/-- The coverage subtree at node 18; `checked18` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert18 : Certificate 183 1768 1145 := .split ⟨113, of_decide_eq_true rfl⟩ cert19 cert180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked18 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179070754913983137280 91343852333181432546264000697887696530633129984 cert18 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365375409332725729550921208179070754913983137280 91343852333181432546264000697887696530633129984 365375409332736114144638277834327815906641577472 91343852333191817139981070353144757523291570176 ⟨113, of_decide_eq_true rfl⟩ cert19 cert180 (by decide +kernel) checked19 checked180
/-- The coverage subtree at node 181; `checked181` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert181 : Certificate 183 1768 1145 := (.reject ⟨342, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked181 : Certificate.checkMask projection candidates clauses 365375409332725729550921208188294126950837913088 91343852333181432546264000688664324493778354176 cert181 = true := by
  decide +kernel
/-- The coverage subtree at node 17; `checked17` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert17 : Certificate 183 1768 1145 := .split ⟨63, of_decide_eq_true rfl⟩ cert18 cert181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked17 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179070754913983137280 91343852333181432546264000688664324493778354176 cert17 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365375409332725729550921208179070754913983137280 91343852333181432546264000688664324493778354176 365375409332725729550921208188294126950837913088 91343852333181432546264000697887696530633129984 ⟨63, of_decide_eq_true rfl⟩ cert18 cert181 (by decide +kernel) checked18 checked181
/-- The coverage subtree at node 182; `checked182` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert182 : Certificate 183 1768 1145 := (.reject ⟨33, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked182 : Certificate.checkMask projection candidates clauses 456719261665907161938651510223838443642478921216 158533698643896635765282570240 cert182 = true := by
  decide +kernel
/-- The coverage subtree at node 16; `checked16` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert16 : Certificate 183 1768 1145 := .split ⟨156, of_decide_eq_true rfl⟩ cert17 cert182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked16 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179070754913983137280 158533698643896635765282570240 cert16 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365375409332725729550921208179070754913983137280 158533698643896635765282570240 456719261665907161938651510223838443642478921216 91343852333181432546264000688664324493778354176 ⟨156, of_decide_eq_true rfl⟩ cert17 cert182 (by decide +kernel) checked17 checked182
/-- The coverage subtree at node 14; `checked14` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert14 : Certificate 183 1768 1145 := .split ⟨10, of_decide_eq_true rfl⟩ cert15 cert16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked14 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179070754913983136256 158533698643896635765282570240 cert14 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365375409332725729550921208179070754913983136256 158533698643896635765282570240 365375409332725729550921208179070754913983137280 158533698643896635765282571264 ⟨10, of_decide_eq_true rfl⟩ cert15 cert16 (by decide +kernel) checked15 checked16
/-- The coverage subtree at node 12; `checked12` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert12 : Certificate 183 1768 1145 := .split ⟨9, of_decide_eq_true rfl⟩ cert13 cert14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked12 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179070754913983135744 158533698643896635765282570240 cert12 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365375409332725729550921208179070754913983135744 158533698643896635765282570240 365375409332725729550921208179070754913983136256 158533698643896635765282570752 ⟨9, of_decide_eq_true rfl⟩ cert13 cert14 (by decide +kernel) checked13 checked14
/-- The coverage subtree at node 183; `checked183` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert183 : Certificate 183 1768 1145 := (.reject ⟨462, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked183 : Certificate.checkMask projection candidates clauses 365375409332725729709377533207599430101071036416 77373615367960578194669568 cert183 = true := by
  decide +kernel
/-- The coverage subtree at node 11; `checked11` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert11 : Certificate 183 1768 1145 := .split ⟨97, of_decide_eq_true rfl⟩ cert12 cert183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked11 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179070754913983135744 77373615367960578194669568 cert11 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365375409332725729550921208179070754913983135744 77373615367960578194669568 365375409332725729709377533207599430101071036416 158533698643896635765282570240 ⟨97, of_decide_eq_true rfl⟩ cert12 cert183 (by decide +kernel) checked12 checked183
/-- The coverage subtree at node 184; `checked184` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert184 : Certificate 183 1768 1145 := (.reject ⟨404, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked184 : Certificate.checkMask projection candidates clauses 365375409332725729550998579431526091181164331008 2362912624311013474304 cert184 = true := by
  decide +kernel
/-- The coverage subtree at node 10; `checked10` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert10 : Certificate 183 1768 1145 := .split ⟨86, of_decide_eq_true rfl⟩ cert11 cert184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked10 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179070754913983135744 2362912624311013474304 cert10 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365375409332725729550921208179070754913983135744 2362912624311013474304 365375409332725729550998579431526091181164331008 77373615367960578194669568 ⟨86, of_decide_eq_true rfl⟩ cert11 cert184 (by decide +kernel) checked11 checked184
/-- The coverage subtree at node 185; `checked185` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert185 : Certificate 183 1768 1145 := (.reject ⟨363, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked185 : Certificate.checkMask projection candidates clauses 365375409332725729550921210540253996348805742592 1729382876190867456 cert185 = true := by
  decide +kernel
/-- The coverage subtree at node 9; `checked9` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert9 : Certificate 183 1768 1145 := .split ⟨71, of_decide_eq_true rfl⟩ cert10 cert185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked9 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179070754913983135744 1729382876190867456 cert9 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365375409332725729550921208179070754913983135744 1729382876190867456 365375409332725729550921210540253996348805742592 2362912624311013474304 ⟨71, of_decide_eq_true rfl⟩ cert10 cert185 (by decide +kernel) checked10 checked185
/-- The coverage subtree at node 186; `checked186` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert186 : Certificate 183 1768 1145 := (.reject ⟨323, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked186 : Certificate.checkMask projection candidates clauses 365375409332725729550921208180223676418589982720 576461371584020480 cert186 = true := by
  decide +kernel
/-- The coverage subtree at node 8; `checked8` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert8 : Certificate 183 1768 1145 := .split ⟨60, of_decide_eq_true rfl⟩ cert9 cert186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked8 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179070754913983135744 576461371584020480 cert8 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365375409332725729550921208179070754913983135744 576461371584020480 365375409332725729550921208180223676418589982720 1729382876190867456 ⟨60, of_decide_eq_true rfl⟩ cert9 cert186 (by decide +kernel) checked9 checked186
/-- The coverage subtree at node 187; `checked187` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert187 : Certificate 183 1768 1145 := (.reject ⟨315, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked187 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179647215666286559232 619280596992 cert187 = true := by
  decide +kernel
/-- The coverage subtree at node 7; `checked7` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert7 : Certificate 183 1768 1145 := .split ⟨59, of_decide_eq_true rfl⟩ cert8 cert187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked7 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179070754913983135744 619280596992 cert7 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365375409332725729550921208179070754913983135744 619280596992 365375409332725729550921208179647215666286559232 576461371584020480 ⟨59, of_decide_eq_true rfl⟩ cert8 cert187 (by decide +kernel) checked8 checked187
/-- The coverage subtree at node 188; `checked188` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert188 : Certificate 183 1768 1145 := (.reject ⟨184, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked188 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179070755463738949632 69524783104 cert188 = true := by
  decide +kernel
/-- The coverage subtree at node 6; `checked6` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert6 : Certificate 183 1768 1145 := .split ⟨39, of_decide_eq_true rfl⟩ cert7 cert188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked6 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179070754913983135744 69524783104 cert6 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365375409332725729550921208179070754913983135744 69524783104 365375409332725729550921208179070755463738949632 619280596992 ⟨39, of_decide_eq_true rfl⟩ cert7 cert188 (by decide +kernel) checked7 checked188
/-- The coverage subtree at node 189; `checked189` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert189 : Certificate 183 1768 1145 := (.reject ⟨175, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked189 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179070754982702612480 805306368 cert189 = true := by
  decide +kernel
/-- The coverage subtree at node 5; `checked5` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert5 : Certificate 183 1768 1145 := .split ⟨36, of_decide_eq_true rfl⟩ cert6 cert189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked5 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179070754913983135744 805306368 cert5 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365375409332725729550921208179070754913983135744 805306368 365375409332725729550921208179070754982702612480 69524783104 ⟨36, of_decide_eq_true rfl⟩ cert6 cert189 (by decide +kernel) checked6 checked189
/-- The coverage subtree at node 190; `checked190` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert190 : Certificate 183 1768 1145 := (.reject ⟨119, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked190 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179070754914520006656 268435456 cert190 = true := by
  decide +kernel
/-- The coverage subtree at node 4; `checked4` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert4 : Certificate 183 1768 1145 := .split ⟨29, of_decide_eq_true rfl⟩ cert5 cert190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked4 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179070754913983135744 268435456 cert4 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365375409332725729550921208179070754913983135744 268435456 365375409332725729550921208179070754914520006656 805306368 ⟨29, of_decide_eq_true rfl⟩ cert5 cert190 (by decide +kernel) checked5 checked190
/-- The coverage subtree at node 192; `checked192` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert192 : Certificate 183 1768 1145 := (.reject ⟨81, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked192 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179070754914251571200 562949953421312 cert192 = true := by
  decide +kernel
/-- The coverage subtree at node 194; `checked194` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert194 : Certificate 183 1768 1145 := (.reject ⟨82, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked194 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179071317864204992512 1298074214633706907132624082305024 cert194 = true := by
  decide +kernel
/-- The coverage subtree at node 196; `checked196` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert196 : Certificate 183 1768 1145 := (.reject ⟨83, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked196 : Certificate.checkMask projection candidates clauses 365375409332727027625135841885978450488287297536 166153499473114484112975882535043072 cert196 = true := by
  decide +kernel
/-- The coverage subtree at node 198; `checked198` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert198 : Certificate 183 1768 1145 := (.reject ⟨84, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked198 : Certificate.checkMask projection candidates clauses 365375409332893181124608956370091426370822340608 1329227995784915872903807060280344576 cert198 = true := by
  decide +kernel
/-- The coverage subtree at node 200; `checked200` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert200 : Certificate 183 1768 1145 := (.reject ⟨85, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked200 : Certificate.checkMask projection candidates clauses 365375409334222409120393872242995233431102685184 44601490397061246283071436545296723011960832 cert200 = true := by
  decide +kernel
/-- The coverage subtree at node 202; `checked202` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert202 : Certificate 183 1768 1145 := (.reject ⟨86, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked202 : Certificate.checkMask projection candidates clauses 365420010824619470366676943679540530154114646016 95780971304118053647396689196894323976171195136475136 cert202 = true := by
  decide +kernel
/-- The coverage subtree at node 204; `checked204` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert204 : Certificate 183 1768 1145 := (.reject ⟨227, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked204 : Certificate.checkMask projection candidates clauses 95781336724128878266867055873838003516701349251121152 4503599627370496 cert204 = true := by
  decide +kernel
/-- The coverage subtree at node 206; `checked206` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert206 : Certificate 183 1768 1145 := (.reject ⟨228, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked206 : Certificate.checkMask projection candidates clauses 95781336724128878266867055873838003521204948878491648 633825300114114700748351602688 cert206 = true := by
  decide +kernel
/-- The coverage subtree at node 208; `checked208` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert208 : Certificate 183 1768 1145 := (.reject ⟨229, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked208 : Certificate.checkMask projection candidates clauses 95781336724128878266867689699138117635905697230094336 42535295865117307932921825928971026432 cert208 = true := by
  decide +kernel
/-- The coverage subtree at node 210; `checked210` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert210 : Certificate 183 1768 1145 := (.reject ⟨236, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked210 : Certificate.checkMask projection candidates clauses 95781336724128920802163554816446050557731626201120768 2251799813685248 cert210 = true := by
  decide +kernel
/-- The coverage subtree at node 212; `checked212` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert212 : Certificate 183 1768 1145 := (.reject ⟨489, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked212 : Certificate.checkMask projection candidates clauses 95781336724128920802163554816446050559983426014806016 17592186044416 cert212 = true := by
  decide +kernel
/-- The coverage subtree at node 215; `checked215` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert215 : Certificate 183 1768 1145 := (.reject ⟨611, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked215 : Certificate.checkMask projection candidates clauses 95781336724128920802163554816446050560001018200850432 2596148429267413814265248181387264 cert215 = true := by
  decide +kernel
/-- The coverage subtree at node 217; `checked217` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert217 : Certificate 183 1768 1145 := (.reject ⟨725, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked217 : Certificate.checkMask projection candidates clauses 95781336724128920804759703245713464374266266365460480 1267650600228229401496719982592 cert217 = true := by
  decide +kernel
/-- The coverage subtree at node 219; `checked219` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert219 : Certificate 183 1768 1145 := (.reject ⟨494, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked219 : Certificate.checkMask projection candidates clauses 95781336724128920804760970896313692603667763068665856 47890485652059026823698344598447161988085597585014784 cert219 = true := by
  decide +kernel
/-- The coverage subtree at node 221; `checked221` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert221 : Certificate 183 1768 1145 := (.reject ⟨737, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked221 : Certificate.checkMask projection candidates clauses 143671822376187947628459315494760854591753360636903424 89202980794122492566142873090593446040698880 cert221 = true := by
  decide +kernel
/-- The coverage subtree at node 256; `checked256` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert256 : Certificate 183 1768 1145 := (.reject ⟨1053, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked256 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 3843680756902254574009631608737360116868455343920775176 cert256 = true := by
  decide +kernel
/-- The coverage subtree at node 258; `checked258` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert258 : Certificate 183 1768 1145 := (.reject ⟨96, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked258 : Certificate.checkMask projection candidates clauses 3208662904197168645139275862361522094919825051028029440 778689675170476857292937554441577452909435616252395528 cert258 = true := by
  decide +kernel
/-- The coverage subtree at node 260; `checked260` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert260 : Certificate 183 1768 1145 := (.reject ⟨1101, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked260 : Certificate.checkMask projection candidates clauses 3208662904197168645139275862366357798198283567726854144 6908671838634032290726325663037978484105933588287979528 cert260 = true := by
  decide +kernel
/-- The coverage subtree at node 279; `checked279` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert279 : Certificate 183 1768 1145 := (.reject ⟨478, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked279 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461262848 781753719084433052587503422398723126901928882564268616 cert279 = true := by
  decide +kernel
/-- The coverage subtree at node 281; `checked281` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert281 : Certificate 183 1768 1145 := (.reject ⟨32, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked281 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461263360 781753719084433052587503422398723126901928882564269128 cert281 = true := by
  decide +kernel
/-- The coverage subtree at node 291; `checked291` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert291 : Certificate 183 1768 1145 := (.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨20, of_decide_eq_true rfl⟩)
(.accept ⟨30, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨100, of_decide_eq_true rfl⟩)
(.accept ⟨110, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨258, of_decide_eq_true rfl⟩)
(.accept ⟨268, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨338, of_decide_eq_true rfl⟩)
(.accept ⟨348, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨496, of_decide_eq_true rfl⟩)
(.accept ⟨506, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨576, of_decide_eq_true rfl⟩)
(.accept ⟨586, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨664, of_decide_eq_true rfl⟩)
(.accept ⟨674, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨744, of_decide_eq_true rfl⟩)
(.accept ⟨754, of_decide_eq_true rfl⟩)))))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨22, of_decide_eq_true rfl⟩)
(.accept ⟨32, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨102, of_decide_eq_true rfl⟩)
(.accept ⟨112, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨260, of_decide_eq_true rfl⟩)
(.accept ⟨270, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨340, of_decide_eq_true rfl⟩)
(.accept ⟨350, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨498, of_decide_eq_true rfl⟩)
(.accept ⟨508, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨578, of_decide_eq_true rfl⟩)
(.accept ⟨588, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨666, of_decide_eq_true rfl⟩)
(.accept ⟨676, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨746, of_decide_eq_true rfl⟩)
(.accept ⟨756, of_decide_eq_true rfl⟩))))))
(.reject ⟨173, of_decide_eq_true rfl⟩))))))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1034, of_decide_eq_true rfl⟩)
(.accept ⟨1044, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1114, of_decide_eq_true rfl⟩)
(.accept ⟨1124, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1242, of_decide_eq_true rfl⟩)
(.accept ⟨1252, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1322, of_decide_eq_true rfl⟩)
(.accept ⟨1332, of_decide_eq_true rfl⟩))))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1036, of_decide_eq_true rfl⟩)
(.accept ⟨1046, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1116, of_decide_eq_true rfl⟩)
(.accept ⟨1126, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1244, of_decide_eq_true rfl⟩)
(.accept ⟨1254, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1324, of_decide_eq_true rfl⟩)
(.accept ⟨1334, of_decide_eq_true rfl⟩)))))
(.reject ⟨173, of_decide_eq_true rfl⟩))))))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨120, of_decide_eq_true rfl⟩)
(.accept ⟨130, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨140, of_decide_eq_true rfl⟩)
(.accept ⟨150, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨358, of_decide_eq_true rfl⟩)
(.accept ⟨368, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨378, of_decide_eq_true rfl⟩)
(.accept ⟨388, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨596, of_decide_eq_true rfl⟩)
(.accept ⟨606, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨616, of_decide_eq_true rfl⟩)
(.accept ⟨626, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨764, of_decide_eq_true rfl⟩)
(.accept ⟨774, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨784, of_decide_eq_true rfl⟩)
(.accept ⟨794, of_decide_eq_true rfl⟩)))))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨122, of_decide_eq_true rfl⟩)
(.accept ⟨132, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨142, of_decide_eq_true rfl⟩)
(.accept ⟨152, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨360, of_decide_eq_true rfl⟩)
(.accept ⟨370, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨380, of_decide_eq_true rfl⟩)
(.accept ⟨390, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨598, of_decide_eq_true rfl⟩)
(.accept ⟨608, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨618, of_decide_eq_true rfl⟩)
(.accept ⟨628, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨766, of_decide_eq_true rfl⟩)
(.accept ⟨776, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨786, of_decide_eq_true rfl⟩)
(.accept ⟨796, of_decide_eq_true rfl⟩))))))
(.reject ⟨173, of_decide_eq_true rfl⟩))))))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1134, of_decide_eq_true rfl⟩)
(.accept ⟨1144, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1154, of_decide_eq_true rfl⟩)
(.accept ⟨1164, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1342, of_decide_eq_true rfl⟩)
(.accept ⟨1352, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1362, of_decide_eq_true rfl⟩)
(.accept ⟨1372, of_decide_eq_true rfl⟩))))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1136, of_decide_eq_true rfl⟩)
(.accept ⟨1146, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1156, of_decide_eq_true rfl⟩)
(.accept ⟨1166, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1344, of_decide_eq_true rfl⟩)
(.accept ⟨1354, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1364, of_decide_eq_true rfl⟩)
(.accept ⟨1374, of_decide_eq_true rfl⟩)))))
(.reject ⟨173, of_decide_eq_true rfl⟩))))))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨555, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨93, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨160, of_decide_eq_true rfl⟩)
(.accept ⟨398, of_decide_eq_true rfl⟩))
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨636, of_decide_eq_true rfl⟩)
(.accept ⟨804, of_decide_eq_true rfl⟩)))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨162, of_decide_eq_true rfl⟩)
(.accept ⟨400, of_decide_eq_true rfl⟩))
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨638, of_decide_eq_true rfl⟩)
(.accept ⟨806, of_decide_eq_true rfl⟩))))
(.reject ⟨173, of_decide_eq_true rfl⟩))))))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.accept ⟨1174, of_decide_eq_true rfl⟩)
(.accept ⟨1382, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.accept ⟨1176, of_decide_eq_true rfl⟩)
(.reject ⟨562, of_decide_eq_true rfl⟩))))))
(.reject ⟨812, of_decide_eq_true rfl⟩))))))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨21, of_decide_eq_true rfl⟩)
(.accept ⟨31, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨101, of_decide_eq_true rfl⟩)
(.accept ⟨111, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨259, of_decide_eq_true rfl⟩)
(.accept ⟨269, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨339, of_decide_eq_true rfl⟩)
(.accept ⟨349, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨497, of_decide_eq_true rfl⟩)
(.accept ⟨507, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨577, of_decide_eq_true rfl⟩)
(.accept ⟨587, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨665, of_decide_eq_true rfl⟩)
(.accept ⟨675, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨745, of_decide_eq_true rfl⟩)
(.accept ⟨755, of_decide_eq_true rfl⟩)))))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨23, of_decide_eq_true rfl⟩)
(.accept ⟨33, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨103, of_decide_eq_true rfl⟩)
(.accept ⟨113, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨261, of_decide_eq_true rfl⟩)
(.accept ⟨271, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨341, of_decide_eq_true rfl⟩)
(.accept ⟨351, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨499, of_decide_eq_true rfl⟩)
(.accept ⟨509, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨579, of_decide_eq_true rfl⟩)
(.accept ⟨589, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨667, of_decide_eq_true rfl⟩)
(.accept ⟨677, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨747, of_decide_eq_true rfl⟩)
(.accept ⟨757, of_decide_eq_true rfl⟩))))))
(.reject ⟨173, of_decide_eq_true rfl⟩))))))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1035, of_decide_eq_true rfl⟩)
(.accept ⟨1045, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1115, of_decide_eq_true rfl⟩)
(.accept ⟨1125, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1243, of_decide_eq_true rfl⟩)
(.accept ⟨1253, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1323, of_decide_eq_true rfl⟩)
(.accept ⟨1333, of_decide_eq_true rfl⟩))))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1037, of_decide_eq_true rfl⟩)
(.accept ⟨1047, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1117, of_decide_eq_true rfl⟩)
(.accept ⟨1127, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1245, of_decide_eq_true rfl⟩)
(.accept ⟨1255, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1325, of_decide_eq_true rfl⟩)
(.accept ⟨1335, of_decide_eq_true rfl⟩)))))
(.reject ⟨173, of_decide_eq_true rfl⟩))))))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨121, of_decide_eq_true rfl⟩)
(.accept ⟨131, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨141, of_decide_eq_true rfl⟩)
(.accept ⟨151, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨359, of_decide_eq_true rfl⟩)
(.accept ⟨369, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨379, of_decide_eq_true rfl⟩)
(.accept ⟨389, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨597, of_decide_eq_true rfl⟩)
(.accept ⟨607, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨617, of_decide_eq_true rfl⟩)
(.accept ⟨627, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨765, of_decide_eq_true rfl⟩)
(.accept ⟨775, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨785, of_decide_eq_true rfl⟩)
(.accept ⟨795, of_decide_eq_true rfl⟩)))))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨123, of_decide_eq_true rfl⟩)
(.accept ⟨133, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨143, of_decide_eq_true rfl⟩)
(.accept ⟨153, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨361, of_decide_eq_true rfl⟩)
(.accept ⟨371, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨381, of_decide_eq_true rfl⟩)
(.accept ⟨391, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨599, of_decide_eq_true rfl⟩)
(.accept ⟨609, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨619, of_decide_eq_true rfl⟩)
(.accept ⟨629, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨767, of_decide_eq_true rfl⟩)
(.accept ⟨777, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨787, of_decide_eq_true rfl⟩)
(.accept ⟨797, of_decide_eq_true rfl⟩))))))
(.reject ⟨173, of_decide_eq_true rfl⟩))))))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1135, of_decide_eq_true rfl⟩)
(.accept ⟨1145, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1155, of_decide_eq_true rfl⟩)
(.accept ⟨1165, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1343, of_decide_eq_true rfl⟩)
(.accept ⟨1353, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1363, of_decide_eq_true rfl⟩)
(.accept ⟨1373, of_decide_eq_true rfl⟩))))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1137, of_decide_eq_true rfl⟩)
(.accept ⟨1147, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1157, of_decide_eq_true rfl⟩)
(.accept ⟨1167, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1345, of_decide_eq_true rfl⟩)
(.accept ⟨1355, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1365, of_decide_eq_true rfl⟩)
(.accept ⟨1375, of_decide_eq_true rfl⟩)))))
(.reject ⟨173, of_decide_eq_true rfl⟩))))))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨555, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨93, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨161, of_decide_eq_true rfl⟩)
(.accept ⟨399, of_decide_eq_true rfl⟩))
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨637, of_decide_eq_true rfl⟩)
(.accept ⟨805, of_decide_eq_true rfl⟩)))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨163, of_decide_eq_true rfl⟩)
(.accept ⟨401, of_decide_eq_true rfl⟩))
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨639, of_decide_eq_true rfl⟩)
(.accept ⟨807, of_decide_eq_true rfl⟩))))
(.reject ⟨173, of_decide_eq_true rfl⟩))))))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.accept ⟨1175, of_decide_eq_true rfl⟩)
(.accept ⟨1383, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.accept ⟨1177, of_decide_eq_true rfl⟩)
(.reject ⟨562, of_decide_eq_true rfl⟩))))))
(.reject ⟨812, of_decide_eq_true rfl⟩))))))))))
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨820, of_decide_eq_true rfl⟩)
(.accept ⟨824, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨836, of_decide_eq_true rfl⟩)
(.accept ⟨840, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1396, of_decide_eq_true rfl⟩)
(.accept ⟨1400, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨821, of_decide_eq_true rfl⟩)
(.accept ⟨825, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨837, of_decide_eq_true rfl⟩)
(.accept ⟨841, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1397, of_decide_eq_true rfl⟩)
(.accept ⟨1401, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩))))))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨876, of_decide_eq_true rfl⟩))
(.reject ⟨387, of_decide_eq_true rfl⟩)))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨184, of_decide_eq_true rfl⟩)
(.accept ⟨192, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨422, of_decide_eq_true rfl⟩)
(.accept ⟨430, of_decide_eq_true rfl⟩)))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨186, of_decide_eq_true rfl⟩)
(.accept ⟨194, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨424, of_decide_eq_true rfl⟩)
(.accept ⟨432, of_decide_eq_true rfl⟩))))
(.reject ⟨173, of_decide_eq_true rfl⟩))))))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨185, of_decide_eq_true rfl⟩)
(.accept ⟨193, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨423, of_decide_eq_true rfl⟩)
(.accept ⟨431, of_decide_eq_true rfl⟩)))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨187, of_decide_eq_true rfl⟩)
(.accept ⟨195, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨425, of_decide_eq_true rfl⟩)
(.accept ⟨433, of_decide_eq_true rfl⟩))))
(.reject ⟨173, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨554, of_decide_eq_true rfl⟩))
(.reject ⟨59, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨216, of_decide_eq_true rfl⟩)
(.accept ⟨454, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨218, of_decide_eq_true rfl⟩)
(.accept ⟨456, of_decide_eq_true rfl⟩)))
(.reject ⟨173, of_decide_eq_true rfl⟩))))))))
(.reject ⟨555, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨224, of_decide_eq_true rfl⟩)
(.accept ⟨232, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨462, of_decide_eq_true rfl⟩)
(.accept ⟨470, of_decide_eq_true rfl⟩)))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨226, of_decide_eq_true rfl⟩)
(.accept ⟨234, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨464, of_decide_eq_true rfl⟩)
(.accept ⟨472, of_decide_eq_true rfl⟩))))
(.reject ⟨173, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨217, of_decide_eq_true rfl⟩)
(.accept ⟨455, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨219, of_decide_eq_true rfl⟩)
(.accept ⟨457, of_decide_eq_true rfl⟩)))
(.reject ⟨173, of_decide_eq_true rfl⟩))))))))
(.reject ⟨555, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨225, of_decide_eq_true rfl⟩)
(.accept ⟨233, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨463, of_decide_eq_true rfl⟩)
(.accept ⟨471, of_decide_eq_true rfl⟩)))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨227, of_decide_eq_true rfl⟩)
(.accept ⟨235, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨465, of_decide_eq_true rfl⟩)
(.accept ⟨473, of_decide_eq_true rfl⟩))))
(.reject ⟨173, of_decide_eq_true rfl⟩)))))))))))))
(.reject ⟨876, of_decide_eq_true rfl⟩))
(.reject ⟨810, of_decide_eq_true rfl⟩))))
(.reject ⟨61, of_decide_eq_true rfl⟩)))
(.reject ⟨638, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked291 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461264384 781753719976811309672577083504360263429833327936307288 cert291 = true := by
  decide +kernel
/-- The coverage subtree at node 292; `checked292` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert292 : Certificate 183 1768 1145 := (.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨757, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨864, of_decide_eq_true rfl⟩)
(.accept ⟨874, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨934, of_decide_eq_true rfl⟩)
(.accept ⟨944, of_decide_eq_true rfl⟩)))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨866, of_decide_eq_true rfl⟩)
(.accept ⟨876, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨936, of_decide_eq_true rfl⟩)
(.accept ⟨946, of_decide_eq_true rfl⟩))))
(.reject ⟨173, of_decide_eq_true rfl⟩))))))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1424, of_decide_eq_true rfl⟩)
(.accept ⟨1434, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1426, of_decide_eq_true rfl⟩)
(.accept ⟨1436, of_decide_eq_true rfl⟩)))
(.reject ⟨173, of_decide_eq_true rfl⟩))))))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨865, of_decide_eq_true rfl⟩)
(.accept ⟨875, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨935, of_decide_eq_true rfl⟩)
(.accept ⟨945, of_decide_eq_true rfl⟩)))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨867, of_decide_eq_true rfl⟩)
(.accept ⟨877, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨937, of_decide_eq_true rfl⟩)
(.accept ⟨947, of_decide_eq_true rfl⟩))))
(.reject ⟨173, of_decide_eq_true rfl⟩))))))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1425, of_decide_eq_true rfl⟩)
(.accept ⟨1435, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1427, of_decide_eq_true rfl⟩)
(.accept ⟨1437, of_decide_eq_true rfl⟩)))
(.reject ⟨173, of_decide_eq_true rfl⟩))))))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))))
(.reject ⟨754, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.reject ⟨62, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨516, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨898, of_decide_eq_true rfl⟩)
(.accept ⟨901, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨904, of_decide_eq_true rfl⟩)
(.accept ⟨908, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨968, of_decide_eq_true rfl⟩)
(.accept ⟨971, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨974, of_decide_eq_true rfl⟩)
(.accept ⟨978, of_decide_eq_true rfl⟩))))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨899, of_decide_eq_true rfl⟩)
(.accept ⟨902, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨905, of_decide_eq_true rfl⟩)
(.accept ⟨909, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨969, of_decide_eq_true rfl⟩)
(.accept ⟨972, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨975, of_decide_eq_true rfl⟩)
(.accept ⟨979, of_decide_eq_true rfl⟩)))))
(.reject ⟨173, of_decide_eq_true rfl⟩))))))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1458, of_decide_eq_true rfl⟩)
(.accept ⟨1461, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1464, of_decide_eq_true rfl⟩)
(.accept ⟨1468, of_decide_eq_true rfl⟩)))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1459, of_decide_eq_true rfl⟩)
(.accept ⟨1462, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1465, of_decide_eq_true rfl⟩)
(.accept ⟨1469, of_decide_eq_true rfl⟩))))
(.reject ⟨173, of_decide_eq_true rfl⟩))))))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨990, of_decide_eq_true rfl⟩)
(.accept ⟨993, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨991, of_decide_eq_true rfl⟩)
(.accept ⟨994, of_decide_eq_true rfl⟩)))
(.reject ⟨173, of_decide_eq_true rfl⟩))))))))
(.reject ⟨59, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1004, of_decide_eq_true rfl⟩)
(.accept ⟨1008, of_decide_eq_true rfl⟩))
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1005, of_decide_eq_true rfl⟩)
(.accept ⟨1009, of_decide_eq_true rfl⟩)))
(.reject ⟨173, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨810, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨555, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨912, of_decide_eq_true rfl⟩)
(.accept ⟨982, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.accept ⟨1012, of_decide_eq_true rfl⟩))))
(.reject ⟨561, of_decide_eq_true rfl⟩))
(.reject ⟨560, of_decide_eq_true rfl⟩))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked292 : Certificate.checkMask projection candidates clauses 9338645068374347924925643911496737517397987624652637696 781753719263187463319597142975217278705085759744933976 cert292 = true := by
  decide +kernel
/-- The coverage subtree at node 290; `checked290` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert290 : Certificate 183 1768 1145 := .split ⟨149, of_decide_eq_true rfl⟩ cert291 cert292
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked290 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461264384 781753719263187463319597142975217278705085759744933976 cert290 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461264384 781753719263187463319597142975217278705085759744933976 9338645068374347924925643911496737517397987624652637696 781753719976811309672577083504360263429833327936307288 ⟨149, of_decide_eq_true rfl⟩ cert291 cert292 (by decide +kernel) checked291 checked292
/-- The coverage subtree at node 293; `checked293` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert293 : Certificate 183 1768 1145 := (.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨9, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨11, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨12, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨534, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨40, of_decide_eq_true rfl⟩)
(.split ⟨180, of_decide_eq_true rfl⟩
(.reject ⟨41, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨887, of_decide_eq_true rfl⟩)
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨1190, of_decide_eq_true rfl⟩)
(.accept ⟨1210, of_decide_eq_true rfl⟩))
(.reject ⟨555, of_decide_eq_true rfl⟩))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨1194, of_decide_eq_true rfl⟩)
(.accept ⟨1198, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨1214, of_decide_eq_true rfl⟩)
(.accept ⟨1218, of_decide_eq_true rfl⟩))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨1191, of_decide_eq_true rfl⟩)
(.accept ⟨1211, of_decide_eq_true rfl⟩))
(.reject ⟨555, of_decide_eq_true rfl⟩))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨1195, of_decide_eq_true rfl⟩)
(.accept ⟨1199, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨1215, of_decide_eq_true rfl⟩)
(.accept ⟨1219, of_decide_eq_true rfl⟩))))))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.reject ⟨387, of_decide_eq_true rfl⟩))
(.reject ⟨61, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨757, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨516, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1476, of_decide_eq_true rfl⟩)
(.accept ⟨1478, of_decide_eq_true rfl⟩))))))))
(.reject ⟨560, of_decide_eq_true rfl⟩)))))
(.reject ⟨173, of_decide_eq_true rfl⟩))))))))))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked293 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461264400 781753719263187463319597142975217278705085759744933960 cert293 = true := by
  decide +kernel
/-- The coverage subtree at node 289; `checked289` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert289 : Certificate 183 1768 1145 := .split ⟨4, of_decide_eq_true rfl⟩ cert290 cert293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked289 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461264384 781753719263187463319597142975217278705085759744933960 cert289 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461264384 781753719263187463319597142975217278705085759744933960 9338645067660724078572663970967594532673240056461264400 781753719263187463319597142975217278705085759744933976 ⟨4, of_decide_eq_true rfl⟩ cert290 cert293 (by decide +kernel) checked290 checked293
/-- The coverage subtree at node 294; `checked294` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert294 : Certificate 183 1768 1145 := (.reject ⟨232, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked294 : Certificate.checkMask projection candidates clauses 9338645067839130040160908956099880278854426948509107712 781753719084781501731352157842931532523898867697090632 cert294 = true := by
  decide +kernel
/-- The coverage subtree at node 288; `checked288` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert288 : Certificate 183 1768 1145 := .split ⟨147, of_decide_eq_true rfl⟩ cert289 cert294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked288 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461264384 781753719084781501731352157842931532523898867697090632 cert288 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461264384 781753719084781501731352157842931532523898867697090632 9338645067839130040160908956099880278854426948509107712 781753719263187463319597142975217278705085759744933960 ⟨147, of_decide_eq_true rfl⟩ cert289 cert294 (by decide +kernel) checked289 checked294
/-- The coverage subtree at node 295; `checked295` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert295 : Certificate 183 1768 1145 := (.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨691, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨692, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨424, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨693, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨433, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨696, of_decide_eq_true rfl⟩)
(.split ⟨177, of_decide_eq_true rfl⟩
(.reject ⟨697, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨699, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨700, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨24, of_decide_eq_true rfl⟩)
(.accept ⟨34, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨104, of_decide_eq_true rfl⟩)
(.accept ⟨114, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨262, of_decide_eq_true rfl⟩)
(.accept ⟨272, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨342, of_decide_eq_true rfl⟩)
(.accept ⟨352, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨500, of_decide_eq_true rfl⟩)
(.accept ⟨510, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨580, of_decide_eq_true rfl⟩)
(.accept ⟨590, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨668, of_decide_eq_true rfl⟩)
(.accept ⟨678, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨748, of_decide_eq_true rfl⟩)
(.accept ⟨758, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1038, of_decide_eq_true rfl⟩)
(.accept ⟨1048, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1118, of_decide_eq_true rfl⟩)
(.accept ⟨1128, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1246, of_decide_eq_true rfl⟩)
(.accept ⟨1256, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1326, of_decide_eq_true rfl⟩)
(.accept ⟨1336, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨124, of_decide_eq_true rfl⟩)
(.accept ⟨134, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨144, of_decide_eq_true rfl⟩)
(.accept ⟨154, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨362, of_decide_eq_true rfl⟩)
(.accept ⟨372, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨382, of_decide_eq_true rfl⟩)
(.accept ⟨392, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨600, of_decide_eq_true rfl⟩)
(.accept ⟨610, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨620, of_decide_eq_true rfl⟩)
(.accept ⟨630, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨768, of_decide_eq_true rfl⟩)
(.accept ⟨778, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨788, of_decide_eq_true rfl⟩)
(.accept ⟨798, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1138, of_decide_eq_true rfl⟩)
(.accept ⟨1148, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1158, of_decide_eq_true rfl⟩)
(.accept ⟨1168, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1346, of_decide_eq_true rfl⟩)
(.accept ⟨1356, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1366, of_decide_eq_true rfl⟩)
(.accept ⟨1376, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨25, of_decide_eq_true rfl⟩)
(.accept ⟨35, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨105, of_decide_eq_true rfl⟩)
(.accept ⟨115, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨263, of_decide_eq_true rfl⟩)
(.accept ⟨273, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨343, of_decide_eq_true rfl⟩)
(.accept ⟨353, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨501, of_decide_eq_true rfl⟩)
(.accept ⟨511, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨581, of_decide_eq_true rfl⟩)
(.accept ⟨591, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨669, of_decide_eq_true rfl⟩)
(.accept ⟨679, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨749, of_decide_eq_true rfl⟩)
(.accept ⟨759, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1039, of_decide_eq_true rfl⟩)
(.accept ⟨1049, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1119, of_decide_eq_true rfl⟩)
(.accept ⟨1129, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1247, of_decide_eq_true rfl⟩)
(.accept ⟨1257, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1327, of_decide_eq_true rfl⟩)
(.accept ⟨1337, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨125, of_decide_eq_true rfl⟩)
(.accept ⟨135, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨145, of_decide_eq_true rfl⟩)
(.accept ⟨155, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨363, of_decide_eq_true rfl⟩)
(.accept ⟨373, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨383, of_decide_eq_true rfl⟩)
(.accept ⟨393, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨601, of_decide_eq_true rfl⟩)
(.accept ⟨611, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨621, of_decide_eq_true rfl⟩)
(.accept ⟨631, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨769, of_decide_eq_true rfl⟩)
(.accept ⟨779, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨789, of_decide_eq_true rfl⟩)
(.accept ⟨799, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1139, of_decide_eq_true rfl⟩)
(.accept ⟨1149, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1159, of_decide_eq_true rfl⟩)
(.accept ⟨1169, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1347, of_decide_eq_true rfl⟩)
(.accept ⟨1357, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1367, of_decide_eq_true rfl⟩)
(.accept ⟨1377, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))))))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨188, of_decide_eq_true rfl⟩)
(.accept ⟨196, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨426, of_decide_eq_true rfl⟩)
(.accept ⟨434, of_decide_eq_true rfl⟩)))
(.reject ⟨59, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨220, of_decide_eq_true rfl⟩)
(.accept ⟨228, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨458, of_decide_eq_true rfl⟩)
(.accept ⟨466, of_decide_eq_true rfl⟩)))))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨189, of_decide_eq_true rfl⟩)
(.accept ⟨197, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨427, of_decide_eq_true rfl⟩)
(.accept ⟨435, of_decide_eq_true rfl⟩)))
(.reject ⟨59, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨221, of_decide_eq_true rfl⟩)
(.accept ⟨229, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨459, of_decide_eq_true rfl⟩)
(.accept ⟨467, of_decide_eq_true rfl⟩)))))))
(.reject ⟨810, of_decide_eq_true rfl⟩))))
(.reject ⟨61, of_decide_eq_true rfl⟩)))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.reject ⟨387, of_decide_eq_true rfl⟩))
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨757, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨868, of_decide_eq_true rfl⟩)
(.accept ⟨878, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨938, of_decide_eq_true rfl⟩)
(.accept ⟨948, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1428, of_decide_eq_true rfl⟩)
(.accept ⟨1438, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨869, of_decide_eq_true rfl⟩)
(.accept ⟨879, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨939, of_decide_eq_true rfl⟩)
(.accept ⟨949, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1429, of_decide_eq_true rfl⟩)
(.accept ⟨1439, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩)))))
(.reject ⟨754, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.reject ⟨62, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨516, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨900, of_decide_eq_true rfl⟩)
(.accept ⟨903, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨906, of_decide_eq_true rfl⟩)
(.accept ⟨910, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨970, of_decide_eq_true rfl⟩)
(.accept ⟨973, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨976, of_decide_eq_true rfl⟩)
(.accept ⟨980, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1460, of_decide_eq_true rfl⟩)
(.accept ⟨1463, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1466, of_decide_eq_true rfl⟩)
(.accept ⟨1470, of_decide_eq_true rfl⟩)))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨992, of_decide_eq_true rfl⟩)
(.accept ⟨995, of_decide_eq_true rfl⟩))
(.reject ⟨59, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1006, of_decide_eq_true rfl⟩)
(.accept ⟨1010, of_decide_eq_true rfl⟩))))
(.reject ⟨810, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨814, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨173, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨684, of_decide_eq_true rfl⟩))
(.reject ⟨559, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked295 : Certificate.checkMask projection candidates clauses 9338645067661072527716391011954181028271250187109795328 781753719084433052587625116856345036925888737048559688 cert295 = true := by
  decide +kernel
/-- The coverage subtree at node 287; `checked287` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert287 : Certificate 183 1768 1145 := .split ⟨138, of_decide_eq_true rfl⟩ cert288 cert295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked287 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461264384 781753719084433052587625116856345036925888737048559688 cert287 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461264384 781753719084433052587625116856345036925888737048559688 9338645067661072527716391011954181028271250187109795328 781753719084781501731352157842931532523898867697090632 ⟨138, of_decide_eq_true rfl⟩ cert288 cert295 (by decide +kernel) checked288 checked295
/-- The coverage subtree at node 296; `checked296` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert296 : Certificate 183 1768 1145 := (.reject ⟨528, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked296 : Certificate.checkMask projection candidates clauses 9338645067660724078572745100606009139354935845466408448 781753719084433052587543987217930430244192948043415624 cert296 = true := by
  decide +kernel
/-- The coverage subtree at node 286; `checked286` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert286 : Certificate 183 1768 1145 := .split ⟨106, of_decide_eq_true rfl⟩ cert287 cert296
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked286 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461264384 781753719084433052587543987217930430244192948043415624 cert286 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461264384 781753719084433052587543987217930430244192948043415624 9338645067660724078572745100606009139354935845466408448 781753719084433052587625116856345036925888737048559688 ⟨106, of_decide_eq_true rfl⟩ cert287 cert296 (by decide +kernel) checked287 checked296
/-- The coverage subtree at node 297; `checked297` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert297 : Certificate 183 1768 1145 := (.reject ⟨526, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked297 : Certificate.checkMask projection candidates clauses 9338645067660724078572704535786801836014087950963836416 781753719084433052587503422398723126903345053540843592 cert297 = true := by
  decide +kernel
/-- The coverage subtree at node 285; `checked285` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert285 : Certificate 183 1768 1145 := .split ⟨105, of_decide_eq_true rfl⟩ cert286 cert297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked285 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461264384 781753719084433052587503422398723126903345053540843592 cert285 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461264384 781753719084433052587503422398723126903345053540843592 9338645067660724078572704535786801836014087950963836416 781753719084433052587543987217930430244192948043415624 ⟨105, of_decide_eq_true rfl⟩ cert286 cert297 (by decide +kernel) checked286 checked297
/-- The coverage subtree at node 298; `checked298` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert298 : Certificate 183 1768 1145 := (.reject ⟨233, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked298 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532674365956368107008 781753719084433052587503422398723126902219153634000968 cert298 = true := by
  decide +kernel
/-- The coverage subtree at node 284; `checked284` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert284 : Certificate 183 1768 1145 := .split ⟨50, of_decide_eq_true rfl⟩ cert285 cert298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked284 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461264384 781753719084433052587503422398723126902219153634000968 cert284 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461264384 781753719084433052587503422398723126902219153634000968 9338645067660724078572663970967594532674365956368107008 781753719084433052587503422398723126903345053540843592 ⟨50, of_decide_eq_true rfl⟩ cert285 cert298 (by decide +kernel) checked285 checked298
/-- The coverage subtree at node 299; `checked299` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert299 : Certificate 183 1768 1145 := (.reject ⟨200, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked299 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673248852554286592 781753719084433052587503422398723126902210357540978760 cert299 = true := by
  decide +kernel
/-- The coverage subtree at node 283; `checked283` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert283 : Certificate 183 1768 1145 := .split ⟨43, of_decide_eq_true rfl⟩ cert284 cert299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked283 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461264384 781753719084433052587503422398723126902210357540978760 cert283 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461264384 781753719084433052587503422398723126902210357540978760 9338645067660724078572663970967594532673248852554286592 781753719084433052587503422398723126902219153634000968 ⟨43, of_decide_eq_true rfl⟩ cert284 cert299 (by decide +kernel) checked284 checked299
/-- The coverage subtree at node 300; `checked300` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert300 : Certificate 183 1768 1145 := (.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨75, of_decide_eq_true rfl⟩)
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨204, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨205, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨206, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨207, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨209, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨210, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.reject ⟨212, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨424, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨433, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨26, of_decide_eq_true rfl⟩)
(.accept ⟨36, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨106, of_decide_eq_true rfl⟩)
(.accept ⟨116, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨264, of_decide_eq_true rfl⟩)
(.accept ⟨274, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨344, of_decide_eq_true rfl⟩)
(.accept ⟨354, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨502, of_decide_eq_true rfl⟩)
(.accept ⟨512, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨582, of_decide_eq_true rfl⟩)
(.accept ⟨592, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨670, of_decide_eq_true rfl⟩)
(.accept ⟨680, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨750, of_decide_eq_true rfl⟩)
(.accept ⟨760, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1040, of_decide_eq_true rfl⟩)
(.accept ⟨1050, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1120, of_decide_eq_true rfl⟩)
(.accept ⟨1130, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1248, of_decide_eq_true rfl⟩)
(.accept ⟨1258, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1328, of_decide_eq_true rfl⟩)
(.accept ⟨1338, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨27, of_decide_eq_true rfl⟩)
(.accept ⟨37, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨107, of_decide_eq_true rfl⟩)
(.accept ⟨117, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨265, of_decide_eq_true rfl⟩)
(.accept ⟨275, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨345, of_decide_eq_true rfl⟩)
(.accept ⟨355, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨503, of_decide_eq_true rfl⟩)
(.accept ⟨513, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨583, of_decide_eq_true rfl⟩)
(.accept ⟨593, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨671, of_decide_eq_true rfl⟩)
(.accept ⟨681, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨751, of_decide_eq_true rfl⟩)
(.accept ⟨761, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1041, of_decide_eq_true rfl⟩)
(.accept ⟨1051, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1121, of_decide_eq_true rfl⟩)
(.accept ⟨1131, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1249, of_decide_eq_true rfl⟩)
(.accept ⟨1259, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1329, of_decide_eq_true rfl⟩)
(.accept ⟨1339, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨822, of_decide_eq_true rfl⟩)
(.accept ⟨826, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨838, of_decide_eq_true rfl⟩)
(.accept ⟨842, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1398, of_decide_eq_true rfl⟩)
(.accept ⟨1402, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨823, of_decide_eq_true rfl⟩)
(.accept ⟨827, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨839, of_decide_eq_true rfl⟩)
(.accept ⟨843, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1399, of_decide_eq_true rfl⟩)
(.accept ⟨1403, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩))))))
(.reject ⟨875, of_decide_eq_true rfl⟩)))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨757, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨870, of_decide_eq_true rfl⟩)
(.accept ⟨880, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨940, of_decide_eq_true rfl⟩)
(.accept ⟨950, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1430, of_decide_eq_true rfl⟩)
(.accept ⟨1440, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨871, of_decide_eq_true rfl⟩)
(.accept ⟨881, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨941, of_decide_eq_true rfl⟩)
(.accept ⟨951, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1431, of_decide_eq_true rfl⟩)
(.accept ⟨1441, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩))))))))
(.reject ⟨754, of_decide_eq_true rfl⟩)))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨126, of_decide_eq_true rfl⟩)
(.accept ⟨136, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨146, of_decide_eq_true rfl⟩)
(.accept ⟨156, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨364, of_decide_eq_true rfl⟩)
(.accept ⟨374, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨384, of_decide_eq_true rfl⟩)
(.accept ⟨394, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨602, of_decide_eq_true rfl⟩)
(.accept ⟨612, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨622, of_decide_eq_true rfl⟩)
(.accept ⟨632, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨770, of_decide_eq_true rfl⟩)
(.accept ⟨780, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨790, of_decide_eq_true rfl⟩)
(.accept ⟨800, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1140, of_decide_eq_true rfl⟩)
(.accept ⟨1150, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1160, of_decide_eq_true rfl⟩)
(.accept ⟨1170, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1348, of_decide_eq_true rfl⟩)
(.accept ⟨1358, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1368, of_decide_eq_true rfl⟩)
(.accept ⟨1378, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨555, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨164, of_decide_eq_true rfl⟩)
(.accept ⟨402, of_decide_eq_true rfl⟩))
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨640, of_decide_eq_true rfl⟩)
(.accept ⟨808, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.accept ⟨1178, of_decide_eq_true rfl⟩)
(.accept ⟨1384, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩))))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨127, of_decide_eq_true rfl⟩)
(.accept ⟨137, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨147, of_decide_eq_true rfl⟩)
(.accept ⟨157, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨365, of_decide_eq_true rfl⟩)
(.accept ⟨375, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨385, of_decide_eq_true rfl⟩)
(.accept ⟨395, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨603, of_decide_eq_true rfl⟩)
(.accept ⟨613, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨623, of_decide_eq_true rfl⟩)
(.accept ⟨633, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨771, of_decide_eq_true rfl⟩)
(.accept ⟨781, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨791, of_decide_eq_true rfl⟩)
(.accept ⟨801, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1141, of_decide_eq_true rfl⟩)
(.accept ⟨1151, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1161, of_decide_eq_true rfl⟩)
(.accept ⟨1171, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1349, of_decide_eq_true rfl⟩)
(.accept ⟨1359, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1369, of_decide_eq_true rfl⟩)
(.accept ⟨1379, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨555, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨165, of_decide_eq_true rfl⟩)
(.accept ⟨403, of_decide_eq_true rfl⟩))
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨641, of_decide_eq_true rfl⟩)
(.accept ⟨809, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.accept ⟨1179, of_decide_eq_true rfl⟩)
(.accept ⟨1385, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩))))))))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.reject ⟨757, of_decide_eq_true rfl⟩)))
(.reject ⟨225, of_decide_eq_true rfl⟩)))
(.reject ⟨201, of_decide_eq_true rfl⟩))
(.reject ⟨196, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.reject ⟨193, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨691, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨696, of_decide_eq_true rfl⟩)
(.split ⟨177, of_decide_eq_true rfl⟩
(.reject ⟨697, of_decide_eq_true rfl⟩)
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨28, of_decide_eq_true rfl⟩)
(.accept ⟨38, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨108, of_decide_eq_true rfl⟩)
(.accept ⟨118, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨266, of_decide_eq_true rfl⟩)
(.accept ⟨276, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨346, of_decide_eq_true rfl⟩)
(.accept ⟨356, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨504, of_decide_eq_true rfl⟩)
(.accept ⟨514, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨584, of_decide_eq_true rfl⟩)
(.accept ⟨594, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨672, of_decide_eq_true rfl⟩)
(.accept ⟨682, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨752, of_decide_eq_true rfl⟩)
(.accept ⟨762, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1042, of_decide_eq_true rfl⟩)
(.accept ⟨1052, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1122, of_decide_eq_true rfl⟩)
(.accept ⟨1132, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1250, of_decide_eq_true rfl⟩)
(.accept ⟨1260, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1330, of_decide_eq_true rfl⟩)
(.accept ⟨1340, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨128, of_decide_eq_true rfl⟩)
(.accept ⟨138, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨148, of_decide_eq_true rfl⟩)
(.accept ⟨158, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨366, of_decide_eq_true rfl⟩)
(.accept ⟨376, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨386, of_decide_eq_true rfl⟩)
(.accept ⟨396, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨604, of_decide_eq_true rfl⟩)
(.accept ⟨614, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨624, of_decide_eq_true rfl⟩)
(.accept ⟨634, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨772, of_decide_eq_true rfl⟩)
(.accept ⟨782, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨792, of_decide_eq_true rfl⟩)
(.accept ⟨802, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1142, of_decide_eq_true rfl⟩)
(.accept ⟨1152, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1162, of_decide_eq_true rfl⟩)
(.accept ⟨1172, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1350, of_decide_eq_true rfl⟩)
(.accept ⟨1360, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1370, of_decide_eq_true rfl⟩)
(.accept ⟨1380, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨555, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨166, of_decide_eq_true rfl⟩)
(.accept ⟨404, of_decide_eq_true rfl⟩))
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨642, of_decide_eq_true rfl⟩)
(.accept ⟨810, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.accept ⟨1180, of_decide_eq_true rfl⟩)
(.accept ⟨1386, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩))))))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨29, of_decide_eq_true rfl⟩)
(.accept ⟨39, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨109, of_decide_eq_true rfl⟩)
(.accept ⟨119, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨267, of_decide_eq_true rfl⟩)
(.accept ⟨277, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨347, of_decide_eq_true rfl⟩)
(.accept ⟨357, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨505, of_decide_eq_true rfl⟩)
(.accept ⟨515, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨585, of_decide_eq_true rfl⟩)
(.accept ⟨595, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨673, of_decide_eq_true rfl⟩)
(.accept ⟨683, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨753, of_decide_eq_true rfl⟩)
(.accept ⟨763, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1043, of_decide_eq_true rfl⟩)
(.accept ⟨1053, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1123, of_decide_eq_true rfl⟩)
(.accept ⟨1133, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1251, of_decide_eq_true rfl⟩)
(.accept ⟨1261, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1331, of_decide_eq_true rfl⟩)
(.accept ⟨1341, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨129, of_decide_eq_true rfl⟩)
(.accept ⟨139, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨149, of_decide_eq_true rfl⟩)
(.accept ⟨159, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨367, of_decide_eq_true rfl⟩)
(.accept ⟨377, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨387, of_decide_eq_true rfl⟩)
(.accept ⟨397, of_decide_eq_true rfl⟩))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨605, of_decide_eq_true rfl⟩)
(.accept ⟨615, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨625, of_decide_eq_true rfl⟩)
(.accept ⟨635, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨773, of_decide_eq_true rfl⟩)
(.accept ⟨783, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨793, of_decide_eq_true rfl⟩)
(.accept ⟨803, of_decide_eq_true rfl⟩)))))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1143, of_decide_eq_true rfl⟩)
(.accept ⟨1153, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1163, of_decide_eq_true rfl⟩)
(.accept ⟨1173, of_decide_eq_true rfl⟩)))
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1351, of_decide_eq_true rfl⟩)
(.accept ⟨1361, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1371, of_decide_eq_true rfl⟩)
(.accept ⟨1381, of_decide_eq_true rfl⟩))))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨555, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨167, of_decide_eq_true rfl⟩)
(.accept ⟨405, of_decide_eq_true rfl⟩))
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨643, of_decide_eq_true rfl⟩)
(.accept ⟨811, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.accept ⟨1181, of_decide_eq_true rfl⟩)
(.accept ⟨1387, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨190, of_decide_eq_true rfl⟩)
(.accept ⟨198, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨428, of_decide_eq_true rfl⟩)
(.accept ⟨436, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨191, of_decide_eq_true rfl⟩)
(.accept ⟨199, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨429, of_decide_eq_true rfl⟩)
(.accept ⟨437, of_decide_eq_true rfl⟩)))))
(.reject ⟨554, of_decide_eq_true rfl⟩))
(.reject ⟨59, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨222, of_decide_eq_true rfl⟩)
(.accept ⟨460, of_decide_eq_true rfl⟩))
(.reject ⟨555, of_decide_eq_true rfl⟩))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨230, of_decide_eq_true rfl⟩)
(.accept ⟨236, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨468, of_decide_eq_true rfl⟩)
(.accept ⟨474, of_decide_eq_true rfl⟩))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨223, of_decide_eq_true rfl⟩)
(.accept ⟨461, of_decide_eq_true rfl⟩))
(.reject ⟨555, of_decide_eq_true rfl⟩))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨231, of_decide_eq_true rfl⟩)
(.accept ⟨237, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨469, of_decide_eq_true rfl⟩)
(.accept ⟨475, of_decide_eq_true rfl⟩))))))))
(.reject ⟨810, of_decide_eq_true rfl⟩))))
(.reject ⟨61, of_decide_eq_true rfl⟩)))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.reject ⟨387, of_decide_eq_true rfl⟩))
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨757, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨872, of_decide_eq_true rfl⟩)
(.accept ⟨882, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨942, of_decide_eq_true rfl⟩)
(.accept ⟨952, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1432, of_decide_eq_true rfl⟩)
(.accept ⟨1442, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨873, of_decide_eq_true rfl⟩)
(.accept ⟨883, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨943, of_decide_eq_true rfl⟩)
(.accept ⟨953, of_decide_eq_true rfl⟩)))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1433, of_decide_eq_true rfl⟩)
(.accept ⟨1443, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩)))))
(.reject ⟨754, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.reject ⟨62, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨516, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨907, of_decide_eq_true rfl⟩)
(.accept ⟨977, of_decide_eq_true rfl⟩))
(.reject ⟨555, of_decide_eq_true rfl⟩))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨911, of_decide_eq_true rfl⟩)
(.accept ⟨913, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨981, of_decide_eq_true rfl⟩)
(.accept ⟨983, of_decide_eq_true rfl⟩))))
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1467, of_decide_eq_true rfl⟩)
(.accept ⟨1471, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩))
(.reject ⟨561, of_decide_eq_true rfl⟩)))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨59, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨1007, of_decide_eq_true rfl⟩)
(.reject ⟨555, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨1011, of_decide_eq_true rfl⟩)
(.accept ⟨1013, of_decide_eq_true rfl⟩)))
(.reject ⟨810, of_decide_eq_true rfl⟩)))))))))))))))))))))
(.reject ⟨527, of_decide_eq_true rfl⟩))
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨9, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨11, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨12, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨193, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨534, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨40, of_decide_eq_true rfl⟩)
(.split ⟨180, of_decide_eq_true rfl⟩
(.reject ⟨41, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨696, of_decide_eq_true rfl⟩)
(.split ⟨177, of_decide_eq_true rfl⟩
(.reject ⟨697, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨887, of_decide_eq_true rfl⟩)
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨1192, of_decide_eq_true rfl⟩)
(.accept ⟨1212, of_decide_eq_true rfl⟩))
(.reject ⟨555, of_decide_eq_true rfl⟩))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨1196, of_decide_eq_true rfl⟩)
(.accept ⟨1200, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨1216, of_decide_eq_true rfl⟩)
(.accept ⟨1220, of_decide_eq_true rfl⟩))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨1193, of_decide_eq_true rfl⟩)
(.accept ⟨1213, of_decide_eq_true rfl⟩))
(.reject ⟨555, of_decide_eq_true rfl⟩))
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨1197, of_decide_eq_true rfl⟩)
(.accept ⟨1201, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.accept ⟨1217, of_decide_eq_true rfl⟩)
(.accept ⟨1221, of_decide_eq_true rfl⟩))))))
(.reject ⟨529, of_decide_eq_true rfl⟩))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.reject ⟨387, of_decide_eq_true rfl⟩))
(.reject ⟨61, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨757, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨516, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1477, of_decide_eq_true rfl⟩)
(.accept ⟨1479, of_decide_eq_true rfl⟩))))))))
(.reject ⟨561, of_decide_eq_true rfl⟩)))))))))))))))))))))))))
(.reject ⟨510, of_decide_eq_true rfl⟩)))))
(.reject ⟨215, of_decide_eq_true rfl⟩))))))))
(.reject ⟨171, of_decide_eq_true rfl⟩)))))
(.reject ⟨69, of_decide_eq_true rfl⟩)))
(.reject ⟨191, of_decide_eq_true rfl⟩)))
(.reject ⟨64, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked300 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673521531437975040 781753719084433052587503422398723126901928882564268104 cert300 = true := by
  decide +kernel
/-- The coverage subtree at node 282; `checked282` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert282 : Certificate 183 1768 1145 := .split ⟨48, of_decide_eq_true rfl⟩ cert283 cert300
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked282 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461264384 781753719084433052587503422398723126901928882564268104 cert282 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461264384 781753719084433052587503422398723126901928882564268104 9338645067660724078572663970967594532673521531437975040 781753719084433052587503422398723126902210357540978760 ⟨48, of_decide_eq_true rfl⟩ cert283 cert300 (by decide +kernel) checked283 checked300
/-- The coverage subtree at node 280; `checked280` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert280 : Certificate 183 1768 1145 := .split ⟨10, of_decide_eq_true rfl⟩ cert281 cert282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked280 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461263360 781753719084433052587503422398723126901928882564268104 cert280 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461263360 781753719084433052587503422398723126901928882564268104 9338645067660724078572663970967594532673240056461264384 781753719084433052587503422398723126901928882564269128 ⟨10, of_decide_eq_true rfl⟩ cert281 cert282 (by decide +kernel) checked281 checked282
/-- The coverage subtree at node 278; `checked278` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert278 : Certificate 183 1768 1145 := .split ⟨9, of_decide_eq_true rfl⟩ cert279 cert280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked278 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461262848 781753719084433052587503422398723126901928882564268104 cert278 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461262848 781753719084433052587503422398723126901928882564268104 9338645067660724078572663970967594532673240056461263360 781753719084433052587503422398723126901928882564268616 ⟨9, of_decide_eq_true rfl⟩ cert279 cert280 (by decide +kernel) checked279 checked280
/-- The coverage subtree at node 301; `checked301` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert301 : Certificate 183 1768 1145 := (.reject ⟨23, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked301 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461262912 781753719084433052587503422398723126901928882564268040 cert301 = true := by
  decide +kernel
/-- The coverage subtree at node 277; `checked277` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert277 : Certificate 183 1768 1145 := .split ⟨6, of_decide_eq_true rfl⟩ cert278 cert301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked277 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461262848 781753719084433052587503422398723126901928882564268040 cert277 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461262848 781753719084433052587503422398723126901928882564268040 9338645067660724078572663970967594532673240056461262912 781753719084433052587503422398723126901928882564268104 ⟨6, of_decide_eq_true rfl⟩ cert278 cert301 (by decide +kernel) checked278 checked301
/-- The coverage subtree at node 302; `checked302` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert302 : Certificate 183 1768 1145 := (.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨361, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨9, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨11, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨12, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.reject ⟨362, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨199, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨200, of_decide_eq_true rfl⟩)
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨75, of_decide_eq_true rfl⟩)
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨193, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨204, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨205, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨206, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨207, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨209, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨210, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨366, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨367, of_decide_eq_true rfl⟩)
(.split ⟨163, of_decide_eq_true rfl⟩
(.reject ⟨358, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨369, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨370, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨371, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨376, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨353, of_decide_eq_true rfl⟩)
(.split ⟨149, of_decide_eq_true rfl⟩
(.reject ⟨378, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨424, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨433, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨534, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨555, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨40, of_decide_eq_true rfl⟩)
(.split ⟨180, of_decide_eq_true rfl⟩
(.reject ⟨41, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨673, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨682, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨696, of_decide_eq_true rfl⟩)
(.split ⟨177, of_decide_eq_true rfl⟩
(.reject ⟨697, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨757, of_decide_eq_true rfl⟩)
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.accept ⟨1480, of_decide_eq_true rfl⟩))
(.reject ⟨868, of_decide_eq_true rfl⟩)))))
(.reject ⟨413, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨510, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨375, of_decide_eq_true rfl⟩)))
(.reject ⟨372, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨215, of_decide_eq_true rfl⟩)))))))
(.reject ⟨171, of_decide_eq_true rfl⟩)))))
(.reject ⟨69, of_decide_eq_true rfl⟩))))
(.reject ⟨191, of_decide_eq_true rfl⟩)))
(.reject ⟨64, of_decide_eq_true rfl⟩)))))))))))))))
(.reject ⟨234, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked302 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967596893856481491283869696 781753719084433052587503422398720765718687447741661192 cert302 = true := by
  decide +kernel
/-- The coverage subtree at node 276; `checked276` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert276 : Certificate 183 1768 1145 := .split ⟨71, of_decide_eq_true rfl⟩ cert277 cert302
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked276 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461262848 781753719084433052587503422398720765718687447741661192 cert276 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461262848 781753719084433052587503422398720765718687447741661192 9338645067660724078572663970967596893856481491283869696 781753719084433052587503422398723126901928882564268040 ⟨71, of_decide_eq_true rfl⟩ cert277 cert302 (by decide +kernel) checked277 checked302
/-- The coverage subtree at node 303; `checked303` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert303 : Certificate 183 1768 1145 := (.reject ⟨484, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked303 : Certificate.checkMask projection candidates clauses 9338645067660724078572664287880244589730590430637064192 781753719084433052587503105486070708661337073565859848 cert303 = true := by
  decide +kernel
/-- The coverage subtree at node 275; `checked275` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert275 : Certificate 183 1768 1145 := .split ⟨98, of_decide_eq_true rfl⟩ cert276 cert303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked275 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461262848 781753719084433052587503105486070708661337073565859848 cert275 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461262848 781753719084433052587503105486070708661337073565859848 9338645067660724078572664287880244589730590430637064192 781753719084433052587503422398720765718687447741661192 ⟨98, of_decide_eq_true rfl⟩ cert276 cert303 (by decide +kernel) checked276 checked303
/-- The coverage subtree at node 304; `checked304` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert304 : Certificate 183 1768 1145 := (.reject ⟨866, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked304 : Certificate.checkMask projection candidates clauses 9341638223013977767749145117504997480297495406309277696 778760563731179363411021958948667761037081723717845000 cert304 = true := by
  decide +kernel
/-- The coverage subtree at node 274; `checked274` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert274 : Certificate 183 1768 1145 := .split ⟨171, of_decide_eq_true rfl⟩ cert275 cert304
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked274 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778760563731179363411021958948667761037081723717845000 cert274 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778760563731179363411021958948667761037081723717845000 9341638223013977767749145117504997480297495406309277696 781753719084433052587503105486070708661337073565859848 ⟨171, of_decide_eq_true rfl⟩ cert275 cert304 (by decide +kernel) checked275 checked304
/-- The coverage subtree at node 305; `checked305` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert305 : Certificate 183 1768 1145 := (.reject ⟨723, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked305 : Certificate.checkMask projection candidates clauses 9338645067683024823771194594109130250945888417967243264 778760563708878618212491335807132042764433362211864584 cert305 = true := by
  decide +kernel
/-- The coverage subtree at node 273; `checked273` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert273 : Certificate 183 1768 1145 := .split ⟨144, of_decide_eq_true rfl⟩ cert274 cert305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked273 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778760563708878618212491335807132042764433362211864584 cert273 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778760563708878618212491335807132042764433362211864584 9338645067683024823771194594109130250945888417967243264 778760563731179363411021958948667761037081723717845000 ⟨144, of_decide_eq_true rfl⟩ cert274 cert305 (by decide +kernel) checked274 checked305
/-- The coverage subtree at node 306; `checked306` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert306 : Certificate 183 1768 1145 := (.reject ⟨844, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked306 : Certificate.checkMask projection candidates clauses 9338691835713118667466046488882241453729869046302638080 778713795656484029319108817892485121707804372370489352 cert306 = true := by
  decide +kernel
/-- The coverage subtree at node 272; `checked272` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert272 : Certificate 183 1768 1145 := .split ⟨165, of_decide_eq_true rfl⟩ cert273 cert306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked272 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778713795656484029319108817892485121707804372370489352 cert272 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778713795656484029319108817892485121707804372370489352 9338691835713118667466046488882241453729869046302638080 778760563708878618212491335807132042764433362211864584 ⟨165, of_decide_eq_true rfl⟩ cert273 cert306 (by decide +kernel) checked273 checked306
/-- The coverage subtree at node 307; `checked307` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert307 : Certificate 183 1768 1145 := (.reject ⟨94, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked307 : Certificate.checkMask projection candidates clauses 9338645067660724163643255701202210398516891914403315712 778713795656483944248517087657869255864152514428436488 cert307 = true := by
  decide +kernel
/-- The coverage subtree at node 271; `checked271` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert271 : Certificate 183 1768 1145 := .split ⟨126, of_decide_eq_true rfl⟩ cert272 cert307
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked271 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778713795656483944248517087657869255864152514428436488 cert271 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778713795656483944248517087657869255864152514428436488 9338645067660724163643255701202210398516891914403315712 778713795656484029319108817892485121707804372370489352 ⟨126, of_decide_eq_true rfl⟩ cert272 cert307 (by decide +kernel) checked272 checked307
/-- The coverage subtree at node 308; `checked308` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert308 : Certificate 183 1768 1145 := (.reject ⟨842, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked308 : Certificate.checkMask projection candidates clauses 9338668451686921373019355229924917993201554551381950464 778690411630286649801825828700545795335838019507748872 cert308 = true := by
  decide +kernel
/-- The coverage subtree at node 270; `checked270` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert270 : Certificate 183 1768 1145 := .split ⟨164, of_decide_eq_true rfl⟩ cert271 cert308
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked270 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778690411630286649801825828700545795335838019507748872 cert270 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778690411630286649801825828700545795335838019507748872 9338668451686921373019355229924917993201554551381950464 778713795656483944248517087657869255864152514428436488 ⟨164, of_decide_eq_true rfl⟩ cert271 cert308 (by decide +kernel) checked271 checked308
/-- The coverage subtree at node 309; `checked309` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert309 : Certificate 183 1768 1145 := (.reject ⟨765, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked309 : Certificate.checkMask projection candidates clauses 9338645073369714849396503495200738410471220601992249344 778690405921295878977986304467401917537857473976762376 cert309 = true := by
  decide +kernel
/-- The coverage subtree at node 269; `checked269` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert269 : Certificate 183 1768 1145 := .split ⟨152, of_decide_eq_true rfl⟩ cert270 cert309
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked269 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778690405921295878977986304467401917537857473976762376 cert269 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778690405921295878977986304467401917537857473976762376 9338645073369714849396503495200738410471220601992249344 778690411630286649801825828700545795335838019507748872 ⟨152, of_decide_eq_true rfl⟩ cert270 cert309 (by decide +kernel) checked270 checked309
/-- The coverage subtree at node 310; `checked310` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert310 : Certificate 183 1768 1145 := (.reject ⟨815, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked310 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461295616 778690405921295878977986304467401917537857473976729608 cert310 = true := by
  decide +kernel
/-- The coverage subtree at node 268; `checked268` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert268 : Certificate 183 1768 1145 := .split ⟨15, of_decide_eq_true rfl⟩ cert269 cert310
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked268 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778690405921295878977986304467401917537857473976729608 cert268 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778690405921295878977986304467401917537857473976729608 9338645067660724078572663970967594532673240056461295616 778690405921295878977986304467401917537857473976762376 ⟨15, of_decide_eq_true rfl⟩ cert269 cert310 (by decide +kernel) checked269 checked310
/-- The coverage subtree at node 311; `checked311` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert311 : Certificate 183 1768 1145 := (.reject ⟨625, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked311 : Certificate.checkMask projection candidates clauses 9338645067660724089206487937246921515903696538704019456 778690405921295868344162338188074934307400991733973000 cert311 = true := by
  decide +kernel
/-- The coverage subtree at node 267; `checked267` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert267 : Certificate 183 1768 1145 := .split ⟨123, of_decide_eq_true rfl⟩ cert268 cert311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked267 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778690405921295868344162338188074934307400991733973000 cert267 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778690405921295868344162338188074934307400991733973000 9338645067660724089206487937246921515903696538704019456 778690405921295878977986304467401917537857473976729608 ⟨123, of_decide_eq_true rfl⟩ cert268 cert311 (by decide +kernel) checked268 checked311
/-- The coverage subtree at node 312; `checked312` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert312 : Certificate 183 1768 1145 := (.reject ⟨639, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked312 : Certificate.checkMask projection candidates clauses 9338645067660724418855030891906057996047847488229474304 778690405921295528061795417249611470932793559965761544 cert312 = true := by
  decide +kernel
/-- The coverage subtree at node 266; `checked266` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert266 : Certificate 183 1768 1145 := .split ⟨128, of_decide_eq_true rfl⟩ cert267 cert312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked266 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778690405921295528061795417249611470932793559965761544 cert266 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778690405921295528061795417249611470932793559965761544 9338645067660724418855030891906057996047847488229474304 778690405921295868344162338188074934307400991733973000 ⟨128, of_decide_eq_true rfl⟩ cert267 cert312 (by decide +kernel) checked267 checked312
/-- The coverage subtree at node 313; `checked313` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert313 : Certificate 183 1768 1145 := (.reject ⟨627, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked313 : Certificate.checkMask projection candidates clauses 9338645067660724083889575954107258024288468297582641152 778690405921295522744883434109947979317565318844383240 cert313 = true := by
  decide +kernel
/-- The coverage subtree at node 265; `checked265` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert265 : Certificate 183 1768 1145 := .split ⟨122, of_decide_eq_true rfl⟩ cert266 cert313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked265 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778690405921295522744883434109947979317565318844383240 cert265 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778690405921295522744883434109947979317565318844383240 9338645067660724083889575954107258024288468297582641152 778690405921295528061795417249611470932793559965761544 ⟨122, of_decide_eq_true rfl⟩ cert266 cert313 (by decide +kernel) checked266 checked313
/-- The coverage subtree at node 314; `checked314` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert314 : Certificate 183 1768 1145 := (.reject ⟨533, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked314 : Certificate.checkMask projection candidates clauses 9338645067660724078572988489521252959400023212481839104 778690405921295522744558915556289552590782162823806984 cert314 = true := by
  decide +kernel
/-- The coverage subtree at node 264; `checked264` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert264 : Certificate 183 1768 1145 := .split ⟨108, of_decide_eq_true rfl⟩ cert265 cert314
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked264 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778690405921295522744558915556289552590782162823806984 cert264 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778690405921295522744558915556289552590782162823806984 9338645067660724078572988489521252959400023212481839104 778690405921295522744883434109947979317565318844383240 ⟨108, of_decide_eq_true rfl⟩ cert265 cert314 (by decide +kernel) checked265 checked314
/-- The coverage subtree at node 315; `checked315` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert315 : Certificate 183 1768 1145 := (.reject ⟨531, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked315 : Certificate.checkMask projection candidates clauses 9338645067660724078572826230244423746036631634471550976 778690405921295522744396656279460339227390584813518856 cert315 = true := by
  decide +kernel
/-- The coverage subtree at node 263; `checked263` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert263 : Certificate 183 1768 1145 := .split ⟨107, of_decide_eq_true rfl⟩ cert264 cert315
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked263 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778690405921295522744396656279460339227390584813518856 cert263 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778690405921295522744396656279460339227390584813518856 9338645067660724078572826230244423746036631634471550976 778690405921295522744558915556289552590782162823806984 ⟨107, of_decide_eq_true rfl⟩ cert264 cert315 (by decide +kernel) checked264 checked315
/-- The coverage subtree at node 316; `checked316` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert316 : Certificate 183 1768 1145 := (.reject ⟨394, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked316 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967896764128143713754939392 778690405921295522744396656279158107772486927519842312 cert316 = true := by
  decide +kernel
/-- The coverage subtree at node 262; `checked262` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert262 : Certificate 183 1768 1145 := .split ⟨78, of_decide_eq_true rfl⟩ cert263 cert316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked262 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778690405921295522744396656279158107772486927519842312 cert262 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778690405921295522744396656279158107772486927519842312 9338645067660724078572663970967896764128143713754939392 778690405921295522744396656279460339227390584813518856 ⟨78, of_decide_eq_true rfl⟩ cert263 cert316 (by decide +kernel) checked263 checked316
/-- The coverage subtree at node 317; `checked317` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert317 : Certificate 183 1768 1145 := (.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨478, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨823, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨824, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.reject ⟨825, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1501, of_decide_eq_true rfl⟩)
(.accept ⟨1511, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1581, of_decide_eq_true rfl⟩)
(.accept ⟨1591, of_decide_eq_true rfl⟩)))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1601, of_decide_eq_true rfl⟩)
(.accept ⟨1611, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1621, of_decide_eq_true rfl⟩)
(.accept ⟨1631, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨555, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.accept ⟨1641, of_decide_eq_true rfl⟩))))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1502, of_decide_eq_true rfl⟩)
(.accept ⟨1512, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1582, of_decide_eq_true rfl⟩)
(.accept ⟨1592, of_decide_eq_true rfl⟩)))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1602, of_decide_eq_true rfl⟩)
(.accept ⟨1612, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1622, of_decide_eq_true rfl⟩)
(.accept ⟨1632, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨555, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.accept ⟨1642, of_decide_eq_true rfl⟩))))))))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨79, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨65, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1503, of_decide_eq_true rfl⟩)
(.accept ⟨1513, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1583, of_decide_eq_true rfl⟩)
(.accept ⟨1593, of_decide_eq_true rfl⟩)))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1603, of_decide_eq_true rfl⟩)
(.accept ⟨1613, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1623, of_decide_eq_true rfl⟩)
(.accept ⟨1633, of_decide_eq_true rfl⟩)))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1504, of_decide_eq_true rfl⟩)
(.accept ⟨1514, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1584, of_decide_eq_true rfl⟩)
(.accept ⟨1594, of_decide_eq_true rfl⟩)))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1604, of_decide_eq_true rfl⟩)
(.accept ⟨1614, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1624, of_decide_eq_true rfl⟩)
(.accept ⟨1634, of_decide_eq_true rfl⟩))))))))
(.reject ⟨718, of_decide_eq_true rfl⟩))))
(.reject ⟨562, of_decide_eq_true rfl⟩))))
(.reject ⟨386, of_decide_eq_true rfl⟩)))
(.reject ⟨171, of_decide_eq_true rfl⟩))))))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1653, of_decide_eq_true rfl⟩)
(.accept ⟨1657, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨483, of_decide_eq_true rfl⟩)
(.accept ⟨1719, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1654, of_decide_eq_true rfl⟩)
(.accept ⟨1658, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨483, of_decide_eq_true rfl⟩)
(.accept ⟨1720, of_decide_eq_true rfl⟩)))))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.reject ⟨512, of_decide_eq_true rfl⟩))
(.reject ⟨876, of_decide_eq_true rfl⟩))
(.reject ⟨387, of_decide_eq_true rfl⟩)))
(.reject ⟨533, of_decide_eq_true rfl⟩))
(.reject ⟨530, of_decide_eq_true rfl⟩))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨757, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1681, of_decide_eq_true rfl⟩)
(.accept ⟨1691, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨483, of_decide_eq_true rfl⟩)
(.accept ⟨1727, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1682, of_decide_eq_true rfl⟩)
(.accept ⟨1692, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨483, of_decide_eq_true rfl⟩)
(.accept ⟨1728, of_decide_eq_true rfl⟩)))))
(.reject ⟨532, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨79, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨65, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1683, of_decide_eq_true rfl⟩)
(.accept ⟨1693, of_decide_eq_true rfl⟩))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1684, of_decide_eq_true rfl⟩)
(.accept ⟨1694, of_decide_eq_true rfl⟩)))))
(.reject ⟨718, of_decide_eq_true rfl⟩))))
(.reject ⟨484, of_decide_eq_true rfl⟩))))
(.reject ⟨386, of_decide_eq_true rfl⟩)))
(.reject ⟨171, of_decide_eq_true rfl⟩))))))
(.reject ⟨754, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨516, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨1708, of_decide_eq_true rfl⟩)
(.accept ⟨1711, of_decide_eq_true rfl⟩))
(.reject ⟨532, of_decide_eq_true rfl⟩))
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨79, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨65, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨1709, of_decide_eq_true rfl⟩)
(.accept ⟨1712, of_decide_eq_true rfl⟩)))
(.reject ⟨718, of_decide_eq_true rfl⟩))))))
(.reject ⟨386, of_decide_eq_true rfl⟩)))
(.reject ⟨171, of_decide_eq_true rfl⟩))))))
(.reject ⟨483, of_decide_eq_true rfl⟩))
(.reject ⟨830, of_decide_eq_true rfl⟩)))))))
(.reject ⟨637, of_decide_eq_true rfl⟩)))
(.reject ⟨561, of_decide_eq_true rfl⟩)))
(.reject ⟨232, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨691, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨79, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨65, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨692, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨424, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨693, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨433, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨696, of_decide_eq_true rfl⟩)
(.split ⟨177, of_decide_eq_true rfl⟩
(.reject ⟨697, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1505, of_decide_eq_true rfl⟩)
(.accept ⟨1515, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1585, of_decide_eq_true rfl⟩)
(.accept ⟨1595, of_decide_eq_true rfl⟩)))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1605, of_decide_eq_true rfl⟩)
(.accept ⟨1615, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1625, of_decide_eq_true rfl⟩)
(.accept ⟨1635, of_decide_eq_true rfl⟩)))))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1506, of_decide_eq_true rfl⟩)
(.accept ⟨1516, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1586, of_decide_eq_true rfl⟩)
(.accept ⟨1596, of_decide_eq_true rfl⟩)))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1606, of_decide_eq_true rfl⟩)
(.accept ⟨1616, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1626, of_decide_eq_true rfl⟩)
(.accept ⟨1636, of_decide_eq_true rfl⟩)))))))
(.reject ⟨533, of_decide_eq_true rfl⟩))
(.reject ⟨530, of_decide_eq_true rfl⟩))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.reject ⟨387, of_decide_eq_true rfl⟩))
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨757, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1685, of_decide_eq_true rfl⟩)
(.accept ⟨1695, of_decide_eq_true rfl⟩))
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1686, of_decide_eq_true rfl⟩)
(.accept ⟨1696, of_decide_eq_true rfl⟩))))
(.reject ⟨754, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨516, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨1710, of_decide_eq_true rfl⟩)
(.accept ⟨1713, of_decide_eq_true rfl⟩))
(.reject ⟨830, of_decide_eq_true rfl⟩)))))))
(.reject ⟨637, of_decide_eq_true rfl⟩)))))
(.reject ⟨718, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨484, of_decide_eq_true rfl⟩))))
(.reject ⟨386, of_decide_eq_true rfl⟩)))
(.reject ⟨171, of_decide_eq_true rfl⟩))))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨684, of_decide_eq_true rfl⟩))
(.reject ⟨559, of_decide_eq_true rfl⟩)))
(.reject ⟨526, of_decide_eq_true rfl⟩))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨200, of_decide_eq_true rfl⟩))
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨75, of_decide_eq_true rfl⟩)
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨204, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨205, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨206, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨207, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨209, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨210, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.reject ⟨212, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨165, of_decide_eq_true rfl⟩
(.reject ⟨220, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨424, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨433, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1507, of_decide_eq_true rfl⟩)
(.accept ⟨1517, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1587, of_decide_eq_true rfl⟩)
(.accept ⟨1597, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1655, of_decide_eq_true rfl⟩)
(.accept ⟨1659, of_decide_eq_true rfl⟩))
(.reject ⟨875, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨483, of_decide_eq_true rfl⟩)
(.split ⟨171, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨1721, of_decide_eq_true rfl⟩)
(.reject ⟨875, of_decide_eq_true rfl⟩))))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1508, of_decide_eq_true rfl⟩)
(.accept ⟨1518, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1588, of_decide_eq_true rfl⟩)
(.accept ⟨1598, of_decide_eq_true rfl⟩)))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1656, of_decide_eq_true rfl⟩)
(.accept ⟨1660, of_decide_eq_true rfl⟩))
(.reject ⟨875, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨483, of_decide_eq_true rfl⟩)
(.split ⟨171, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.accept ⟨1722, of_decide_eq_true rfl⟩)
(.reject ⟨875, of_decide_eq_true rfl⟩))))))
(.reject ⟨868, of_decide_eq_true rfl⟩))
(.reject ⟨772, of_decide_eq_true rfl⟩))
(.reject ⟨765, of_decide_eq_true rfl⟩))
(.reject ⟨642, of_decide_eq_true rfl⟩))
(.reject ⟨449, of_decide_eq_true rfl⟩))
(.reject ⟨58, of_decide_eq_true rfl⟩))
(.reject ⟨441, of_decide_eq_true rfl⟩))
(.reject ⟨413, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨401, of_decide_eq_true rfl⟩))
(.reject ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨305, of_decide_eq_true rfl⟩))
(.reject ⟨44, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩)))))
(.reject ⟨530, of_decide_eq_true rfl⟩))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨757, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1687, of_decide_eq_true rfl⟩)
(.accept ⟨1697, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨483, of_decide_eq_true rfl⟩)
(.accept ⟨1729, of_decide_eq_true rfl⟩)))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1688, of_decide_eq_true rfl⟩)
(.accept ⟨1698, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨483, of_decide_eq_true rfl⟩)
(.accept ⟨1730, of_decide_eq_true rfl⟩)))
(.reject ⟨868, of_decide_eq_true rfl⟩))
(.reject ⟨772, of_decide_eq_true rfl⟩))
(.reject ⟨765, of_decide_eq_true rfl⟩))
(.reject ⟨642, of_decide_eq_true rfl⟩))
(.reject ⟨58, of_decide_eq_true rfl⟩))
(.reject ⟨441, of_decide_eq_true rfl⟩))
(.reject ⟨413, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨401, of_decide_eq_true rfl⟩))
(.reject ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨305, of_decide_eq_true rfl⟩))
(.reject ⟨44, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩))))))
(.reject ⟨637, of_decide_eq_true rfl⟩)))
(.reject ⟨754, of_decide_eq_true rfl⟩)))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1607, of_decide_eq_true rfl⟩)
(.accept ⟨1617, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1627, of_decide_eq_true rfl⟩)
(.accept ⟨1637, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨555, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.accept ⟨1643, of_decide_eq_true rfl⟩))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1608, of_decide_eq_true rfl⟩)
(.accept ⟨1618, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1628, of_decide_eq_true rfl⟩)
(.accept ⟨1638, of_decide_eq_true rfl⟩)))
(.reject ⟨868, of_decide_eq_true rfl⟩))
(.reject ⟨772, of_decide_eq_true rfl⟩))
(.reject ⟨765, of_decide_eq_true rfl⟩))
(.reject ⟨642, of_decide_eq_true rfl⟩))
(.reject ⟨449, of_decide_eq_true rfl⟩))
(.reject ⟨58, of_decide_eq_true rfl⟩))
(.reject ⟨441, of_decide_eq_true rfl⟩))
(.reject ⟨413, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨401, of_decide_eq_true rfl⟩))
(.reject ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨305, of_decide_eq_true rfl⟩))
(.reject ⟨221, of_decide_eq_true rfl⟩))
(.reject ⟨44, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩)))))
(.reject ⟨530, of_decide_eq_true rfl⟩))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.reject ⟨757, of_decide_eq_true rfl⟩)))
(.reject ⟨485, of_decide_eq_true rfl⟩))
(.reject ⟨225, of_decide_eq_true rfl⟩)))
(.reject ⟨532, of_decide_eq_true rfl⟩))
(.reject ⟨201, of_decide_eq_true rfl⟩))
(.reject ⟨196, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨691, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨696, of_decide_eq_true rfl⟩)
(.split ⟨177, of_decide_eq_true rfl⟩
(.reject ⟨697, of_decide_eq_true rfl⟩)
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1509, of_decide_eq_true rfl⟩)
(.accept ⟨1519, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1589, of_decide_eq_true rfl⟩)
(.accept ⟨1599, of_decide_eq_true rfl⟩)))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1609, of_decide_eq_true rfl⟩)
(.accept ⟨1619, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1629, of_decide_eq_true rfl⟩)
(.accept ⟨1639, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨555, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.accept ⟨1644, of_decide_eq_true rfl⟩))))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1510, of_decide_eq_true rfl⟩)
(.accept ⟨1520, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1590, of_decide_eq_true rfl⟩)
(.accept ⟨1600, of_decide_eq_true rfl⟩)))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1610, of_decide_eq_true rfl⟩)
(.accept ⟨1620, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1630, of_decide_eq_true rfl⟩)
(.accept ⟨1640, of_decide_eq_true rfl⟩)))))
(.reject ⟨868, of_decide_eq_true rfl⟩))
(.reject ⟨772, of_decide_eq_true rfl⟩))
(.reject ⟨765, of_decide_eq_true rfl⟩))
(.reject ⟨642, of_decide_eq_true rfl⟩))
(.reject ⟨449, of_decide_eq_true rfl⟩))
(.reject ⟨58, of_decide_eq_true rfl⟩))
(.reject ⟨441, of_decide_eq_true rfl⟩))
(.reject ⟨413, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨401, of_decide_eq_true rfl⟩))
(.reject ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨305, of_decide_eq_true rfl⟩))
(.reject ⟨221, of_decide_eq_true rfl⟩))
(.reject ⟨44, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩)))))
(.reject ⟨533, of_decide_eq_true rfl⟩))
(.reject ⟨530, of_decide_eq_true rfl⟩))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.reject ⟨387, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨755, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨757, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1689, of_decide_eq_true rfl⟩)
(.accept ⟨1699, of_decide_eq_true rfl⟩))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨673, of_decide_eq_true rfl⟩))
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨172, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1690, of_decide_eq_true rfl⟩)
(.accept ⟨1700, of_decide_eq_true rfl⟩))
(.reject ⟨868, of_decide_eq_true rfl⟩))
(.reject ⟨772, of_decide_eq_true rfl⟩))
(.reject ⟨765, of_decide_eq_true rfl⟩))
(.reject ⟨642, of_decide_eq_true rfl⟩))
(.reject ⟨58, of_decide_eq_true rfl⟩))
(.reject ⟨441, of_decide_eq_true rfl⟩))
(.reject ⟨413, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨401, of_decide_eq_true rfl⟩))
(.reject ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨305, of_decide_eq_true rfl⟩))
(.reject ⟨44, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩)))))
(.reject ⟨754, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨516, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1714, of_decide_eq_true rfl⟩)
(.reject ⟨830, of_decide_eq_true rfl⟩))
(.reject ⟨772, of_decide_eq_true rfl⟩))
(.reject ⟨765, of_decide_eq_true rfl⟩))
(.reject ⟨642, of_decide_eq_true rfl⟩))
(.reject ⟨58, of_decide_eq_true rfl⟩))
(.reject ⟨441, of_decide_eq_true rfl⟩))
(.reject ⟨413, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨401, of_decide_eq_true rfl⟩))
(.reject ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨305, of_decide_eq_true rfl⟩))
(.reject ⟨44, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨166, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨637, of_decide_eq_true rfl⟩)))
(.reject ⟨561, of_decide_eq_true rfl⟩)))))
(.reject ⟨484, of_decide_eq_true rfl⟩))))
(.reject ⟨386, of_decide_eq_true rfl⟩)))))
(.reject ⟨568, of_decide_eq_true rfl⟩))
(.reject ⟨746, of_decide_eq_true rfl⟩))
(.reject ⟨180, of_decide_eq_true rfl⟩))
(.reject ⟨846, of_decide_eq_true rfl⟩))
(.reject ⟨845, of_decide_eq_true rfl⟩))
(.reject ⟨722, of_decide_eq_true rfl⟩)))
(.reject ⟨510, of_decide_eq_true rfl⟩))))))
(.reject ⟨215, of_decide_eq_true rfl⟩))))))))
(.reject ⟨171, of_decide_eq_true rfl⟩)))))
(.reject ⟨69, of_decide_eq_true rfl⟩)))
(.reject ⟨191, of_decide_eq_true rfl⟩)))
(.reject ⟨64, of_decide_eq_true rfl⟩)))
(.reject ⟨406, of_decide_eq_true rfl⟩))
(.reject ⟨859, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.reject ⟨810, of_decide_eq_true rfl⟩)))
(.reject ⟨626, of_decide_eq_true rfl⟩))
(.reject ⟨622, of_decide_eq_true rfl⟩))
(.reject ⟨418, of_decide_eq_true rfl⟩))
(.reject ⟨393, of_decide_eq_true rfl⟩))
(.reject ⟨396, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))
(.reject ⟨128, of_decide_eq_true rfl⟩))
(.reject ⟨579, of_decide_eq_true rfl⟩))
(.reject ⟨412, of_decide_eq_true rfl⟩))))
(.reject ⟨598, of_decide_eq_true rfl⟩))
(.reject ⟨527, of_decide_eq_true rfl⟩))))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.reject ⟨27, of_decide_eq_true rfl⟩))
(.reject ⟨15, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked317 : Certificate.checkMask projection candidates clauses 9338645798411542744024123072810010890814749884427534336 778689675170476857292937554436741749630977099553570824 cert317 = true := by
  decide +kernel
/-- The coverage subtree at node 261; `checked261` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert261 : Certificate 183 1768 1145 := .split ⟨159, of_decide_eq_true rfl⟩ cert262 cert317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked261 : Certificate.checkMask projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778689675170476857292937554436741749630977099553570824 cert261 = true := by
  exact Certificate.checkMask_split projection candidates clauses 9338645067660724078572663970967594532673240056461262848 778689675170476857292937554436741749630977099553570824 9338645798411542744024123072810010890814749884427534336 778690405921295522744396656279158107772486927519842312 ⟨159, of_decide_eq_true rfl⟩ cert262 cert317 (by decide +kernel) checked262 checked317
/-- The coverage subtree at node 259; `checked259` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert259 : Certificate 183 1768 1145 := .split ⟨182, of_decide_eq_true rfl⟩ cert260 cert261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked259 : Certificate.checkMask projection candidates clauses 3208662904197168645139275862366357798198283567726854144 778689675170476857292937554436741749630977099553570824 cert259 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3208662904197168645139275862366357798198283567726854144 778689675170476857292937554436741749630977099553570824 9338645067660724078572663970967594532673240056461262848 6908671838634032290726325663037978484105933588287979528 ⟨182, of_decide_eq_true rfl⟩ cert260 cert261 (by decide +kernel) checked260 checked261
/-- The coverage subtree at node 257; `checked257` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert257 : Certificate 183 1768 1145 := .split ⟨82, of_decide_eq_true rfl⟩ cert258 cert259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked257 : Certificate.checkMask projection candidates clauses 3208662904197168645139275862361522094919825051028029440 778689675170476857292937554436741749630977099553570824 cert257 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3208662904197168645139275862361522094919825051028029440 778689675170476857292937554436741749630977099553570824 3208662904197168645139275862366357798198283567726854144 778689675170476857292937554441577452909435616252395528 ⟨82, of_decide_eq_true rfl⟩ cert258 cert259 (by decide +kernel) checked258 checked259
/-- The coverage subtree at node 255; `checked255` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert255 : Certificate 183 1768 1145 := .split ⟨181, of_decide_eq_true rfl⟩ cert256 cert257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked255 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 778689675170476857292937554436741749630977099553570824 cert255 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 778689675170476857292937554436741749630977099553570824 3208662904197168645139275862361522094919825051028029440 3843680756902254574009631608737360116868455343920775176 ⟨181, of_decide_eq_true rfl⟩ cert256 cert257 (by decide +kernel) checked256 checked257
/-- The coverage subtree at node 318; `checked318` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert318 : Certificate 183 1768 1145 := (.reject ⟨880, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked318 : Certificate.checkMask projection candidates clauses 909919592898335357601755321636058319491716367752626176 12441904737532428113764040861587157821607538461769736 cert318 = true := by
  decide +kernel
/-- The coverage subtree at node 254; `checked254` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert254 : Certificate 183 1768 1145 := .split ⟨179, of_decide_eq_true rfl⟩ cert255 cert318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked254 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 12441904737532428113764040861587157821607538461769736 cert254 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 12441904737532428113764040861587157821607538461769736 909919592898335357601755321636058319491716367752626176 778689675170476857292937554436741749630977099553570824 ⟨179, of_decide_eq_true rfl⟩ cert255 cert318 (by decide +kernel) checked255 checked318
/-- The coverage subtree at node 319; `checked319` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert319 : Certificate 183 1768 1145 := (.reject ⟨398, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked319 : Certificate.checkMask projection candidates clauses 143671822465390928422581808062112653501961435835531264 12441904737532428113764040860378232001992909287063560 cert319 = true := by
  decide +kernel
/-- The coverage subtree at node 253; `checked253` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert253 : Certificate 183 1768 1145 := .split ⟨80, of_decide_eq_true rfl⟩ cert254 cert319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked253 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 12441904737532428113764040860378232001992909287063560 cert253 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 12441904737532428113764040860378232001992909287063560 143671822465390928422581808062112653501961435835531264 12441904737532428113764040861587157821607538461769736 ⟨80, of_decide_eq_true rfl⟩ cert254 cert319 (by decide +kernel) checked254 checked319
/-- The coverage subtree at node 320; `checked320` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert320 : Certificate 183 1768 1145 := (.reject ⟨869, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked320 : Certificate.checkMask projection candidates clauses 155644443878405685128506394210515518179368206052884480 469283324517671407839454710766441504971509895004168 cert320 = true := by
  decide +kernel
/-- The coverage subtree at node 252; `checked252` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert252 : Certificate 183 1768 1145 := .split ⟨173, of_decide_eq_true rfl⟩ cert253 cert320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked252 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 469283324517671407839454710766441504971509895004168 cert252 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 469283324517671407839454710766441504971509895004168 155644443878405685128506394210515518179368206052884480 12441904737532428113764040860378232001992909287063560 ⟨173, of_decide_eq_true rfl⟩ cert253 cert320 (by decide +kernel) checked253 checked320
/-- The coverage subtree at node 321; `checked321` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert321 : Certificate 183 1768 1145 := (.reject ⟨851, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked321 : Certificate.checkMask projection candidates clauses 144045966884547639569641951378079096135378725391826944 95138905360960260779311393591073051939591164002312 cert321 = true := by
  decide +kernel
/-- The coverage subtree at node 251; `checked251` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert251 : Certificate 183 1768 1145 := .split ⟨168, of_decide_eq_true rfl⟩ cert252 cert321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked251 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 95138905360960260779311393591073051939591164002312 cert251 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 95138905360960260779311393591073051939591164002312 144045966884547639569641951378079096135378725391826944 469283324517671407839454710766441504971509895004168 ⟨168, of_decide_eq_true rfl⟩ cert252 cert321 (by decide +kernel) checked252 checked321
/-- The coverage subtree at node 322; `checked322` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert322 : Certificate 183 1768 1145 := (.reject ⟨848, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked322 : Certificate.checkMask projection candidates clauses 143765358570180106209346843890197569795604786343575552 1602800571782474014275564297230938681611481251848 cert322 = true := by
  decide +kernel
/-- The coverage subtree at node 250; `checked250` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert250 : Certificate 183 1768 1145 := .split ⟨166, of_decide_eq_true rfl⟩ cert251 cert322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked250 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1602800571782474014275564297230938681611481251848 cert250 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1602800571782474014275564297230938681611481251848 143765358570180106209346843890197569795604786343575552 95138905360960260779311393591073051939591164002312 ⟨166, of_decide_eq_true rfl⟩ cert251 cert322 (by decide +kernel) checked251 checked322
/-- The coverage subtree at node 323; `checked323` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert323 : Certificate 183 1768 1145 := (.reject ⟨813, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked323 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825096 1602800571782474014275564297230938681611481251840 cert323 = true := by
  decide +kernel
/-- The coverage subtree at node 249; `checked249` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert249 : Certificate 183 1768 1145 := .split ⟨3, of_decide_eq_true rfl⟩ cert250 cert323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked249 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1602800571782474014275564297230938681611481251840 cert249 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1602800571782474014275564297230938681611481251840 143671822465390928422581808060903727682346806660825096 1602800571782474014275564297230938681611481251848 ⟨3, of_decide_eq_true rfl⟩ cert250 cert323 (by decide +kernel) checked250 checked323
/-- The coverage subtree at node 324; `checked324` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert324 : Certificate 183 1768 1145 := (.reject ⟨477, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked324 : Certificate.checkMask projection candidates clauses 143671822465390928422581966517228756211021993748725760 1602800571782474014117107972202410006424393351168 cert324 = true := by
  decide +kernel
/-- The coverage subtree at node 248; `checked248` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert248 : Certificate 183 1768 1145 := .split ⟨97, of_decide_eq_true rfl⟩ cert249 cert324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked248 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1602800571782474014117107972202410006424393351168 cert248 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1602800571782474014117107972202410006424393351168 143671822465390928422581966517228756211021993748725760 1602800571782474014275564297230938681611481251840 ⟨97, of_decide_eq_true rfl⟩ cert249 cert324 (by decide +kernel) checked249 checked324
/-- The coverage subtree at node 325; `checked325` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert325 : Certificate 183 1768 1145 := (.reject ⟨342, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked325 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903736905718843515600896 1602800571782474014117107972193186634387538575360 cert325 = true := by
  decide +kernel
/-- The coverage subtree at node 247; `checked247` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert247 : Certificate 183 1768 1145 := .split ⟨63, of_decide_eq_true rfl⟩ cert248 cert325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked247 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1602800571782474014117107972193186634387538575360 cert247 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1602800571782474014117107972193186634387538575360 143671822465390928422581808060903736905718843515600896 1602800571782474014117107972202410006424393351168 ⟨63, of_decide_eq_true rfl⟩ cert248 cert325 (by decide +kernel) checked248 checked325
/-- The coverage subtree at node 326; `checked326` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert326 : Certificate 183 1768 1145 := (.reject ⟨792, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked326 : Certificate.checkMask projection candidates clauses 143671913809243261604014195791205772450035535156609024 1511456719449292581729377670148418945659042791424 cert326 = true := by
  decide +kernel
/-- The coverage subtree at node 246; `checked246` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert246 : Certificate 183 1768 1145 := .split ⟨156, of_decide_eq_true rfl⟩ cert247 cert326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked246 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1511456719449292581729377670148418945659042791424 cert246 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1511456719449292581729377670148418945659042791424 143671913809243261604014195791205772450035535156609024 1602800571782474014117107972193186634387538575360 ⟨156, of_decide_eq_true rfl⟩ cert247 cert326 (by decide +kernel) checked247 checked326
/-- The coverage subtree at node 327; `checked327` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert327 : Certificate 183 1768 1145 := (.reject ⟨707, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked327 : Certificate.checkMask projection candidates clauses 143671822466784724997489972007249710074387329254948864 1511455325652717673565431324166026905136448667648 cert327 = true := by
  decide +kernel
/-- The coverage subtree at node 245; `checked245` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert245 : Certificate 183 1768 1145 := .split ⟨140, of_decide_eq_true rfl⟩ cert246 cert327
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked245 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1511455325652717673565431324166026905136448667648 cert245 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1511455325652717673565431324166026905136448667648 143671822466784724997489972007249710074387329254948864 1511456719449292581729377670148418945659042791424 ⟨140, of_decide_eq_true rfl⟩ cert246 cert327 (by decide +kernel) checked246 checked327
/-- The coverage subtree at node 328; `checked328` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert328 : Certificate 183 1768 1145 := (.reject ⟨776, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked328 : Certificate.checkMask projection candidates clauses 143671868137317095013298001926054750066191170908717056 1465783399486126957371566173143643060772200775680 cert328 = true := by
  decide +kernel
/-- The coverage subtree at node 244; `checked244` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert244 : Certificate 183 1768 1145 := .split ⟨155, of_decide_eq_true rfl⟩ cert245 cert328
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked244 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1465783399486126957371566173143643060772200775680 cert244 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1465783399486126957371566173143643060772200775680 143671868137317095013298001926054750066191170908717056 1511455325652717673565431324166026905136448667648 ⟨155, of_decide_eq_true rfl⟩ cert245 cert328 (by decide +kernel) checked245 checked328
/-- The coverage subtree at node 329; `checked329` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert329 : Certificate 183 1768 1145 := (.reject ⟨763, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked329 : Certificate.checkMask projection candidates clauses 143671825319886313834501570177475666581337079426318336 1462928904100715037609449601204744070499435282432 cert329 = true := by
  decide +kernel
/-- The coverage subtree at node 243; `checked243` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert243 : Certificate 183 1768 1145 := .split ⟨151, of_decide_eq_true rfl⟩ cert244 cert329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked243 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1462928904100715037609449601204744070499435282432 cert243 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1462928904100715037609449601204744070499435282432 143671825319886313834501570177475666581337079426318336 1465783399486126957371566173143643060772200775680 ⟨151, of_decide_eq_true rfl⟩ cert244 cert329 (by decide +kernel) checked244 checked329
/-- The coverage subtree at node 330; `checked330` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert330 : Certificate 183 1768 1145 := (.reject ⟨759, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked330 : Certificate.checkMask projection candidates clauses 143671823892638621128541689119189697131841943043571712 1461501656408009077728391315235294575363052535808 cert330 = true := by
  decide +kernel
/-- The coverage subtree at node 242; `checked242` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert242 : Certificate 183 1768 1145 := .split ⟨150, of_decide_eq_true rfl⟩ cert243 cert330
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked242 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501656408009077728391315235294575363052535808 cert242 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501656408009077728391315235294575363052535808 143671823892638621128541689119189697131841943043571712 1462928904100715037609449601204744070499435282432 ⟨150, of_decide_eq_true rfl⟩ cert243 cert330 (by decide +kernel) checked243 checked330
/-- The coverage subtree at node 331; `checked331` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert331 : Certificate 183 1768 1145 := (.reject ⟨663, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked331 : Certificate.checkMask projection candidates clauses 143671822465401817458323278091734555669784623243591680 1461501645518973336258360484407307137546469769216 cert331 = true := by
  decide +kernel
/-- The coverage subtree at node 241; `checked241` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert241 : Certificate 183 1768 1145 := .split ⟨133, of_decide_eq_true rfl⟩ cert242 cert331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked241 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501645518973336258360484407307137546469769216 cert241 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501645518973336258360484407307137546469769216 143671822465401817458323278091734555669784623243591680 1461501656408009077728391315235294575363052535808 ⟨133, of_decide_eq_true rfl⟩ cert242 cert331 (by decide +kernel) checked242 checked331
/-- The coverage subtree at node 332; `checked332` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert332 : Certificate 183 1768 1145 := (.reject ⟨649, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked332 : Certificate.checkMask projection candidates clauses 143671822465396372940452543076319141676065714952208384 1461501640074455465523345068993313418638178385920 cert332 = true := by
  decide +kernel
/-- The coverage subtree at node 240; `checked240` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert240 : Certificate 183 1768 1145 := .split ⟨132, of_decide_eq_true rfl⟩ cert241 cert332
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked240 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501640074455465523345068993313418638178385920 cert240 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501640074455465523345068993313418638178385920 143671822465396372940452543076319141676065714952208384 1461501645518973336258360484407307137546469769216 ⟨132, of_decide_eq_true rfl⟩ cert241 cert332 (by decide +kernel) checked241 checked332
/-- The coverage subtree at node 333; `checked333` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert333 : Certificate 183 1768 1145 := (.reject ⟨134, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked333 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346815250759680 1461501640074455465523345068993313418629588451328 cert333 = true := by
  decide +kernel
/-- The coverage subtree at node 239; `checked239` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert239 : Certificate 183 1768 1145 := .split ⟨33, of_decide_eq_true rfl⟩ cert240 cert333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked239 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501640074455465523345068993313418629588451328 cert239 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501640074455465523345068993313418629588451328 143671822465390928422581808060903727682346815250759680 1461501640074455465523345068993313418638178385920 ⟨33, of_decide_eq_true rfl⟩ cert240 cert333 (by decide +kernel) checked240 checked333
/-- The coverage subtree at node 334; `checked334` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert334 : Certificate 183 1768 1145 := (.reject ⟨646, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked334 : Certificate.checkMask projection candidates clauses 143671822465393650681517175568611434679206260806516736 1461501637352196530155837361286316559175442759680 cert334 = true := by
  decide +kernel
/-- The coverage subtree at node 238; `checked238` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert238 : Certificate 183 1768 1145 := .split ⟨131, of_decide_eq_true rfl⟩ cert239 cert334
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked238 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637352196530155837361286316559175442759680 cert238 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637352196530155837361286316559175442759680 143671822465393650681517175568611434679206260806516736 1461501640074455465523345068993313418629588451328 ⟨131, of_decide_eq_true rfl⟩ cert239 cert334 (by decide +kernel) checked239 checked334
/-- The coverage subtree at node 335; `checked335` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert335 : Certificate 183 1768 1145 := (.reject ⟨632, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked335 : Certificate.checkMask projection candidates clauses 143671822465390949690229740619557694143259771146338304 1461501637330928882223278707319855646210957246464 cert335 = true := by
  decide +kernel
/-- The coverage subtree at node 237; `checked237` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert237 : Certificate 183 1768 1145 := .split ⟨124, of_decide_eq_true rfl⟩ cert238 cert335
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked237 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330928882223278707319855646210957246464 cert237 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330928882223278707319855646210957246464 143671822465390949690229740619557694143259771146338304 1461501637352196530155837361286316559175442759680 ⟨124, of_decide_eq_true rfl⟩ cert238 cert335 (by decide +kernel) checked238 checked335
/-- The coverage subtree at node 336; `checked336` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert336 : Certificate 183 1768 1145 := (.reject ⟨574, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked336 : Certificate.checkMask projection candidates clauses 143671822465390928443350995495043038196468791977705472 1461501637330908113035844568009341524225640366080 cert336 = true := by
  decide +kernel
/-- The coverage subtree at node 236; `checked236` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert236 : Certificate 183 1768 1145 := .split ⟨114, of_decide_eq_true rfl⟩ cert237 cert336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked236 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330908113035844568009341524225640366080 cert236 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330908113035844568009341524225640366080 143671822465390928443350995495043038196468791977705472 1461501637330928882223278707319855646210957246464 ⟨114, of_decide_eq_true rfl⟩ cert237 cert336 (by decide +kernel) checked237 checked336
/-- The coverage subtree at node 337; `checked337` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert337 : Certificate 183 1768 1145 := (.reject ⟨120, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked337 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346807197696000 1461501637330908113035844568009341524225103495168 cert337 = true := by
  decide +kernel
/-- The coverage subtree at node 235; `checked235` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert235 : Certificate 183 1768 1145 := .split ⟨29, of_decide_eq_true rfl⟩ cert236 cert337
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked235 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330908113035844568009341524225103495168 cert235 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330908113035844568009341524225103495168 143671822465390928422581808060903727682346807197696000 1461501637330908113035844568009341524225640366080 ⟨29, of_decide_eq_true rfl⟩ cert236 cert337 (by decide +kernel) checked236 checked337
/-- The coverage subtree at node 338; `checked338` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert338 : Certificate 183 1768 1145 := (.reject ⟨506, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked338 : Certificate.checkMask projection candidates clauses 143671822465390928422584343362104184141149800067235840 1461501637330908110500543367552882721231697084416 cert338 = true := by
  decide +kernel
/-- The coverage subtree at node 234; `checked234` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert234 : Certificate 183 1768 1145 := .split ⟨101, of_decide_eq_true rfl⟩ cert235 cert338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked234 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330908110500543367552882721231697084416 cert234 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330908110500543367552882721231697084416 143671822465390928422584343362104184141149800067235840 1461501637330908113035844568009341524225103495168 ⟨101, of_decide_eq_true rfl⟩ cert235 cert338 (by decide +kernel) checked235 checked338
/-- The coverage subtree at node 339; `checked339` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert339 : Certificate 183 1768 1145 := (.reject ⟨334, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked339 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903732294032825088212992 1461501637330908110500543367548271035213269696512 cert339 = true := by
  decide +kernel
/-- The coverage subtree at node 233; `checked233` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert233 : Certificate 183 1768 1145 := .split ⟨62, of_decide_eq_true rfl⟩ cert234 cert339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked233 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330908110500543367548271035213269696512 cert233 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330908110500543367548271035213269696512 143671822465390928422581808060903732294032825088212992 1461501637330908110500543367552882721231697084416 ⟨62, of_decide_eq_true rfl⟩ cert234 cert339 (by decide +kernel) checked234 checked339
/-- The coverage subtree at node 340; `checked340` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert340 : Certificate 183 1768 1145 := (.reject ⟨324, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked340 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903729988189815874519040 1461501637330908110500543367545965192204056002560 cert340 = true := by
  decide +kernel
/-- The coverage subtree at node 232; `checked232` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert232 : Certificate 183 1768 1145 := .split ⟨61, of_decide_eq_true rfl⟩ cert233 cert340
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked232 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330908110500543367545965192204056002560 cert232 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330908110500543367545965192204056002560 143671822465390928422581808060903729988189815874519040 1461501637330908110500543367548271035213269696512 ⟨61, of_decide_eq_true rfl⟩ cert233 cert340 (by decide +kernel) checked233 checked340
/-- The coverage subtree at node 341; `checked341` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert341 : Certificate 183 1768 1145 := (.reject ⟨323, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked341 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903728835268311267672064 1461501637330908110500543367544812270699449155584 cert341 = true := by
  decide +kernel
/-- The coverage subtree at node 231; `checked231` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert231 : Certificate 183 1768 1145 := .split ⟨60, of_decide_eq_true rfl⟩ cert232 cert341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked231 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330908110500543367544812270699449155584 cert231 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330908110500543367544812270699449155584 143671822465390928422581808060903728835268311267672064 1461501637330908110500543367545965192204056002560 ⟨60, of_decide_eq_true rfl⟩ cert232 cert341 (by decide +kernel) checked232 checked341
/-- The coverage subtree at node 342; `checked342` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert342 : Certificate 183 1768 1145 := (.reject ⟨283, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked342 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727970577182812536832 1461501637330908110500543367544524040323297443840 cert342 = true := by
  decide +kernel
/-- The coverage subtree at node 230; `checked230` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert230 : Certificate 183 1768 1145 := .split ⟨58, of_decide_eq_true rfl⟩ cert231 cert342
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked230 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330908110500543367544524040323297443840 cert230 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330908110500543367544524040323297443840 143671822465390928422581808060903727970577182812536832 1461501637330908110500543367544812270699449155584 ⟨58, of_decide_eq_true rfl⟩ cert231 cert342 (by decide +kernel) checked231 checked342
/-- The coverage subtree at node 343; `checked343` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert343 : Certificate 183 1768 1145 := (.reject ⟨123, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked343 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346807734566912 1461501637330908110500543367544524040322223702016 cert343 = true := by
  decide +kernel
/-- The coverage subtree at node 229; `checked229` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert229 : Certificate 183 1768 1145 := .split ⟨30, of_decide_eq_true rfl⟩ cert230 cert343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked229 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330908110500543367544524040322223702016 cert229 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330908110500543367544524040322223702016 143671822465390928422581808060903727682346807734566912 1461501637330908110500543367544524040323297443840 ⟨30, of_decide_eq_true rfl⟩ cert230 cert343 (by decide +kernel) checked230 checked343
/-- The coverage subtree at node 344; `checked344` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert344 : Certificate 183 1768 1145 := (.reject ⟨90, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked344 : Certificate.checkMask projection candidates clauses 143671822465390928427774104919438555310877302990045184 1461501637330902918203684832716895509825894481920 cert344 = true := by
  decide +kernel
/-- The coverage subtree at node 228; `checked228` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert228 : Certificate 183 1768 1145 := .split ⟨112, of_decide_eq_true rfl⟩ cert229 cert344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked228 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330902918203684832716895509825894481920 cert228 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330902918203684832716895509825894481920 143671822465390928427774104919438555310877302990045184 1461501637330908110500543367544524040322223702016 ⟨112, of_decide_eq_true rfl⟩ cert229 cert344 (by decide +kernel) checked229 checked344
/-- The coverage subtree at node 345; `checked345` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert345 : Certificate 183 1768 1145 := (.reject ⟨316, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked345 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903728258807558964248576 1461501637330902918203684832716319049073591058432 cert345 = true := by
  decide +kernel
/-- The coverage subtree at node 227; `checked227` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert227 : Certificate 183 1768 1145 := .split ⟨59, of_decide_eq_true rfl⟩ cert228 cert345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked227 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330902918203684832716319049073591058432 cert227 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330902918203684832716319049073591058432 143671822465390928422581808060903728258807558964248576 1461501637330902918203684832716895509825894481920 ⟨59, of_decide_eq_true rfl⟩ cert228 cert345 (by decide +kernel) checked228 checked345
/-- The coverage subtree at node 346; `checked346` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert346 : Certificate 183 1768 1145 := (.reject ⟨265, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked346 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727718375603679789056 1461501637330902918203684832716283020276572094464 cert346 = true := by
  decide +kernel
/-- The coverage subtree at node 226; `checked226` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert226 : Certificate 183 1768 1145 := .split ⟨55, of_decide_eq_true rfl⟩ cert227 cert346
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked226 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330902918203684832716283020276572094464 cert226 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330902918203684832716283020276572094464 143671822465390928422581808060903727718375603679789056 1461501637330902918203684832716319049073591058432 ⟨55, of_decide_eq_true rfl⟩ cert227 cert346 (by decide +kernel) checked227 checked346
/-- The coverage subtree at node 347; `checked347` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert347 : Certificate 183 1768 1145 := (.reject ⟨186, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked347 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682347356416638976 1461501637330902918203684832716283019726816280576 cert347 = true := by
  decide +kernel
/-- The coverage subtree at node 225; `checked225` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert225 : Certificate 183 1768 1145 := .split ⟨39, of_decide_eq_true rfl⟩ cert226 cert347
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked225 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330902918203684832716283019726816280576 cert225 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330902918203684832716283019726816280576 143671822465390928422581808060903727682347356416638976 1461501637330902918203684832716283020276572094464 ⟨39, of_decide_eq_true rfl⟩ cert226 cert347 (by decide +kernel) checked226 checked347
/-- The coverage subtree at node 348; `checked348` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert348 : Certificate 183 1768 1145 := (.reject ⟨177, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked348 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346875380301824 1461501637330902918203684832716283019658096803840 cert348 = true := by
  decide +kernel
/-- The coverage subtree at node 224; `checked224` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert224 : Certificate 183 1768 1145 := .split ⟨36, of_decide_eq_true rfl⟩ cert225 cert348
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked224 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330902918203684832716283019658096803840 cert224 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330902918203684832716283019658096803840 143671822465390928422581808060903727682346875380301824 1461501637330902918203684832716283019726816280576 ⟨36, of_decide_eq_true rfl⟩ cert225 cert348 (by decide +kernel) checked225 checked348
/-- The coverage subtree at node 349; `checked349` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert349 : Certificate 183 1768 1145 := (.reject ⟨127, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked349 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346808808308736 1461501637330902918203684832716283019655949320192 cert349 = true := by
  decide +kernel
/-- The coverage subtree at node 223; `checked223` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert223 : Certificate 183 1768 1145 := .split ⟨31, of_decide_eq_true rfl⟩ cert224 cert349
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked223 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330902918203684832716283019655949320192 cert223 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 1461501637330902918203684832716283019655949320192 143671822465390928422581808060903727682346808808308736 1461501637330902918203684832716283019658096803840 ⟨31, of_decide_eq_true rfl⟩ cert224 cert349 (by decide +kernel) checked224 checked349
/-- The coverage subtree at node 350; `checked350` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert350 : Certificate 183 1768 1145 := (.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨80, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.reject ⟨107, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨108, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨137, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨577, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨645, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨132, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨133, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨140, of_decide_eq_true rfl⟩)
(.split ⟨168, of_decide_eq_true rfl⟩
(.reject ⟨143, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨231, of_decide_eq_true rfl⟩)
(.split ⟨173, of_decide_eq_true rfl⟩
(.reject ⟨398, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨651, of_decide_eq_true rfl⟩)
(.split ⟨159, of_decide_eq_true rfl⟩
(.reject ⟨639, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨397, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨652, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨664, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨512, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨823, of_decide_eq_true rfl⟩)
(.split ⟨157, of_decide_eq_true rfl⟩
(.reject ⟨825, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨831, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨483, of_decide_eq_true rfl⟩)
(.split ⟨171, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨832, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨530, of_decide_eq_true rfl⟩)
(.split ⟨149, of_decide_eq_true rfl⟩
(.reject ⟨638, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨478, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨156, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨181, of_decide_eq_true rfl⟩
(.reject ⟨1077, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.reject ⟨96, of_decide_eq_true rfl⟩)
(.split ⟨182, of_decide_eq_true rfl⟩
(.reject ⟨1125, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.split ⟨164, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨150, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨166, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨1758, of_decide_eq_true rfl⟩)
(.accept ⟨1759, of_decide_eq_true rfl⟩))
(.reject ⟨849, of_decide_eq_true rfl⟩))
(.reject ⟨762, of_decide_eq_true rfl⟩))
(.reject ⟨760, of_decide_eq_true rfl⟩))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨21, of_decide_eq_true rfl⟩))
(.reject ⟨615, of_decide_eq_true rfl⟩))
(.reject ⟨94, of_decide_eq_true rfl⟩))
(.reject ⟨575, of_decide_eq_true rfl⟩))
(.reject ⟨482, of_decide_eq_true rfl⟩))
(.reject ⟨347, of_decide_eq_true rfl⟩))
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.reject ⟨881, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨882, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨274, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨883, of_decide_eq_true rfl⟩)
(.split ⟨166, of_decide_eq_true rfl⟩
(.reject ⟨886, of_decide_eq_true rfl⟩)
(.split ⟨164, of_decide_eq_true rfl⟩
(.reject ⟨849, of_decide_eq_true rfl⟩)
(.split ⟨150, of_decide_eq_true rfl⟩
(.reject ⟨141, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨839, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨841, of_decide_eq_true rfl⟩)
(.split ⟨165, of_decide_eq_true rfl⟩
(.reject ⟨636, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨1761, of_decide_eq_true rfl⟩)
(.accept ⟨1762, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨568, of_decide_eq_true rfl⟩))
(.reject ⟨742, of_decide_eq_true rfl⟩))
(.reject ⟨642, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.reject ⟨618, of_decide_eq_true rfl⟩))
(.reject ⟨509, of_decide_eq_true rfl⟩))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨401, of_decide_eq_true rfl⟩))
(.reject ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨178, of_decide_eq_true rfl⟩))
(.reject ⟨176, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨170, of_decide_eq_true rfl⟩)))
(.reject ⟨707, of_decide_eq_true rfl⟩))
(.reject ⟨776, of_decide_eq_true rfl⟩))
(.reject ⟨632, of_decide_eq_true rfl⟩))
(.reject ⟨255, of_decide_eq_true rfl⟩))
(.reject ⟨123, of_decide_eq_true rfl⟩))
(.reject ⟨545, of_decide_eq_true rfl⟩))
(.reject ⟨334, of_decide_eq_true rfl⟩))
(.reject ⟨325, of_decide_eq_true rfl⟩))
(.reject ⟨232, of_decide_eq_true rfl⟩))
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨661, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨90, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨91, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨314, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨130, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨317, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨39, of_decide_eq_true rfl⟩
(.reject ⟨323, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨185, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨103, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨65, of_decide_eq_true rfl⟩)
(.split ⟨177, of_decide_eq_true rfl⟩
(.reject ⟨98, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨321, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨539, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨540, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨138, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨431, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨135, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨496, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨541, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨545, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.reject ⟨546, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨139, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨640, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨693, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨433, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.split ⟨179, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.accept ⟨1760, of_decide_eq_true rfl⟩)
(.reject ⟨482, of_decide_eq_true rfl⟩))
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨109, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨89, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨698, of_decide_eq_true rfl⟩)
(.split ⟨42, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨174, of_decide_eq_true rfl⟩
(.reject ⟨198, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨333, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨274, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨334, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨335, of_decide_eq_true rfl⟩)
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨134, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨883, of_decide_eq_true rfl⟩)
(.accept ⟨1763, of_decide_eq_true rfl⟩))
(.reject ⟨879, of_decide_eq_true rfl⟩))
(.reject ⟨568, of_decide_eq_true rfl⟩))
(.reject ⟨742, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨642, of_decide_eq_true rfl⟩))
(.reject ⟨509, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.reject ⟨507, of_decide_eq_true rfl⟩))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨263, of_decide_eq_true rfl⟩))
(.reject ⟨521, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨401, of_decide_eq_true rfl⟩))
(.reject ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨178, of_decide_eq_true rfl⟩))
(.reject ⟨176, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨170, of_decide_eq_true rfl⟩)))))
(.reject ⟨41, of_decide_eq_true rfl⟩))
(.reject ⟨887, of_decide_eq_true rfl⟩)))
(.reject ⟨762, of_decide_eq_true rfl⟩))
(.reject ⟨718, of_decide_eq_true rfl⟩))))))))))))))))))))
(.reject ⟨353, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨350, of_decide_eq_true rfl⟩)))
(.reject ⟨171, of_decide_eq_true rfl⟩))))))))
(.reject ⟨320, of_decide_eq_true rfl⟩))))
(.reject ⟨16, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨406, of_decide_eq_true rfl⟩))
(.reject ⟨861, of_decide_eq_true rfl⟩))
(.reject ⟨812, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.reject ⟨810, of_decide_eq_true rfl⟩))
(.reject ⟨769, of_decide_eq_true rfl⟩))
(.reject ⟨734, of_decide_eq_true rfl⟩))
(.reject ⟨598, of_decide_eq_true rfl⟩))
(.reject ⟨558, of_decide_eq_true rfl⟩))
(.reject ⟨527, of_decide_eq_true rfl⟩))
(.reject ⟨526, of_decide_eq_true rfl⟩))
(.reject ⟨463, of_decide_eq_true rfl⟩))
(.reject ⟨420, of_decide_eq_true rfl⟩))
(.reject ⟨409, of_decide_eq_true rfl⟩))
(.reject ⟨459, of_decide_eq_true rfl⟩))
(.reject ⟨342, of_decide_eq_true rfl⟩))
(.reject ⟨305, of_decide_eq_true rfl⟩))
(.reject ⟨97, of_decide_eq_true rfl⟩)))
(.reject ⟨33, of_decide_eq_true rfl⟩))))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.reject ⟨15, of_decide_eq_true rfl⟩))
(.reject ⟨279, of_decide_eq_true rfl⟩))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨200, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨75, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨35, of_decide_eq_true rfl⟩
(.split ⟨179, of_decide_eq_true rfl⟩
(.reject ⟨197, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.reject ⟨202, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨204, of_decide_eq_true rfl⟩)
(.split ⟨21, of_decide_eq_true rfl⟩
(.split ⟨19, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨177, of_decide_eq_true rfl⟩
(.reject ⟨98, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨205, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨206, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨207, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨209, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨210, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨213, of_decide_eq_true rfl⟩)
(.split ⟨165, of_decide_eq_true rfl⟩
(.reject ⟨220, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.reject ⟨222, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨138, of_decide_eq_true rfl⟩)
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨225, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨383, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨40, of_decide_eq_true rfl⟩
(.reject ⟨424, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨130, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨425, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨427, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨105, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨322, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨90, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨109, of_decide_eq_true rfl⟩)
(.split ⟨39, of_decide_eq_true rfl⟩
(.reject ⟨323, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨431, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨135, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨433, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨525, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨545, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨549, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨139, of_decide_eq_true rfl⟩)
(.split ⟨164, of_decide_eq_true rfl⟩
(.reject ⟨686, of_decide_eq_true rfl⟩)
(.split ⟨150, of_decide_eq_true rfl⟩
(.reject ⟨141, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨698, of_decide_eq_true rfl⟩)
(.split ⟨42, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨174, of_decide_eq_true rfl⟩
(.reject ⟨198, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨333, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨274, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨334, of_decide_eq_true rfl⟩)
(.split ⟨140, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨841, of_decide_eq_true rfl⟩)
(.split ⟨166, of_decide_eq_true rfl⟩
(.reject ⟨886, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.reject ⟨212, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨317, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨65, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨478, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨156, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨223, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨130, of_decide_eq_true rfl⟩
(.split ⟨134, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨148, of_decide_eq_true rfl⟩
(.split ⟨170, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.accept ⟨1764, of_decide_eq_true rfl⟩)
(.reject ⟨812, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.reject ⟨810, of_decide_eq_true rfl⟩))
(.reject ⟨769, of_decide_eq_true rfl⟩))
(.reject ⟨765, of_decide_eq_true rfl⟩))
(.reject ⟨762, of_decide_eq_true rfl⟩))
(.reject ⟨568, of_decide_eq_true rfl⟩))
(.reject ⟨742, of_decide_eq_true rfl⟩))
(.reject ⟨718, of_decide_eq_true rfl⟩))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.reject ⟨642, of_decide_eq_true rfl⟩))
(.reject ⟨597, of_decide_eq_true rfl⟩))
(.reject ⟨527, of_decide_eq_true rfl⟩))
(.reject ⟨263, of_decide_eq_true rfl⟩))
(.reject ⟨124, of_decide_eq_true rfl⟩))
(.reject ⟨414, of_decide_eq_true rfl⟩))
(.reject ⟨510, of_decide_eq_true rfl⟩))
(.reject ⟨415, of_decide_eq_true rfl⟩))
(.reject ⟨413, of_decide_eq_true rfl⟩))
(.reject ⟨342, of_decide_eq_true rfl⟩))))
(.reject ⟨29, of_decide_eq_true rfl⟩))
(.reject ⟨33, of_decide_eq_true rfl⟩))))
(.reject ⟨461, of_decide_eq_true rfl⟩))
(.reject ⟨420, of_decide_eq_true rfl⟩))
(.reject ⟨451, of_decide_eq_true rfl⟩))
(.reject ⟨8, of_decide_eq_true rfl⟩))
(.reject ⟨58, of_decide_eq_true rfl⟩))
(.reject ⟨446, of_decide_eq_true rfl⟩))
(.reject ⟨408, of_decide_eq_true rfl⟩))
(.reject ⟨405, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨401, of_decide_eq_true rfl⟩))
(.reject ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨350, of_decide_eq_true rfl⟩)))
(.reject ⟨305, of_decide_eq_true rfl⟩))
(.reject ⟨215, of_decide_eq_true rfl⟩))
(.reject ⟨178, of_decide_eq_true rfl⟩))
(.reject ⟨176, of_decide_eq_true rfl⟩))
(.reject ⟨44, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨15, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨221, of_decide_eq_true rfl⟩)))
(.reject ⟨23, of_decide_eq_true rfl⟩))
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨361, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨9, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨12, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨15, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨285, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨142, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨289, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨290, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨291, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.reject ⟨296, of_decide_eq_true rfl⟩)
(.split ⟨152, of_decide_eq_true rfl⟩
(.reject ⟨297, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨345, of_decide_eq_true rfl⟩)
(.split ⟨180, of_decide_eq_true rfl⟩
(.reject ⟨41, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨348, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨199, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨367, of_decide_eq_true rfl⟩)
(.split ⟨163, of_decide_eq_true rfl⟩
(.reject ⟨358, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨371, of_decide_eq_true rfl⟩)
(.accept ⟨1767, of_decide_eq_true rfl⟩)))))))
(.reject ⟨351, of_decide_eq_true rfl⟩)))))))))))))))))
(.reject ⟨19, of_decide_eq_true rfl⟩)))))))
(.reject ⟨234, of_decide_eq_true rfl⟩))))))))))))))))))))))))))))))))))))))))))))))))
(.reject ⟨69, of_decide_eq_true rfl⟩)))))
(.reject ⟨174, of_decide_eq_true rfl⟩))))
(.reject ⟨64, of_decide_eq_true rfl⟩))))))))))))))))))))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked350 : Certificate.checkMask projection candidates clauses 143673283967028259325500011745736443965366462593368064 16777216 cert350 = true := by
  decide +kernel
/-- The coverage subtree at node 222; `checked222` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert222 : Certificate 183 1768 1145 := .split ⟨160, of_decide_eq_true rfl⟩ cert223 cert350
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked222 : Certificate.checkMask projection candidates clauses 143671822465390928422581808060903727682346806660825088 16777216 cert222 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822465390928422581808060903727682346806660825088 16777216 143673283967028259325500011745736443965366462593368064 1461501637330902918203684832716283019655949320192 ⟨160, of_decide_eq_true rfl⟩ cert223 cert350 (by decide +kernel) checked223 checked350
/-- The coverage subtree at node 220; `checked220` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert220 : Certificate 183 1768 1145 := .split ⟨146, of_decide_eq_true rfl⟩ cert221 cert222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked220 : Certificate.checkMask projection candidates clauses 143671822376187947628459315494760854591753360636903424 16777216 cert220 = true := by
  exact Certificate.checkMask_split projection candidates clauses 143671822376187947628459315494760854591753360636903424 16777216 143671822465390928422581808060903727682346806660825088 89202980794122492566142873090593446040698880 ⟨146, of_decide_eq_true rfl⟩ cert221 cert222 (by decide +kernel) checked221 checked222
/-- The coverage subtree at node 218; `checked218` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert218 : Certificate 183 1768 1145 := .split ⟨175, of_decide_eq_true rfl⟩ cert219 cert220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked218 : Certificate.checkMask projection candidates clauses 95781336724128920804760970896313692603667763068665856 16777216 cert218 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95781336724128920804760970896313692603667763068665856 16777216 143671822376187947628459315494760854591753360636903424 47890485652059026823698344598447161988085597585014784 ⟨175, of_decide_eq_true rfl⟩ cert219 cert220 (by decide +kernel) checked219 checked220
/-- The coverage subtree at node 216; `checked216` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert216 : Certificate 183 1768 1145 := .split ⟨100, of_decide_eq_true rfl⟩ cert217 cert218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked216 : Certificate.checkMask projection candidates clauses 95781336724128920804759703245713464374266266365460480 16777216 cert216 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95781336724128920804759703245713464374266266365460480 16777216 95781336724128920804760970896313692603667763068665856 1267650600228229401496719982592 ⟨100, of_decide_eq_true rfl⟩ cert217 cert218 (by decide +kernel) checked217 checked218
/-- The coverage subtree at node 214; `checked214` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert214 : Certificate 183 1768 1145 := .split ⟨111, of_decide_eq_true rfl⟩ cert215 cert216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked214 : Certificate.checkMask projection candidates clauses 95781336724128920802163554816446050560001018200850432 16777216 cert214 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95781336724128920802163554816446050560001018200850432 16777216 95781336724128920804759703245713464374266266365460480 2596148429267413814265248181387264 ⟨111, of_decide_eq_true rfl⟩ cert215 cert216 (by decide +kernel) checked215 checked216
/-- The coverage subtree at node 351; `checked351` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert351 : Certificate 183 1768 1145 := (.reject ⟨73, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked351 : Certificate.checkMask projection candidates clauses 95781336724128920802163554816446050560001018217627648 0 cert351 = true := by
  decide +kernel
/-- The coverage subtree at node 213; `checked213` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert213 : Certificate 183 1768 1145 := .split ⟨24, of_decide_eq_true rfl⟩ cert214 cert351
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked213 : Certificate.checkMask projection candidates clauses 95781336724128920802163554816446050560001018200850432 0 cert213 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95781336724128920802163554816446050560001018200850432 0 95781336724128920802163554816446050560001018217627648 16777216 ⟨24, of_decide_eq_true rfl⟩ cert214 cert351 (by decide +kernel) checked214 checked351
/-- The coverage subtree at node 211; `checked211` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert211 : Certificate 183 1768 1145 := .split ⟨44, of_decide_eq_true rfl⟩ cert212 cert213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked211 : Certificate.checkMask projection candidates clauses 95781336724128920802163554816446050559983426014806016 0 cert211 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95781336724128920802163554816446050559983426014806016 0 95781336724128920802163554816446050560001018200850432 17592186044416 ⟨44, of_decide_eq_true rfl⟩ cert212 cert213 (by decide +kernel) checked212 checked213
/-- The coverage subtree at node 209; `checked209` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert209 : Certificate 183 1768 1145 := .split ⟨51, of_decide_eq_true rfl⟩ cert210 cert211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked209 : Certificate.checkMask projection candidates clauses 95781336724128920802163554816446050557731626201120768 0 cert209 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95781336724128920802163554816446050557731626201120768 0 95781336724128920802163554816446050559983426014806016 2251799813685248 ⟨51, of_decide_eq_true rfl⟩ cert210 cert211 (by decide +kernel) checked210 checked211
/-- The coverage subtree at node 207; `checked207` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert207 : Certificate 183 1768 1145 := .split ⟨125, of_decide_eq_true rfl⟩ cert208 cert209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked207 : Certificate.checkMask projection candidates clauses 95781336724128878266867689699138117635905697230094336 0 cert207 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95781336724128878266867689699138117635905697230094336 0 95781336724128920802163554816446050557731626201120768 42535295865117307932921825928971026432 ⟨125, of_decide_eq_true rfl⟩ cert208 cert209 (by decide +kernel) checked208 checked209
/-- The coverage subtree at node 205; `checked205` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert205 : Certificate 183 1768 1145 := .split ⟨99, of_decide_eq_true rfl⟩ cert206 cert207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked205 : Certificate.checkMask projection candidates clauses 95781336724128878266867055873838003521204948878491648 0 cert205 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95781336724128878266867055873838003521204948878491648 0 95781336724128878266867689699138117635905697230094336 633825300114114700748351602688 ⟨99, of_decide_eq_true rfl⟩ cert206 cert207 (by decide +kernel) checked206 checked207
/-- The coverage subtree at node 203; `checked203` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert203 : Certificate 183 1768 1145 := .split ⟨52, of_decide_eq_true rfl⟩ cert204 cert205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked203 : Certificate.checkMask projection candidates clauses 95781336724128878266867055873838003516701349251121152 0 cert203 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95781336724128878266867055873838003516701349251121152 0 95781336724128878266867055873838003521204948878491648 4503599627370496 ⟨52, of_decide_eq_true rfl⟩ cert204 cert205 (by decide +kernel) checked204 checked205
/-- The coverage subtree at node 201; `checked201` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert201 : Certificate 183 1768 1145 := .split ⟨176, of_decide_eq_true rfl⟩ cert202 cert203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked201 : Certificate.checkMask projection candidates clauses 365420010824619470366676943679540530154114646016 0 cert201 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365420010824619470366676943679540530154114646016 0 95781336724128878266867055873838003516701349251121152 95780971304118053647396689196894323976171195136475136 ⟨176, of_decide_eq_true rfl⟩ cert202 cert203 (by decide +kernel) checked202 checked203
/-- The coverage subtree at node 199; `checked199` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert199 : Certificate 183 1768 1145 := .split ⟨145, of_decide_eq_true rfl⟩ cert200 cert201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked199 : Certificate.checkMask projection candidates clauses 365375409334222409120393872242995233431102685184 0 cert199 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365375409334222409120393872242995233431102685184 0 365420010824619470366676943679540530154114646016 44601490397061246283071436545296723011960832 ⟨145, of_decide_eq_true rfl⟩ cert200 cert201 (by decide +kernel) checked200 checked201
/-- The coverage subtree at node 197; `checked197` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert197 : Certificate 183 1768 1145 := .split ⟨120, of_decide_eq_true rfl⟩ cert198 cert199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked197 : Certificate.checkMask projection candidates clauses 365375409332893181124608956370091426370822340608 0 cert197 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365375409332893181124608956370091426370822340608 0 365375409334222409120393872242995233431102685184 1329227995784915872903807060280344576 ⟨120, of_decide_eq_true rfl⟩ cert198 cert199 (by decide +kernel) checked198 checked199
/-- The coverage subtree at node 195; `checked195` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert195 : Certificate 183 1768 1145 := .split ⟨117, of_decide_eq_true rfl⟩ cert196 cert197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked195 : Certificate.checkMask projection candidates clauses 365375409332727027625135841885978450488287297536 0 cert195 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365375409332727027625135841885978450488287297536 0 365375409332893181124608956370091426370822340608 166153499473114484112975882535043072 ⟨117, of_decide_eq_true rfl⟩ cert196 cert197 (by decide +kernel) checked196 checked197
/-- The coverage subtree at node 193; `checked193` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert193 : Certificate 183 1768 1145 := .split ⟨110, of_decide_eq_true rfl⟩ cert194 cert195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked193 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179071317864204992512 0 cert193 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365375409332725729550921208179071317864204992512 0 365375409332727027625135841885978450488287297536 1298074214633706907132624082305024 ⟨110, of_decide_eq_true rfl⟩ cert194 cert195 (by decide +kernel) checked194 checked195
/-- The coverage subtree at node 191; `checked191` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert191 : Certificate 183 1768 1145 := .split ⟨49, of_decide_eq_true rfl⟩ cert192 cert193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked191 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179070754914251571200 0 cert191 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365375409332725729550921208179070754914251571200 0 365375409332725729550921208179071317864204992512 562949953421312 ⟨49, of_decide_eq_true rfl⟩ cert192 cert193 (by decide +kernel) checked192 checked193
/-- The coverage subtree at node 3; `checked3` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert3 : Certificate 183 1768 1145 := .split ⟨28, of_decide_eq_true rfl⟩ cert4 cert191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked3 : Certificate.checkMask projection candidates clauses 365375409332725729550921208179070754913983135744 0 cert3 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365375409332725729550921208179070754913983135744 0 365375409332725729550921208179070754914251571200 268435456 ⟨28, of_decide_eq_true rfl⟩ cert4 cert191 (by decide +kernel) checked4 checked191
/-- The coverage subtree at node 1; `checked1` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert1 : Certificate 183 1768 1145 := .split ⟨158, of_decide_eq_true rfl⟩ cert2 cert3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked1 : Certificate.checkMask projection candidates clauses 0 0 cert1 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 0 365375409332725729550921208179070754913983135744 365375409332725729550921208179070754913983135744 ⟨158, of_decide_eq_true rfl⟩ cert2 cert3 (by decide +kernel) checked2 checked3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem coverage (r : Row 183) (h : ∀ i, Satisfies (clauses i) r) :
    ∃ j, (fun i ↦ r (projection i)) = candidates j :=
  Certificate.coversMask projection candidates clauses cert1 checked1 r h
end TopologyByExample.Slices.NonHausdorffDomainTheory.Candidates
